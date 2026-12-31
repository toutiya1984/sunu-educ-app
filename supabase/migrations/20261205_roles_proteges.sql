-- SUNU ÉDUC — migration du 5 décembre 2026 : rôles protégés (CDC-13).
-- À exécuter une fois : Supabase > SQL Editor > coller ce fichier > Run.
--
-- Avant : chacun pouvait se déclarer Directeur, Inspecteur ou Formateur dans « Mon profil ».
-- Après : l'utilisateur choisit seulement Enseignant(e), Élève ou Parent.
-- Les rôles Directeur, Inspecteur et Formateur sont attribués par l'administrateur
-- (SQL Editor ou fonction serveur avec la clé service).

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

-- Pour attribuer un rôle (exemple, à adapter) :
--   update public.profiles set role = 'directeur' where id = '<identifiant de l''utilisateur>';

-- Pour voir les comptes qui s'étaient déjà déclarés Directeur, Inspecteur ou Formateur :
--   select id, nom, ecole, role, created_at from public.profiles
--   where role in ('directeur', 'inspecteur', 'formateur') order by created_at;
