-- SUNU ÉDUC — migration du 5 décembre 2026 : bibliothèque commune (manuels, fiches modèles, évaluations).
-- À exécuter une fois, après 20261205_referentiel.sql : Supabase > SQL Editor > coller > Run.
--
-- Contrairement aux « documents » de chaque enseignant, ces ressources sont communes à tous les comptes
-- enseignants, en lecture seule. Leur texte est rangé page par page pour que l'assistant et les fiches
-- puissent s'y appuyer et citer la page. Le contenu est chargé à part (fichiers bibliotheque-*.sql),
-- hors de ce dépôt public : les manuels appartiennent au ministère et à leurs auteurs.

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

-- Lecture pour les enseignants connectés (pas les élèves ni les parents) ; aucune écriture depuis l'application.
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
