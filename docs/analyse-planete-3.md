# PLANETE 3.0 et SUNU ÉDUC : analyse et adaptations

5 décembre 2026. Analyse faite à partir de quatre photos d'écran prises dans une école (compte Directeur), des annonces publiques du ministère et de trois guides d'utilisation officiels de la DPTIC : *Gestion des élèves* (v1.2, novembre 2026), *Gestion du personnel* (v1.1, novembre 2026) et *Configuration* (v1.3, décembre 2026). Aucune donnée d'élève n'a été reprise dans SUNU ÉDUC, et les guides ne sont pas recopiés dans ce dépôt public.

## 1. Ce qu'est PLANETE 3.0

- **Plateforme officielle du ministère de l'Éducation nationale** (« Paquet de Logiciels Académiques Normalisés pour les Établissements et Écoles »), lancée officiellement le 3 octobre 2025 et généralisée pour la rentrée 2026-2027.
- Rôle annoncé : gestion administrative et pédagogique des écoles, de l'identification des élèves et des personnels jusqu'aux évaluations, notes, bulletins, transferts et tableaux de bord. Elle fait partie d'un ensemble de cinq plateformes ministérielles (PLANETE 3, EDUSTAT, SENKALA, TAGGATU, RAMATU).
- Le ministre a fixé la ligne : ne plus multiplier les outils, mais les faire réellement utiliser.
- Les inscriptions et réinscriptions passent progressivement par PLANETE 3 dès 2026-2027.

### Modules vus sur les écrans

| Module | Contenu observé |
|---|---|
| Connexion | Identifiant `prenom.nom@education.sn`, ou code d'établissement ; comptes élèves (sous-domaines `eleve` et `sso-eleves`). |
| Tableau de bord | Mail professionnel, transferts en attente, évaluations programmées (7 j), agents absents, demandes d'absence, actualités, absences et retards du jour, enseignements du jour (progression des cahiers de textes), régularisation des données élèves (acte de naissance, dates). Année 2026-2027, 1er trimestre. |
| Élèves | Classes par niveau et division (CIA, CIB, CIC, CPA, CPB… CM2B) ; transferts entrant et sortant ; affectation ; modèle Excel ; import d'élèves ; examen d'entrée ; reprise de scolarité ; élèves archivés ; statistiques ; inscriptions ; état civil ; effectifs filles/garçons par niveau ; redoublants. |
| Liste d'une classe | Nom, IEN, e-mail `@education.sn`, date et lieu de naissance, statut (passant), extrait de naissance, certificat de scolarité, quitus bibliothèque ; export PDF et Excel. |
| Autres menus | Établissement, Annuaire, Configuration, Personnel, Emploi du temps, **Cahier journal**, **Compositions**, **Remédiation**, Utilisateurs, Assistance. |

### Ce qu'apportent les guides officiels

| Sujet | Ce que dit le guide | Conséquence pour SUNU ÉDUC |
|---|---|---|
| Accès des enseignants | Les enseignants « craie en main » n'utilisent pas planete3.education.sn mais leur espace **apps.education.sn** (classes, cours, évaluations, emploi du temps, demandes d'absence). Le chef d'établissement génère leur mot de passe. | Notre public est l'enseignant : SUNU ÉDUC prépare ce qu'il saisira dans son espace apps.education.sn. |
| Identité des élèves | L'IEN identifie chaque élève ; recherche d'abord par IEN pour éviter les doublons ; un champ **Surnom** distingue les homonymes. | SUNU ÉDUC ne garde jamais l'IEN ; deux homonymes sont écrits en entier. |
| Listes de classe | Liste nominative exportable en Excel ou PDF (Élèves › nom de la classe). | Import de cet export : prénom et nom seulement. |
| Template d'enrôlement | Feuille « Données » (élémentaire : code et nom de l'école, identité, naissance, âge, sexe, extrait, niveau, statut) et feuille « Liste des valeurs valides ». Réservé au premier enrôlement. | Ce fichier sert à l'école, pas à l'enseignant : SUNU ÉDUC ne doit pas produire de fichier d'enrôlement. |
| Périodes | Élémentaire : **3 trimestres**, activés par le directeur à la date prévue. Moyen-secondaire : **2 semestres**, qui structurent évaluations et décompte des absences. | Trimestres à l'élémentaire, semestres de la 6e à la terminale ; l'enseignant choisit la période active. |
| Classes | Élémentaire : **classe normale, multigrade** (ex. CI-CP), **double flux** (ex. CE1A et CE1B). Moyen-secondaire : 6eA, 2SA… | Les trois types sont proposés à la création d'une classe. |
| Disciplines | Élémentaire : programmes préparamétrés (domaines **LC, MATH, ESVS, EPSA**, arabe, anglais ; activités par domaine et sous-domaine). Cycle moyen : matières du français (récitation, rédaction, orthographe, texte suivi de questions) et de l'arabe (dissertation, texte suivi de questions, rédaction) ; coefficients officiels non modifiables. | Liste de disciplines identique proposée dans les fiches, le cahier journal et les documents. |
| Emploi du temps | Élémentaire : déjà positionné d'après le modèle national, à confirmer par l'école. Grille du lundi au samedi, 8 h–19 h, par 30 minutes. | Horaires du cahier journal au même format. |
| Suivi | Rapport de performance par discipline et par semestre ; rapport de fin de journée (absences d'enseignants, incidents). | Hors du périmètre de l'enseignant : pas de doublon dans SUNU ÉDUC. |
| Parents et élèves | **PLANETE PARENT** (filiation, paiement en ligne des frais) et **PLANETE ÉLÈVE** (IEN et mot de passe confidentiels). | L'espace élève de SUNU ÉDUC reste un soutien scolaire avec l'IA ; pas de paiement de frais ni de bulletin. |
| Personnel | Les données des agents viennent de **MIRADOR** ; PLANETE ne les modifie pas. | Aucune gestion du personnel dans SUNU ÉDUC. |
| Sécurité | Ne jamais partager les identifiants dans une liste publique ou un groupe de messagerie ; état civil et coordonnées des parents confidentiels. | Mêmes règles dans SUNU ÉDUC. |

## 2. Conclusion stratégique

**PLANETE est la référence administrative officielle. SUNU ÉDUC ne doit pas la concurrencer, mais la compléter.**

| | PLANETE 3.0 | SUNU ÉDUC |
|---|---|---|
| Nature | Registre officiel de l'école (ministère) | Atelier de préparation de l'enseignant |
| Utilisateur principal | Directeur, administration | Enseignant, sur son téléphone |
| Points forts | Identification, état civil, transferts, bulletins officiels, statistiques nationales | Fiches CEB et مذكرة, correction par photo, assistant IA, bibliothèque de documents, hors connexion, arabe |
| Données d'élèves | Complètes (IEN, état civil…) | Minimales : prénom et initiale du nom |

Règles qui en découlent :

1. **Ne pas refaire ce que PLANETE fait** : pas d'état civil, d'IEN, de transferts, d'inscriptions, de bulletins officiels ni de gestion du personnel.
2. **Éviter la double saisie** : ce que l'enseignant prépare dans SUNU ÉDUC doit se recopier dans PLANETE en un geste (copier-coller, export Excel).
3. **Parler le même langage** : classes nommées comme dans PLANETE (CE2A…), année scolaire et trimestres, compositions, absences et retards, cahier journal, remédiation.
4. **Minimiser les données** : ne jamais importer l'IEN, la date ou le lieu de naissance, l'e-mail ou les pièces d'état civil.
5. **Ne pas imiter PLANETE** : pas de logo, de nom ni d'écran de connexion qui ressemblent à ceux du ministère.
6. **Interconnexion officielle plus tard seulement** : PLANETE n'a pas d'accès public pour les applications extérieures (aucun trouvé). Une connexion directe ne se fera qu'avec un accord du ministère, jamais avec les identifiants d'un directeur.

## 3. Adaptations faites dans SUNU ÉDUC (5 décembre 2026)

| Besoin vu dans PLANETE | Adaptation dans SUNU ÉDUC |
|---|---|
| Listes de classes (export Excel) | **Import de la liste depuis le fichier Excel ou CSV de PLANETE** : seuls le prénom et l'initiale du nom sont gardés (nom complet en option, et automatiquement pour deux homonymes). IEN, e-mail, dates : ignorés. |
| Classes CIA, CPB, CE2A… | Nom de classe suggéré « comme dans PLANETE ». |
| Absences et retards du jour | Appel : une touche = absent, deux = en retard, trois = présent. Totaux d'absences et de retards par trimestre. |
| Année scolaire, trimestres ou semestres, compositions | Notes par **trimestre (élémentaire) ou semestre (6e à terminale)**, devoirs ou **compositions**, moyenne indicative, **export Excel de la période** (notes, absences, retards) pour la saisie dans l'espace enseignant. |
| Types de classes | Création d'une classe **normale, multigrade (CI-CP) ou à double flux (CE1A et CE1B)**. |
| Disciplines des programmes | Liste proposée : LC, Mathématiques, ESVS, EPSA, arabe, anglais, Coran ; matières du français et de l'arabe ; disciplines du moyen-secondaire. |
| Cahier journal (progression des cahiers de textes) | **Cahier journal de la classe** : une fiche s'y ajoute en un geste ; séances cochées « faites » ; bouton **« Copier pour PLANETE »** pour coller la journée. |
| Remédiation | Bouton **« Préparer une remédiation »** : l'assistant reçoit les résultats de la classe (sans aucun nom) et propose groupes de besoin, activités et évaluation. |

Base de données : migration `supabase/migrations/20261205_planete.sql`.

## 4. Pistes suivantes

1. **Modèle Excel officiel** : récupérer le « Template xlsx » de PLANETE (menu Élèves) et l'export de la page Compositions, pour que l'export de SUNU ÉDUC ait exactement les mêmes colonnes.
2. **Vue Directeur** (rôle attribué par l'administrateur) : avancement des cahiers journaux et des évaluations des classes de l'école, sans accès aux données personnelles.
3. **Connexion avec l'adresse `@education.sn`** (lien par e-mail) en plus du téléphone, pour les enseignants qui ont leur messagerie professionnelle.
4. **Partenariat avec le ministère** (cellule informatique) : présenter SUNU ÉDUC comme outil pédagogique complémentaire, et demander un accès officiel pour l'échange des listes et des notes.

## 5. Points de vigilance vus sur les photos

- Le navigateur de l'ordinateur enregistre des identifiants et mots de passe, dont des comptes d'élèves : sur un ordinateur partagé, il vaut mieux ne pas les enregistrer et vider la liste (Chrome › Paramètres › Gestionnaire de mots de passe).
- Les listes d'élèves de PLANETE sont des données personnelles d'enfants : ne pas les photographier ni les partager sur WhatsApp.
- Windows n'est pas activé sur cet ordinateur : les mises à jour de sécurité peuvent être limitées.

## Sources

- Guides d'utilisation PLANETE 3.0 de la DPTIC (ministère de l'Éducation nationale) : Gestion des élèves v1.2, Gestion du personnel v1.1, Configuration v1.3. Documents fournis par l'utilisateur, non publiés ici.

- Le Soleil, AllAfrica, We Are Tech Africa (octobre 2025) : lancement officiel de PLANETE 3.
- OSIRIS (août 2026) : atelier de Saly, rôle de PLANETE 3 dans l'écosystème du ministère ; rentrée 2026-2027 et inscriptions dématérialisées.
