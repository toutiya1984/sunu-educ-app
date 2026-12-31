"""Transforme methodes-pedagogiques.md en methodes-pedagogiques.sql (bibliothèque commune de SUNU ÉDUC).
Texte original de SUNU ÉDUC : il peut être publié dans ce dépôt, contrairement aux manuels."""
import pathlib, uuid
ICI = pathlib.Path(__file__).parent
blocs = [b.strip() for b in (ICI / "methodes-pedagogiques.md").read_text().split("=====")]
titre = blocs[0].splitlines()[0].lstrip("# ").strip()
pages = [blocs[0].split("\n", 1)[1].strip() + "\n\n" + blocs[1]] + blocs[2:]
rid = uuid.uuid5(uuid.NAMESPACE_URL, "sunu-educ:methodes-pedagogiques")
q = lambda s: "'" + s.replace("'", "''") + "'"
sql = ["-- SUNU ÉDUC — collection « " + titre + " ». Généré par generer.py ; rejouable.",
       "-- À exécuter après la migration 20261205_bibliotheque.sql : Supabase > SQL Editor > coller > Run.",
       f"delete from public.ressources where id = '{rid}';",
       "insert into public.ressources (id, titre, type, cycle, niveau, discipline, langue, origine, fichier, methode, pages) values "
       f"('{rid}', {q(titre)}, 'guide', '', '', 'Pédagogie', 'fr', 'SUNU ÉDUC — texte original', '', 'texte', {len(pages)});",
       "insert into public.ressources_pages (ressource_id, page, texte) values"]
sql.append(",\n".join(f"('{rid}', {i}, {q(p)})" for i, p in enumerate(pages, 1)) + ";")
(ICI / "methodes-pedagogiques.sql").write_text("\n".join(sql) + "\n")
print(len(pages), "pages", rid)
