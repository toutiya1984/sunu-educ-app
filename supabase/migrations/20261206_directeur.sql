-- SUNU ÉDUC — migration du 6 décembre 2026 : Vue Directeur.
-- À exécuter une fois, après 20261205_planete.sql : Supabase > SQL Editor > coller > Run.
--
-- Le directeur (rôle attribué par l'administrateur) crée son école et obtient un code.
-- Chaque enseignant qui le souhaite rejoint l'école avec ce code.
-- Le directeur voit alors, pour chaque classe de son école :
--   - la tenue de l'appel (nombre de jours, taux d'absence et de retard) ;
--   - la progression du cahier journal (séances, disciplines, dernière séance), qu'il peut viser ;
--   - les évaluations (devoirs, compositions, moyenne de la classe).
-- Il ne voit jamais la liste des élèves, ni les noms des absents, ni les notes individuelles.
-- Tout passe par les fonctions ci-dessous ; aucune table d'un enseignant ne lui est ouverte.

-- ---------- Écoles ----------
create table if not exists public.ecoles (
  id uuid primary key default gen_random_uuid(),
  nom text not null check (char_length(nom) between 2 and 120),
  ief text not null default '' check (char_length(ief) <= 80),
  code text not null unique check (code ~ '^[A-Z2-9]{6}$'),
  directeur uuid not null unique references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.profiles add column if not exists ecole_id uuid references public.ecoles(id) on delete set null;
create index if not exists profiles_ecole_idx on public.profiles (ecole_id);

alter table public.ecoles enable row level security;
revoke all on public.ecoles from anon, authenticated;
grant select on public.ecoles to authenticated;
drop policy if exists "ecoles: directeur ou membre" on public.ecoles;
create policy "ecoles: directeur ou membre" on public.ecoles for select
  using (directeur = auth.uid()
         or exists (select 1 from public.profiles p where p.id = auth.uid() and p.ecole_id = ecoles.id));

-- ---------- Visa du directeur sur le cahier journal ----------
alter table public.cahier_journal add column if not exists vise_le timestamptz;
alter table public.cahier_journal add column if not exists observation text not null default '' check (char_length(observation) <= 500);

-- Ces colonnes ne s'écrivent que par les fonctions du serveur (variable de transaction sunu.serveur).
create or replace function public.par_le_serveur() returns boolean
language sql stable as $$
  select coalesce(current_setting('sunu.serveur', true), '') = 'oui'
      or coalesce(auth.role(), '') = 'service_role'
      or current_user in ('postgres', 'supabase_admin')
$$;

create or replace function public.profils_garde_ecole() returns trigger
language plpgsql as $$
begin
  if new.ecole_id is distinct from old.ecole_id and not public.par_le_serveur() then
    raise exception 'ecole_reservee' using hint = 'Rejoindre ou quitter une école se fait avec le code de l''école.';
  end if;
  return new;
end $$;
drop trigger if exists profils_ecole on public.profiles;
create trigger profils_ecole before update on public.profiles
  for each row execute function public.profils_garde_ecole();

create or replace function public.cahier_garde_visa() returns trigger
language plpgsql as $$
begin
  if public.par_le_serveur() then return new; end if;
  if tg_op = 'INSERT' then
    new.vise_le := null; new.observation := '';
  else
    new.vise_le := old.vise_le; new.observation := old.observation;
  end if;
  return new;
end $$;
drop trigger if exists cahier_visa on public.cahier_journal;
create trigger cahier_visa before insert or update on public.cahier_journal
  for each row execute function public.cahier_garde_visa();

-- ---------- Outils internes ----------
-- École dirigée par l'utilisateur connecté (null sinon).
create or replace function public.mon_ecole_dirigee() returns uuid
language sql stable security definer set search_path = public as $$
  select e.id from public.ecoles e
  join public.profiles p on p.id = e.directeur and p.role = 'directeur'
  where e.directeur = auth.uid()
$$;

create or replace function public.code_ecole_libre() returns text
language plpgsql volatile security definer set search_path = public as $$
declare
  alphabet constant text := 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'; -- sans 0, O, 1, I : faciles à confondre
  c text;
begin
  loop
    select string_agg(substr(alphabet, 1 + floor(random() * length(alphabet))::int, 1), '') into c from generate_series(1, 6);
    exit when not exists (select 1 from public.ecoles where code = c);
  end loop;
  return c;
end $$;

-- ---------- Fonctions du directeur ----------
-- Crée l'école (ou la renomme) et renvoie son nom et son code.
create or replace function public.creer_ecole(p_nom text, p_ief text default '') returns jsonb
language plpgsql security definer set search_path = public as $$
declare e public.ecoles;
begin
  if not exists (select 1 from public.profiles where id = auth.uid() and role = 'directeur') then
    raise exception 'reserve_directeur';
  end if;
  insert into public.ecoles (nom, ief, code, directeur)
  values (btrim(p_nom), btrim(coalesce(p_ief, '')), public.code_ecole_libre(), auth.uid())
  on conflict (directeur) do update set nom = excluded.nom, ief = excluded.ief
  returning * into e;
  return jsonb_build_object('id', e.id, 'nom', e.nom, 'ief', e.ief, 'code', e.code);
end $$;

-- Nouveau code (si l'ancien a circulé trop largement). Les enseignants déjà inscrits restent.
create or replace function public.nouveau_code_ecole() returns text
language plpgsql security definer set search_path = public as $$
declare e uuid := public.mon_ecole_dirigee(); c text;
begin
  if e is null then raise exception 'reserve_directeur'; end if;
  c := public.code_ecole_libre();
  update public.ecoles set code = c where id = e;
  return c;
end $$;

create or replace function public.retirer_enseignant(p_id uuid) returns void
language plpgsql security definer set search_path = public as $$
declare e uuid := public.mon_ecole_dirigee();
begin
  if e is null then raise exception 'reserve_directeur'; end if;
  perform set_config('sunu.serveur', 'oui', true);
  update public.profiles set ecole_id = null where id = p_id and ecole_id = e;
  perform set_config('sunu.serveur', '', true);
end $$;

-- Tableau de bord : un objet par enseignant, une ligne par classe, des chiffres agrégés seulement.
create or replace function public.tableau_ecole(p_debut date, p_fin date) returns jsonb
language plpgsql stable security definer set search_path = public as $$
declare e public.ecoles;
begin
  select * into e from public.ecoles where id = public.mon_ecole_dirigee();
  if e.id is null then raise exception 'reserve_directeur'; end if;
  if p_fin < p_debut or p_fin - p_debut > 366 then raise exception 'periode_invalide'; end if;
  return jsonb_build_object(
    'ecole', jsonb_build_object('id', e.id, 'nom', e.nom, 'ief', e.ief, 'code', e.code),
    'debut', p_debut, 'fin', p_fin,
    'enseignants', coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', p.id, 'nom', coalesce(nullif(p.nom, ''), 'Enseignant(e)'),
        'classes', coalesce((
          select jsonb_agg(jsonb_build_object(
            'id', c.id, 'nom', c.nom, 'niveau', c.niveau, 'univers', c.univers,
            'effectif', greatest(cardinality(c.eleves), coalesce(c.effectif, 0)),
            'appels', a.jours, 'absences', a.absences, 'retards', a.retards,
            'seances', j.seances, 'seances_faites', j.faites, 'seances_visees', j.visees,
            'derniere_seance', j.derniere, 'disciplines', j.disciplines,
            'devoirs', d.devoirs, 'compositions', d.compositions, 'moyenne', d.moyenne
          ) order by c.nom)
          from public.classes c
          cross join lateral (
            select count(*)::int as jours,
                   coalesce(sum(cardinality(ap.absents)), 0)::int as absences,
                   coalesce(sum(cardinality(ap.retards)), 0)::int as retards
            from public.appel ap where ap.classe_id = c.id and ap.jour between p_debut and p_fin) a
          cross join lateral (
            select count(*)::int as seances,
                   count(*) filter (where cj.fait)::int as faites,
                   count(*) filter (where cj.vise_le is not null)::int as visees,
                   max(cj.jour) as derniere,
                   coalesce(jsonb_agg(distinct cj.discipline) filter (where cj.discipline <> ''), '[]'::jsonb) as disciplines
            from public.cahier_journal cj where cj.classe_id = c.id and cj.jour between p_debut and p_fin) j
          cross join lateral (
            select count(distinct dv.id) filter (where dv.type = 'devoir')::int as devoirs,
                   count(distinct dv.id) filter (where dv.type = 'composition')::int as compositions,
                   round(avg(n.valeur / dv.sur * 20), 1) as moyenne
            from public.devoirs dv left join public.notes n on n.devoir_id = dv.id
            where dv.classe_id = c.id and dv.jour between p_debut and p_fin) d
          where c.owner = p.id), '[]'::jsonb)
      ) order by p.nom)
      from public.profiles p where p.ecole_id = e.id), '[]'::jsonb));
end $$;

-- Cahier journal d'une classe de l'école, pour le lire et le viser.
create or replace function public.cahier_ecole(p_classe uuid, p_debut date, p_fin date)
returns table (id uuid, jour date, heure text, discipline text, titre text, contenu text, fait boolean, vise_le timestamptz, observation text)
language plpgsql stable security definer set search_path = public as $$
declare e uuid := public.mon_ecole_dirigee();
begin
  if e is null then raise exception 'reserve_directeur'; end if;
  if not exists (select 1 from public.classes c join public.profiles p on p.id = c.owner where c.id = p_classe and p.ecole_id = e) then
    raise exception 'hors_ecole';
  end if;
  return query
    select cj.id, cj.jour, cj.heure, cj.discipline, cj.titre, cj.contenu, cj.fait, cj.vise_le, cj.observation
    from public.cahier_journal cj
    where cj.classe_id = p_classe and cj.jour between p_debut and p_fin
    order by cj.jour desc, cj.heure
    limit 200;
end $$;

create or replace function public.viser_cahier(p_ids uuid[], p_observation text default '') returns int
language plpgsql security definer set search_path = public as $$
declare e uuid := public.mon_ecole_dirigee(); n int;
begin
  if e is null then raise exception 'reserve_directeur'; end if;
  perform set_config('sunu.serveur', 'oui', true);
  update public.cahier_journal cj set vise_le = now(), observation = left(btrim(coalesce(p_observation, '')), 500)
  from public.classes c join public.profiles p on p.id = c.owner
  where cj.id = any(p_ids) and c.id = cj.classe_id and p.ecole_id = e;
  get diagnostics n = row_count;
  perform set_config('sunu.serveur', '', true);
  return n;
end $$;

-- ---------- Fonctions de l'enseignant ----------
create or replace function public.rejoindre_ecole(p_code text) returns jsonb
language plpgsql security definer set search_path = public as $$
declare e public.ecoles;
begin
  if not exists (select 1 from public.profiles where id = auth.uid() and role = 'enseignant') then
    raise exception 'reserve_enseignant';
  end if;
  select * into e from public.ecoles where code = upper(regexp_replace(coalesce(p_code, ''), '\s', '', 'g'));
  if e.id is null then raise exception 'code_inconnu'; end if;
  perform set_config('sunu.serveur', 'oui', true);
  update public.profiles set ecole_id = e.id, ecole = e.nom where id = auth.uid();
  perform set_config('sunu.serveur', '', true);
  return jsonb_build_object('id', e.id, 'nom', e.nom);
end $$;

create or replace function public.quitter_ecole() returns void
language plpgsql security definer set search_path = public as $$
begin
  perform set_config('sunu.serveur', 'oui', true);
  update public.profiles set ecole_id = null where id = auth.uid();
  perform set_config('sunu.serveur', '', true);
end $$;

-- ---------- Droits d'exécution ----------
revoke execute on function public.mon_ecole_dirigee(), public.code_ecole_libre() from public, anon, authenticated;
revoke execute on function public.creer_ecole(text, text), public.nouveau_code_ecole(), public.retirer_enseignant(uuid),
  public.tableau_ecole(date, date), public.cahier_ecole(uuid, date, date), public.viser_cahier(uuid[], text),
  public.rejoindre_ecole(text), public.quitter_ecole() from public, anon;
grant execute on function public.creer_ecole(text, text), public.nouveau_code_ecole(), public.retirer_enseignant(uuid),
  public.tableau_ecole(date, date), public.cahier_ecole(uuid, date, date), public.viser_cahier(uuid[], text),
  public.rejoindre_ecole(text), public.quitter_ecole() to authenticated;

-- Pour nommer un directeur (SQL Editor, avec son identifiant de compte) :
--   update public.profiles set role = 'directeur' where id = '<identifiant>';
