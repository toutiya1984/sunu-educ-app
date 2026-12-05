-- SUNU ÉDUC — schéma de la base de données (Supabase / PostgreSQL)
-- À exécuter une fois : Supabase > SQL Editor > coller ce fichier > Run.

-- ---------- Profils ----------
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  nom text default '',
  role text not null default 'enseignant'
    check (role in ('enseignant','directeur','inspecteur','formateur','eleve','parent')),
  ecole text default '',
  langue text default 'fr',
  plan text not null default 'decouverte'
    check (plan in ('decouverte','pro','ecole','examens')),
  plan_expire timestamptz,
  created_at timestamptz not null default now()
);

-- Crée le profil automatiquement à la première connexion.
create or replace function public.creer_profil() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id) values (new.id) on conflict do nothing;
  return new;
end $$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.creer_profil();

-- ---------- Classes, appel, notes (privés à l'enseignant) ----------
create table if not exists public.classes (
  id uuid primary key default gen_random_uuid(),
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  nom text not null check (char_length(nom) between 1 and 60),
  univers text default 'Franco-arabe public',
  niveau text default '',
  effectif int default 0 check (effectif between 0 and 300),
  eleves text[] not null default '{}' check (cardinality(eleves) <= 200),
  created_at timestamptz not null default now()
);

create table if not exists public.appel (
  classe_id uuid not null references public.classes(id) on delete cascade,
  jour date not null default current_date,
  absents text[] not null default '{}',
  primary key (classe_id, jour)
);

create table if not exists public.devoirs (
  id uuid primary key default gen_random_uuid(),
  classe_id uuid not null references public.classes(id) on delete cascade,
  titre text not null check (char_length(titre) between 1 and 60),
  sur numeric not null default 10 check (sur > 0 and sur <= 100),
  jour date not null default current_date
);

create table if not exists public.notes (
  devoir_id uuid not null references public.devoirs(id) on delete cascade,
  eleve text not null,
  valeur numeric not null check (valeur >= 0),
  primary key (devoir_id, eleve)
);

-- ---------- Fiches de leçon ----------
create table if not exists public.fiches (
  id uuid primary key default gen_random_uuid(),
  auteur uuid not null default auth.uid() references auth.users(id) on delete cascade,
  univers text default '',
  niveau text default '',
  discipline text default '',
  titre text not null check (char_length(titre) between 1 and 140),
  langue text default 'fr',
  sections jsonb not null default '[]'::jsonb,
  statut text not null default 'BROUILLON_IA'
    check (statut in ('BROUILLON_IA','RELU','A_REVOIR','VALIDE')),
  partagee boolean not null default false,
  updated_at timestamptz not null default now()
);
create index if not exists fiches_titre_idx on public.fiches using gin (to_tsvector('simple', titre));

-- ---------- Usage de l'IA et paiements (écrits seulement par le serveur) ----------
create table if not exists public.usage (
  id bigserial primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  action text not null check (action in ('fiche','correction','ameliorer','eleve')),
  tokens_entree int default 0,
  tokens_sortie int default 0,
  created_at timestamptz not null default now()
);
create index if not exists usage_user_mois_idx on public.usage (user_id, created_at);

create table if not exists public.paiements (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  offre text not null,
  montant int not null,
  token text unique,
  statut text not null default 'en_attente' check (statut in ('en_attente','paye','annule')),
  created_at timestamptz not null default now(),
  paid_at timestamptz
);

-- ---------- Sécurité : chacun ne voit que ses données ----------
alter table public.profiles enable row level security;
alter table public.classes  enable row level security;
alter table public.appel    enable row level security;
alter table public.devoirs  enable row level security;
alter table public.notes    enable row level security;
alter table public.fiches   enable row level security;
alter table public.usage    enable row level security;
alter table public.paiements enable row level security;

-- Droits d'accès explicites (le fichier marche même si l'accès automatique aux nouvelles tables est désactivé).
grant usage on schema public to authenticated;
grant select on public.profiles, public.usage, public.paiements to authenticated;
grant select, insert, update, delete on public.classes, public.appel, public.devoirs, public.notes, public.fiches to authenticated;
revoke all on public.profiles, public.classes, public.appel, public.devoirs, public.notes, public.fiches, public.usage, public.paiements from anon;

create policy "profil: lire le sien" on public.profiles for select using (id = auth.uid());
create policy "profil: modifier le sien" on public.profiles for update using (id = auth.uid());
-- L'utilisateur ne peut pas changer lui-même son offre (plan, plan_expire).
revoke update on public.profiles from authenticated, anon;
grant update (nom, role, ecole, langue) on public.profiles to authenticated;

create policy "classes: propriétaire" on public.classes for all
  using (owner = auth.uid()) with check (owner = auth.uid());

create policy "appel: propriétaire de la classe" on public.appel for all
  using (exists (select 1 from public.classes c where c.id = classe_id and c.owner = auth.uid()))
  with check (exists (select 1 from public.classes c where c.id = classe_id and c.owner = auth.uid()));

create policy "devoirs: propriétaire de la classe" on public.devoirs for all
  using (exists (select 1 from public.classes c where c.id = classe_id and c.owner = auth.uid()))
  with check (exists (select 1 from public.classes c where c.id = classe_id and c.owner = auth.uid()));

create policy "notes: propriétaire de la classe" on public.notes for all
  using (exists (select 1 from public.devoirs d join public.classes c on c.id = d.classe_id
                 where d.id = devoir_id and c.owner = auth.uid()))
  with check (exists (select 1 from public.devoirs d join public.classes c on c.id = d.classe_id
                 where d.id = devoir_id and c.owner = auth.uid()));

create policy "fiches: lire les siennes et les partagées" on public.fiches for select
  using (auteur = auth.uid() or partagee);
create policy "fiches: créer" on public.fiches for insert with check (auteur = auth.uid());
create policy "fiches: modifier les siennes" on public.fiches for update
  using (auteur = auth.uid()) with check (auteur = auth.uid());
create policy "fiches: supprimer les siennes" on public.fiches for delete using (auteur = auth.uid());
-- Le statut VALIDE ne peut être donné que par le serveur (relecteurs) :
create or replace function public.fiches_garde_statut() returns trigger
language plpgsql as $$
begin
  if new.statut = 'VALIDE' and (tg_op = 'INSERT' or old.statut <> 'VALIDE')
     and coalesce(auth.role(), '') <> 'service_role' then
    new.statut := 'RELU';
  end if;
  new.updated_at := now();
  return new;
end $$;
drop trigger if exists fiches_statut on public.fiches;
create trigger fiches_statut before insert or update on public.fiches
  for each row execute function public.fiches_garde_statut();

create policy "usage: lire le sien" on public.usage for select using (user_id = auth.uid());
create policy "paiements: lire les siens" on public.paiements for select using (user_id = auth.uid());
-- Pas de règle d'écriture pour usage et paiements : seul le serveur (clé service) écrit.
