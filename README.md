# SUNU ÉDUC

La plateforme des enseignants du Sénégal : fiches de leçon (CEB et مذكرة), correction des copies par photo, appel et notes, bibliothèque de documents (photos de pages, PDF, Word…), assistant IA qui s'appuie sur ces documents et cite ses sources, espace élève. Application web installable sur téléphone (PWA), avec Supabase et l'IA Claude.

Ce dépôt est le **projet unique** de SUNU ÉDUC. Il regroupe tout le travail fait depuis le début : l'application, le code serveur, la base de données, les anciens prototypes et les documents.

## Contenu

| Dossier ou fichier | Contenu |
|---|---|
| `index.html`, `sw.js`, `manifest.webmanifest`, icônes | **L'application en ligne** (servie telle quelle, sans compilation). |
| `supabase/schema.sql` | Structure de la base et règles d'accès (chacun ne voit que ses données). |
| `supabase/migrations/` | Modifications de la base à appliquer après `schema.sql`, dans l'ordre des dates. |
| `supabase/functions/` | Fonctions serveur : `ia` (fiches, corrections, espace élève), `paiement` et `paiement-retour` (PayDunya). |
| `tests/` | Tests automatiques dans un navigateur, avec un faux Supabase. |
| `docs/` | Analyse de PLANETE 3.0 et liste des documents rédigés avec Claude. |
| `archives/prototype-v1/` | Premier prototype (pages simples et moteur Python de recherche documentaire). |
| `archives/claude/` | Prototypes web faits avec Claude (« Recherche », « Atelier pédagogique »). |
| `AUDIT.md` | Audit et suivi des risques. |

## Mettre en ligne

- **Application** : les fichiers de la racine de `main` sont servis tels quels (GitHub Pages ou tout hébergement de fichiers). Changer `VERSION` dans `sw.js` à chaque nouvelle version.
- **Base et fonctions** : voir `supabase/README.md`.

## Tester

```sh
pip install playwright && playwright install chromium
python3 tests/test_navigateur.py
```

## Règles

- Aucune clé secrète dans ce dépôt. Les clés (Claude, PayDunya, Supabase service) sont des secrets Supabase.
- La clé `sb_publishable_…` visible dans `index.html` est publique par nature ; la sécurité repose sur les règles d'accès de `supabase/schema.sql`.
- Données fictives uniquement pour les démonstrations.
- Toute note ou fiche produite par l'IA est relue par l'enseignant.
- La visibilité publique du dépôt ne constitue pas une licence de réutilisation du code.
