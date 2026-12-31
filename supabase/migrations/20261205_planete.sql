-- SUNU ÉDUC — migration du 5 décembre 2026 : adaptations à PLANETE 3.0.
-- À exécuter une fois, après 20261205_assistant.sql : Supabase > SQL Editor > coller > Run.
--
-- PLANETE 3.0 (ministère de l'Éducation nationale) gère l'administration de l'école :
-- identification des élèves, absences et retards, cahier journal, compositions, bulletins.
-- SUNU ÉDUC reste l'outil de préparation de l'enseignant ; ces ajouts suivent la même
-- organisation pour que l'enseignant recopie ses données dans PLANETE sans les retravailler.

-- ---------- Retards à l'appel (PLANETE : « Absences & retards du jour ») ----------
alter table public.appel add column if not exists retards text[] not null default '{}';

-- ---------- Trimestres et compositions (PLANETE : année scolaire et trimestres, « Compositions ») ----------
alter table public.devoirs add column if not exists trimestre smallint check (trimestre between 1 and 3);
alter table public.devoirs add column if not exists type text not null default 'devoir'
  check (type in ('devoir', 'composition'));

-- Trimestre d'une date : 1er trimestre d'octobre à décembre (rentrée comprise), 2e de janvier à mars, 3e d'avril à juillet.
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

-- ---------- Cahier journal (PLANETE : « Cahier journal », progression des cahiers de textes) ----------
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
