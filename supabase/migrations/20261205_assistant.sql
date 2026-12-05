-- SUNU ÉDUC — migration du 5 décembre 2026 : SUNU ASSISTANT relié aux documents (CDC-06).
-- À exécuter une fois, après 20261205_documents.sql : Supabase > SQL Editor > coller > Run.
--
-- L'assistant (fonction « ia », action « assistant ») cherche dans le texte des documents
-- de l'enseignant et des documents partagés, puis répond en citant ses sources.

-- Nouvelle action comptée dans les quotas.
alter table public.usage drop constraint if exists usage_action_check;
alter table public.usage add constraint usage_action_check
  check (action in ('fiche', 'correction', 'ameliorer', 'eleve', 'document', 'assistant'));

-- Index de recherche sur le texte seul (celui qu'utilise l'assistant).
create index if not exists documents_texte_idx on public.documents
  using gin (to_tsvector('simple', texte));
