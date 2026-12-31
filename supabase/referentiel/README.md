# Référentiel des programmes (SUNU RÉFÉRENTIELS, CDC-11)

Données chargées par la migration `../migrations/20261205_referentiel.sql` dans la table `public.referentiel` (lecture seule pour les comptes connectés). Statut de toutes les lignes : **A_VALIDER**, jusqu'à la relecture par un inspecteur ou un conseiller pédagogique.

## Contenu actuel (5 décembre 2026)

| Fichier | Cycle | Niveaux | Disciplines | Lignes |
|---|---|---|---|---|
| `elementaire.json` | Élémentaire, école franco-arabe | CI, CP, CE1, CE2, CM1, CM2 | القرآن الكريم، الحديث، العبادات، التوحيد، السيرة، المحادثة، القراءة، القراءة والتعبير، القواعد، الخط، الإملاء، الأناشيد والمحفوظات | 526 |
| `secondaire.json` | Moyen-secondaire, arabe | 4e, 3e, 2nde, 1re, Terminale | اللغة العربية (axes, leçons, règles ; objectifs et évaluation en 1re et Terminale) | 44 |

Chaque ligne : niveau, discipline, mois, ordre dans l'année, axe (محور), contenu, objectif, évaluation, source.

## Sources et méthode

- **Élémentaire** : document Word « التّوزيعات السّنوية » (distribution annuelle) du Google Drive de l'enseignant. Extraction automatique par `extraire_annuelle.py` (cellules fusionnées comprises). Le document ne nomme pas les classes : chaque tableau est reconnu par sa première sourate (progression du Juz' 'Amma), ce que confirment la Sîra et les distributions mensuelles de l'Inspection d'académie de Dakar (mai 2018).
- **Moyen-secondaire** : PDF « برنامج المرحلة الإعدادية والثانوية » (16 pages, octobre 2017). Le texte extrait automatiquement du PDF étant déformé (ligatures arabes), les 16 pages ont été **transcrites à partir de leur image** dans `secondaire.py`.

Pour régénérer : `python3 extraire_annuelle.py annuelle.html elementaire.json` (après conversion du .doc en HTML avec LibreOffice) et `python3 secondaire.py`, puis reconstruire la migration.

## Écarté volontairement

Le dossier contenait aussi des programmes **d'autres pays** (Algérie : programme d'arabe de 4e année moyenne ; Koweït : objectifs du préscolaire ; Arabie saoudite : cours universitaire). Ils ne sont pas intégrés : SUNU ÉDUC ne présente que les programmes du Sénégal.

## Pas encore intégré

- Distributions mensuelles de l'IA de Dakar (mai 2018, décembre, 2016-2017) avec objectifs par semaine ; contenus de la 3e période (CI à CM2) ; module de formation arabe 2012 (texte illisible sans reconnaissance de caractères).
- **Programme officiel en français** du curriculum de l'éducation de base (LC, mathématiques, ESVS, EPSA), préscolaire et moyen-secondaire en français : absents du dossier fourni.

## Valider une ligne

Côté serveur seulement (SQL Editor) : `update public.referentiel set statut = 'VALIDE' where source = '…' and niveau = '…';`
