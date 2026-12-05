# SUNU ÉDUC — Audit du sprint 1 (jours 1–15)

Date : 4 décembre 2026 · Branche : `amelioration/sprint-1`
Référence : cahier des charges complémentaire SUNU ÉDUC 2.0 (CDC-01 à CDC-24).

## 1. Ce qui a été audité

| Élément | Où | État |
|---|---|---|
| Application web installable (PWA) | `index.html`, `sw.js`, `manifest.webmanifest` | Lu en entier |
| Fonctions serveur Supabase `ia`, `paiement`, `paiement-retour` | `supabase/functions/` (récupérées dans Claude le 5 décembre) | Lues en entier |
| Structure de la base et règles d'accès (RLS) | `supabase/schema.sql` | Lue en entier |
| Ancien prototype et moteur Python | dépôt `sunu-educ` | Survolé, non modifié |

## 2. Corrigé dans ce sprint

1. **Icônes d'installation** : `icon-192.png` était appelé mais absent. Icônes PNG 192, 512, « maskable » et iPhone ajoutées.
2. **Nouvel accueil (CDC-01)** : recherche, « Préparer une leçon », « Corriger une copie », classes du jour, dernières fiches. Le formulaire de fiche passe sur un écran à part (`#/creer`). Toutes les actions sont à une ou deux touches.
3. **Hors connexion (CDC-16)** :
   - les pages déjà ouvertes avec du réseau restent consultables (classes, fiches, profil) ;
   - l'appel, les notes et la liste des élèves s'enregistrent sans réseau puis sont envoyés au retour du réseau, sans doublon (la dernière valeur l'emporte) ;
   - l'en-tête affiche « Hors ligne · N en attente » ;
   - sans réseau, le profil ne renvoie plus vers l'écran « Bienvenue ».
4. **Erreurs auparavant silencieuses** : appel non enregistré, note rangée après correction (plantage si le devoir ne pouvait pas être créé), sauvegarde complète.
5. **Confidentialité sur téléphone partagé** : les copies locales sont effacées à la déconnexion ; la déconnexion est bloquée tant que des modifications attendent le réseau.
6. **Tests automatiques** : `tests/test_navigateur.py` (14 vérifications, mode avion compris) avec un faux Supabase.

Lancer les tests : `pip install playwright && playwright install chromium && python3 tests/test_navigateur.py`

## 2 bis. Ajouté le 5 décembre : bibliothèque de documents (CDC-10)

- Écran **Documents** (tuile sur l'accueil) : photographier un document page par page, ou importer des fichiers (PDF, Word, PowerPoint, Excel, images ; 10 Mo par fichier, 20 pages ou fichiers par document).
- Base du projet : table `documents` et stockage privé `documents` (migration `20261205_documents.sql`). Chaque enseignant dépose seulement dans son dossier ; un document est privé tant qu'il ne le partage pas, et le partage exige de confirmer ses droits.
- Lecture du texte par l'IA (photos et PDF, facultative, comptée dans les quotas) : le document se retrouve ensuite par un mot de son texte.
- Statuts « Validé » et « Officiel vérifié » réservés au serveur (relecteurs), comme le demande CDC-10.
- Limites : le texte des fichiers Word, PowerPoint et Excel n'est pas encore lu ; l'envoi demande du réseau.

## 2 ter. Ajouté le 5 décembre : SUNU ASSISTANT relié aux documents (CDC-06)

- Écran **Assistant** (tuile sur l'accueil) : toute demande pédagogique (séance, exercices, évaluation, résumé, remédiation, explication, progression…), avec des demandes rapides et une conversation suivie.
- Le serveur cherche dans le texte des documents de l'enseignant et des documents partagés (ou dans les documents qu'il a choisis, 5 au plus), envoie les passages utiles à l'IA, et renvoie la réponse avec ses **sources cliquables**.
- Règles données à l'IA : citer ses sources ; dire quand les documents ne couvrent pas la question ; ne jamais inventer un programme officiel ; seuls les documents « Officiel vérifié » ou « Validé » font foi.
- **Fiches appuyées sur les documents** : « Préparer une leçon » utilise les documents qui parlent de la leçon (case cochée par défaut), et chaque document propose « Préparer une fiche avec ce document ».
- Réservé aux enseignants (refus côté serveur pour les comptes Élève et Parent) ; quota mensuel « assistant ».
- Migration `20261205_assistant.sql` à appliquer.

## 2 quater. Ajouté le 5 décembre : adaptations à PLANETE 3.0

Voir `docs/analyse-planete-3.md`. Import des listes depuis l'export Excel/CSV de PLANETE (prénom et initiale seulement), retards à l'appel, notes par trimestre avec compositions et export Excel, cahier journal avec « Copier pour PLANETE », remédiation préparée par l'assistant sans nom d'élève. Migration `20261205_planete.sql`.

## 2 quinquies. Ajouté le 5 décembre : référentiel des programmes (CDC-11)

- Table `referentiel` (migration `20261205_referentiel.sql`), 570 lignes : distribution annuelle franco-arabe CI–CM2 (12 matières) et progression d'arabe 4e–Terminale. Statut **A_VALIDER**. Détails et sources : `supabase/referentiel/README.md`.
- « Préparer une leçon » : choisir sa leçon dans le programme (mois en cours en évidence) ; l'extrait du programme est transmis à l'IA. Écran « Programme » par classe.
- Toutes les migrations ont été appliquées sur une base PostgreSQL 16 de test imitant Supabase : elles passent, et les règles d'accès ont été vérifiées avec deux comptes (rôle réservé refusé, statut OFFICIEL impossible pour un enseignant, fichier hors dossier refusé, classes et cahier journal invisibles pour un autre enseignant, référentiel en lecture seule).

## 2 sexies. Ajouté le 5 décembre : bibliothèque commune

- Tables `ressources` et `ressources_pages` (migration `20261205_bibliotheque.sql`) : 22 ressources, 338 pages (projets de manuels 2026 de l'enseignement arabo-islamique : arabe 2e année, sciences et physique-chimie 3e année, physique-chimie 4e année du moyen ; Rafiq CM1 ; fiches modèles CI à CM2 ; épreuves et compositions). Lecture seule, réservée aux enseignants.
- Texte extrait avec pypdf ; pages scannées ou à police mal codée lues par reconnaissance de caractères (Tesseract, arabe) et signalées « à relire ». Adresses e-mail et numéros de téléphone retirés.
- Contenu chargé par des fichiers SQL fournis à part, **pas dans ce dépôt public** (droits du ministère et des auteurs).
- Recherche sans voyelles (harakat) dans les documents et la bibliothèque. L'assistant et les fiches s'appuient sur les pages utiles et citent « titre — p. N » avec un lien vers la page.

## 3. Risques restant à traiter (par priorité)

| # | Risque | Exigence | Action |
|---|---|---|---|
| 1 | ~~Règles d'accès non vérifiables.~~ **Vérifiées le 5 décembre** (`supabase/schema.sql`) : RLS active sur les 8 tables ; classes, appel, devoirs et notes réservés au propriétaire ; offre et date d'expiration non modifiables par l'utilisateur ; usage et paiements écrits seulement par le serveur. Reste à tester sur la vraie base avec deux comptes. | SEC-02, SEC-07 | Test croisé avec deux comptes. |
| 2 | ~~Chacun choisit son rôle.~~ **Corrigé** : migration `20261205_roles_proteges.sql` et choix limité à Enseignant(e), Élève, Parent dans l'application. | CDC-13 | Appliquer la migration ; revoir les comptes déjà déclarés Directeur, Inspecteur ou Formateur. |
| 3 | ~~Fonctions absentes du dépôt.~~ **Ajoutées** dans `supabase/functions/`. Clés côté serveur, quotas vérifiés, photo non gardée, paiement reconfirmé auprès de PayDunya. Points restants : `APP_URL` doit être renseigné (sinon CORS ouvert à tous) ; deux demandes simultanées peuvent dépasser le quota d'une unité. | SEC-10, SEC-13 | Vérifier le secret `APP_URL`. |
| 4 | Pas de suppression de compte en libre-service. | SEC-09 | Ajouter « Supprimer mon compte » avec confirmation. |
| 5 | Mot de passe oublié : « contactez l'administrateur ». | Ergonomie | Proposer directement la connexion par code SMS. |
| 6 | Tarif décidé : Enseignant Pro à 2 000 F/mois et 20 000 F/an, dans l'application et dans les trois fonctions serveur. | CDC-22 | Redéployer `paiement` et `paiement-retour` avant la fin de la phase pilote. |
| 7 | Tout le code tient dans un seul fichier. | CDC-23 | Découper en modules avant d'ajouter SUNU SEARCH et SUNU JOURNAL. |

## 4. Limites de ce sprint

- Les tests utilisent un faux Supabase : il faut refaire le parcours hors connexion sur un vrai téléphone Android (mode avion), avec un compte de test.
- Une modification faite sans réseau et refusée ensuite par le serveur est signalée à l'enseignant mais n'est pas conservée.
- Créer une classe ou un devoir demande toujours du réseau (identifiant attribué par le serveur).
