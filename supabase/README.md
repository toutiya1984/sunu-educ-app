# Supabase — base de données et fonctions serveur

## Base de données

1. Nouvelle installation : Supabase › SQL Editor › coller `schema.sql` › Run.
2. Puis chaque fichier de `migrations/`, dans l'ordre des dates.

Installation existante : appliquer seulement les migrations pas encore passées, **dans cet ordre** : `roles_proteges`, `documents`, `assistant`, `planete`, `referentiel`, `bibliotheque`, `directeur`, puis les fichiers de contenu `bibliotheque-1.sql`, `bibliotheque-2.sql`, `bibliotheque-3.sql`, et la collection originale `contenus/methodes-pedagogiques.sql` (21 pages, publiable : texte de SUNU ÉDUC ; à régénérer avec `contenus/generer.py` après modification du `.md`). Les appliquer avant de mettre en ligne la nouvelle version de l'application.

| Migration | Effet |
|---|---|
| `20261206_directeur.sql` | Vue Directeur : table `ecoles` (nom, IEF, code à 6 caractères), inscription des enseignants par code, visa du cahier journal. Le directeur lit seulement des chiffres par classe (appels, taux d'absence, séances, devoirs, moyenne) par des fonctions ; il n'a accès à aucune table des enseignants ni aux noms des élèves. Nommer un directeur : `update public.profiles set role = 'directeur' where id = '<identifiant>';` |
| `20261205_roles_proteges.sql` | Directeur, Inspecteur et Formateur ne peuvent plus être choisis par l'utilisateur ; l'administrateur les attribue. |
| `20261205_bibliotheque.sql` | Bibliothèque commune (manuels, fiches modèles, évaluations), texte page par page, lecture seule pour les enseignants. Le contenu se charge ensuite avec les fichiers `bibliotheque-1.sql`, `bibliotheque-2.sql`… fournis à part (pas dans ce dépôt public). |
| `20261205_referentiel.sql` | Référentiel des programmes (franco-arabe CI–CM2, arabe 4e–Terminale), voir `referentiel/README.md`. |
| `20261205_planete.sql` | Adaptations à PLANETE 3.0 : retards à l'appel, trimestres et compositions, cahier journal. |
| `20261205_assistant.sql` | Quota de l'assistant et index de recherche dans le texte des documents. |
| `20261205_documents.sql` | Bibliothèque de documents : table `documents`, stockage privé `documents` (10 Mo par fichier ; photos, PDF, Word, PowerPoint, Excel), règles d'accès, lecture du texte par l'IA. |

## Fonctions serveur

Chaque dossier de `functions/` contient un fichier `index.ts` complet, prêt à coller dans l'éditeur.
Supabase › Edge Functions › nom de la fonction › Code › coller › Deploy.
Pour les trois fonctions, « Verify JWT » est désactivé : `ia` et `paiement` vérifient elles-mêmes la connexion, et PayDunya appelle `paiement-retour` sans connexion.

| Fonction | Rôle |
|---|---|
| `ia` | Fiches (appuyées sur les documents), assistant qui cherche dans les documents et cite ses sources, corrections par photo, améliorations, espace élève, lecture du texte des documents. Vérifie les quotas. La photo d'une copie n'est pas gardée. |
| `paiement` | Crée la facture PayDunya (Wave, Orange Money, Free Money, carte). |
| `paiement-retour` | Confirme le paiement auprès de PayDunya, puis active l'offre. |

Les trois fichiers répètent les mêmes outils communs (offres, quotas, connexion) pour pouvoir être collés un par un.
**Pour changer un prix ou un quota, modifier `OFFRES` dans `paiement` et `paiement-retour`, ou `QUOTAS` dans les trois fichiers.**

Tarifs actuels : Enseignant Pro 2 000 F/mois, 20 000 F/an ; Pack examens 2 000 F (2 mois).

## Secrets (Supabase › Edge Functions › Secrets)

| Secret | Utilité |
|---|---|
| `ANTHROPIC_API_KEY` | Clé de l'API Claude |
| `CLAUDE_MODEL`, `FICHE_MODELE` | Modèles utilisés (facultatif) |
| `APP_URL` | Adresse de l'application (CORS et retours de paiement) |
| `PILOTE_JUSQUA` | Date de fin de la phase pilote gratuite, ex. `2027-03-31` |
| `PAYDUNYA_MASTER_KEY`, `PAYDUNYA_PRIVATE_KEY`, `PAYDUNYA_TOKEN` | Clés PayDunya |
| `PAYDUNYA_BASE` | Adresse de l'API PayDunya (facultatif, pour les essais) |
