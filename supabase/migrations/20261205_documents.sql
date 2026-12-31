-- SUNU ÉDUC — migration du 5 décembre 2026 : bibliothèque de documents (CDC-10, SUNU BIBLIO).
-- À exécuter une fois, après 20261205_roles_proteges.sql : Supabase > SQL Editor > coller > Run.
--
-- Chaque enseignant range ses documents dans la base du projet :
--   - photos prises avec le téléphone (une ou plusieurs pages) ;
--   - fichiers électroniques : PDF, Word, PowerPoint, Excel, images.
-- Les fichiers sont dans le stockage privé « documents » ; leur fiche (titre, classe, discipline…)
-- est dans la table public.documents. Un document est privé tant que son auteur ne le partage pas.
-- Le texte peut être lu par l'IA (facultatif) pour retrouver le document par la recherche.

-- ---------- Fiche de chaque document ----------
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
  -- On ne partage que ce qu'on a le droit de partager.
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

-- Les fichiers d'un document sont forcément dans le dossier de son auteur ;
-- les statuts VALIDE et OFFICIEL ne sont donnés que par le serveur (relecteurs).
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

-- ---------- Stockage privé des fichiers ----------
-- 10 Mo par fichier ; seulement des images, PDF et documents bureautiques.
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

-- Chacun écrit et supprime seulement dans son dossier : documents/<son identifiant>/…
drop policy if exists "documents: déposer dans son dossier" on storage.objects;
create policy "documents: déposer dans son dossier" on storage.objects for insert to authenticated
  with check (bucket_id = 'documents' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "documents: supprimer dans son dossier" on storage.objects;
create policy "documents: supprimer dans son dossier" on storage.objects for delete to authenticated
  using (bucket_id = 'documents' and (storage.foldername(name))[1] = auth.uid()::text);
-- Lire : ses propres fichiers, ou ceux d'un document partagé.
drop policy if exists "documents: lire" on storage.objects;
create policy "documents: lire" on storage.objects for select to authenticated
  using (bucket_id = 'documents' and (
    (storage.foldername(name))[1] = auth.uid()::text
    or exists (select 1 from public.documents d where d.partage and storage.objects.name = any (d.fichiers))
  ));

-- ---------- Lecture du texte par l'IA : nouvelle action comptée dans les quotas ----------
alter table public.usage drop constraint if exists usage_action_check;
alter table public.usage add constraint usage_action_check
  check (action in ('fiche', 'correction', 'ameliorer', 'eleve', 'document'));
