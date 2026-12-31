-- SUNU ÉDUC : installation 1 sur 2 (sauvegarde puis structure). Tout réussit ou rien ne change.
begin;
create schema if not exists sauvegarde_20261231;
revoke all on schema sauvegarde_20261231 from public, anon, authenticated;
create table if not exists sauvegarde_20261231.profiles as table public.profiles;
alter table sauvegarde_20261231.profiles enable row level security;
create table if not exists sauvegarde_20261231.classes as table public.classes;
alter table sauvegarde_20261231.classes enable row level security;
create table if not exists sauvegarde_20261231.appel as table public.appel;
alter table sauvegarde_20261231.appel enable row level security;
create table if not exists sauvegarde_20261231.devoirs as table public.devoirs;
alter table sauvegarde_20261231.devoirs enable row level security;
create table if not exists sauvegarde_20261231.notes as table public.notes;
alter table sauvegarde_20261231.notes enable row level security;
create table if not exists sauvegarde_20261231.fiches as table public.fiches;
alter table sauvegarde_20261231.fiches enable row level security;
create table if not exists sauvegarde_20261231.usage as table public.usage;
alter table sauvegarde_20261231.usage enable row level security;
create table if not exists sauvegarde_20261231.paiements as table public.paiements;
alter table sauvegarde_20261231.paiements enable row level security;
create or replace function public.profils_garde_role() returns trigger
language plpgsql as $$
begin
  if new.role is distinct from old.role
     and new.role in ('directeur', 'inspecteur', 'formateur')
     and coalesce(auth.role(), '') <> 'service_role'
     and current_user not in ('postgres', 'supabase_admin') then
    raise exception 'role_reserve' using hint = 'Ce rôle est attribué par l''administrateur.';
  end if;
  return new;
end $$;
drop trigger if exists profils_role on public.profiles;
create trigger profils_role before update on public.profiles
  for each row execute function public.profils_garde_role();
create table if not exists public.documents (
  id uuid primary key default gen_random_uuid(),
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  titre text not null check (char_length(titre) between 1 and 140),
  categorie text not null default 'autre'
    check (categorie in ('programme','guide','manuel','fiche','sujet','corrige','exercice','autre')),
  univers text default '',
  niveau text default '',
  discipline text default '',
  langue text default 'fr',
  source text not null default 'fichier' check (source in ('photo','fichier')),
  fichiers text[] not null default '{}' check (cardinality(fichiers) between 1 and 20),
  types text[] not null default '{}',
  taille int not null default 0 check (taille between 0 and 52428800),
  texte text check (char_length(texte) <= 60000),
  partage boolean not null default false,
  droits_confirmes boolean not null default false,
  statut text not null default 'COMMUNAUTAIRE'
    check (statut in ('COMMUNAUTAIRE','EN_REVISION','VALIDE','OFFICIEL')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (not partage or droits_confirmes)
);
create index if not exists documents_owner_idx on public.documents (owner, created_at desc);
create index if not exists documents_recherche_idx on public.documents
  using gin (to_tsvector('simple', coalesce(titre, '') || ' ' || coalesce(discipline, '') || ' ' || coalesce(texte, '')));
alter table public.documents enable row level security;
grant select, insert, update, delete on public.documents to authenticated;
revoke all on public.documents from anon;
drop policy if exists "documents: lire les siens et les partagés" on public.documents;
create policy "documents: lire les siens et les partagés" on public.documents for select
  using (owner = auth.uid() or partage);
drop policy if exists "documents: créer" on public.documents;
create policy "documents: créer" on public.documents for insert with check (owner = auth.uid());
drop policy if exists "documents: modifier les siens" on public.documents;
create policy "documents: modifier les siens" on public.documents for update
  using (owner = auth.uid()) with check (owner = auth.uid());
drop policy if exists "documents: supprimer les siens" on public.documents;
create policy "documents: supprimer les siens" on public.documents for delete using (owner = auth.uid());
create or replace function public.documents_garde() returns trigger
language plpgsql as $$
declare f text;
begin
  foreach f in array new.fichiers loop
    if split_part(f, '/', 1) <> new.owner::text then
      raise exception 'fichier_hors_dossier';
    end if;
  end loop;
  if coalesce(auth.role(), '') <> 'service_role' and current_user not in ('postgres', 'supabase_admin') then
    if tg_op = 'INSERT' then
      new.statut := 'COMMUNAUTAIRE';
    elsif new.statut is distinct from old.statut then
      new.statut := old.statut;
    end if;
  end if;
  new.updated_at := now();
  return new;
end $$;
drop trigger if exists documents_garde on public.documents;
create trigger documents_garde before insert or update on public.documents
  for each row execute function public.documents_garde();
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('documents', 'documents', false, 10485760, array[
  'image/jpeg', 'image/png', 'image/webp',
  'application/pdf',
  'application/msword',
  'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  'application/vnd.oasis.opendocument.text',
  'application/vnd.ms-powerpoint',
  'application/vnd.openxmlformats-officedocument.presentationml.presentation',
  'application/vnd.ms-excel',
  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
])
on conflict (id) do update set public = false, file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;
drop policy if exists "documents: déposer dans son dossier" on storage.objects;
create policy "documents: déposer dans son dossier" on storage.objects for insert to authenticated
  with check (bucket_id = 'documents' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "documents: supprimer dans son dossier" on storage.objects;
create policy "documents: supprimer dans son dossier" on storage.objects for delete to authenticated
  using (bucket_id = 'documents' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "documents: lire" on storage.objects;
create policy "documents: lire" on storage.objects for select to authenticated
  using (bucket_id = 'documents' and (
    (storage.foldername(name))[1] = auth.uid()::text
    or exists (select 1 from public.documents d where d.partage and storage.objects.name = any (d.fichiers))
  ));
alter table public.usage drop constraint if exists usage_action_check;
alter table public.usage add constraint usage_action_check
  check (action in ('fiche', 'correction', 'ameliorer', 'eleve', 'document', 'assistant'));
create or replace function public.sans_harakat(t text) returns text
language sql immutable parallel safe as $$ select regexp_replace(coalesce(t, ''), '[\u064B-\u0652\u0670\u0640]', '', 'g') $$;
alter table public.documents add column if not exists texte_recherche text
  generated always as (public.sans_harakat(titre || ' ' || coalesce(discipline, '') || ' ' || coalesce(texte, ''))) stored;
create index if not exists documents_texte_idx on public.documents
  using gin (to_tsvector('simple', texte_recherche));
alter table public.appel add column if not exists retards text[] not null default '{}';
alter table public.devoirs add column if not exists trimestre smallint check (trimestre between 1 and 3);
alter table public.devoirs add column if not exists type text not null default 'devoir'
  check (type in ('devoir', 'composition'));
create or replace function public.trimestre_de(d date) returns smallint
language sql immutable as $$
  select (case when extract(month from d) in (1, 2, 3) then 2
               when extract(month from d) in (4, 5, 6, 7) then 3
               else 1 end)::smallint
$$;
create or replace function public.devoirs_trimestre() returns trigger
language plpgsql as $$
begin
  if new.trimestre is null then new.trimestre := public.trimestre_de(new.jour); end if;
  return new;
end $$;
drop trigger if exists devoirs_trimestre on public.devoirs;
create trigger devoirs_trimestre before insert or update on public.devoirs
  for each row execute function public.devoirs_trimestre();
update public.devoirs set trimestre = public.trimestre_de(jour) where trimestre is null;
create table if not exists public.cahier_journal (
  id uuid primary key default gen_random_uuid(),
  classe_id uuid not null references public.classes(id) on delete cascade,
  jour date not null default current_date,
  heure text default '' check (char_length(heure) <= 20),
  discipline text default '' check (char_length(discipline) <= 80),
  titre text not null check (char_length(titre) between 1 and 140),
  contenu text default '' check (char_length(contenu) <= 4000),
  fiche_id uuid references public.fiches(id) on delete set null,
  fait boolean not null default false,
  created_at timestamptz not null default now()
);
create index if not exists cahier_journal_classe_idx on public.cahier_journal (classe_id, jour desc);
alter table public.cahier_journal enable row level security;
grant select, insert, update, delete on public.cahier_journal to authenticated;
revoke all on public.cahier_journal from anon;
drop policy if exists "cahier journal: propriétaire de la classe" on public.cahier_journal;
create policy "cahier journal: propriétaire de la classe" on public.cahier_journal for all
  using (exists (select 1 from public.classes c where c.id = classe_id and c.owner = auth.uid()))
  with check (exists (select 1 from public.classes c where c.id = classe_id and c.owner = auth.uid()));
create table if not exists public.referentiel (
  id bigint generated always as identity primary key,
  cycle text not null check (cycle in ('prescolaire', 'elementaire', 'moyen-secondaire')),
  univers text not null default '',
  niveau text not null,
  discipline text not null,
  mois smallint not null check (mois between 1 and 12),
  ordre smallint not null default 1,
  axe text not null default '',
  contenu text not null,
  objectif text not null default '',
  evaluation text not null default '',
  source text not null,
  statut text not null default 'A_VALIDER' check (statut in ('A_VALIDER', 'VALIDE')),
  created_at timestamptz not null default now()
);
create index if not exists referentiel_niveau_idx on public.referentiel (niveau, discipline, ordre);
alter table public.referentiel enable row level security;
grant select on public.referentiel to authenticated;
revoke insert, update, delete on public.referentiel from authenticated, anon;
drop policy if exists "referentiel: lecture" on public.referentiel;
create policy "referentiel: lecture" on public.referentiel for select to authenticated using (true);
create table if not exists public.ressources (
  id uuid primary key,
  titre text not null,
  type text not null check (type in ('manuel', 'fiche', 'evaluation', 'guide')),
  cycle text not null default '',
  niveau text not null default '',
  discipline text not null default '',
  langue text not null default 'ar',
  origine text not null default '',
  fichier text not null default '',
  methode text not null default 'texte' check (methode in ('texte', 'ocr', 'mixte')),
  pages smallint not null default 0,
  statut text not null default 'A_VALIDER' check (statut in ('A_VALIDER', 'VALIDE')),
  created_at timestamptz not null default now()
);
create table if not exists public.ressources_pages (
  ressource_id uuid not null references public.ressources(id) on delete cascade,
  page smallint not null,
  texte text not null default '',
  texte_recherche text generated always as (public.sans_harakat(texte)) stored,
  primary key (ressource_id, page)
);
create index if not exists ressources_pages_texte_idx on public.ressources_pages using gin (to_tsvector('simple', texte_recherche));
alter table public.ressources enable row level security;
alter table public.ressources_pages enable row level security;
grant select on public.ressources, public.ressources_pages to authenticated;
revoke insert, update, delete on public.ressources, public.ressources_pages from authenticated, anon;
drop policy if exists "ressources: lecture enseignants" on public.ressources;
create policy "ressources: lecture enseignants" on public.ressources for select to authenticated
  using (not exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('eleve', 'parent')));
drop policy if exists "ressources pages: lecture enseignants" on public.ressources_pages;
create policy "ressources pages: lecture enseignants" on public.ressources_pages for select to authenticated
  using (not exists (select 1 from public.profiles p where p.id = auth.uid() and p.role in ('eleve', 'parent')));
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
alter table public.cahier_journal add column if not exists vise_le timestamptz;
alter table public.cahier_journal add column if not exists observation text not null default '' check (char_length(observation) <= 500);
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
revoke execute on function public.mon_ecole_dirigee(), public.code_ecole_libre() from public, anon, authenticated;
revoke execute on function public.creer_ecole(text, text), public.nouveau_code_ecole(), public.retirer_enseignant(uuid),
  public.tableau_ecole(date, date), public.cahier_ecole(uuid, date, date), public.viser_cahier(uuid[], text),
  public.rejoindre_ecole(text), public.quitter_ecole() from public, anon;
grant execute on function public.creer_ecole(text, text), public.nouveau_code_ecole(), public.retirer_enseignant(uuid),
  public.tableau_ecole(date, date), public.cahier_ecole(uuid, date, date), public.viser_cahier(uuid[], text),
  public.rejoindre_ecole(text), public.quitter_ecole() to authenticated;
notify pgrst, 'reload schema';
commit;
select (select count(*) from pg_trigger where tgname in ('profils_role','documents_garde','devoirs_trimestre','profils_ecole','cahier_visa')) || ' sur 5' as protections,
 (select count(*) from pg_tables where schemaname='public' and rowsecurity and tablename in ('documents','cahier_journal','referentiel','ressources','ressources_pages','ecoles')) || ' sur 6' as tables,
 (select count(*) from pg_tables where schemaname='sauvegarde_20261231') || ' sur 8' as sauvegarde;
