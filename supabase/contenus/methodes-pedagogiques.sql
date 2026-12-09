-- SUNU ÉDUC — collection « Méthodes pédagogiques, anciennes et nouvelles — collection SUNU ÉDUC ». Généré par generer.py ; rejouable.
-- À exécuter après la migration 20261205_bibliotheque.sql : Supabase > SQL Editor > coller > Run.
delete from public.ressources where id = 'd96b0d7c-30ee-5595-b61c-c8cab2c452e0';
insert into public.ressources (id, titre, type, cycle, niveau, discipline, langue, origine, fichier, methode, pages) values ('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 'Méthodes pédagogiques, anciennes et nouvelles — collection SUNU ÉDUC', 'guide', '', '', 'Pédagogie', 'fr', 'SUNU ÉDUC — texte original', '', 'texte', 21);
insert into public.ressources_pages (ressource_id, page, texte) values
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 1, 'Texte original rédigé pour SUNU ÉDUC (décembre 2026). Synthèse de connaissances générales sur les méthodes ; à faire relire par un inspecteur ou un formateur avant de le présenter comme référence officielle.

Sommaire et tableau d''ensemble

Cette collection présente les grandes méthodes d''enseignement, des plus anciennes aux plus récentes, et dit quand chacune est utile dans une classe sénégalaise (élémentaire, moyen, franco-arabe, daara).

Méthodes anciennes ou traditionnelles
2. Méthode magistrale (exposé du maître)
3. Mémorisation et récitation (école coranique, daara)
4. Lecture : méthode syllabique
5. Lecture : méthode globale
6. Lecture : méthode mixte
7. Pédagogie par objectifs (PPO)
8. Éducation nouvelle et méthodes actives (Freinet, Montessori, Decroly)

Méthodes actuelles
9. Approche par les compétences (APC) et curriculum de l''éducation de base (CEB)
10. Pédagogie de l''intégration
11. Enseignement explicite
12. Pédagogie différenciée
13. Démarche d''investigation (sciences)
14. Pédagogie de projet
15. Classe inversée
16. Enseigner au bon niveau (TaRL) et remédiation par groupes
17. Lecture en langues nationales et approche bilingue
18. Mathématiques : concret, imagé, abstrait (méthode dite « de Singapour »)
19. Grands groupes et classes multigrades
20. Évaluation formative et remédiation
21. طرائق التدريس (résumé en arabe pour les classes franco-arabes)

Comment choisir ? Aucune méthode n''est bonne pour tout. Un bon enseignant combine : un temps d''exposé court et clair (explicite), un temps où les élèves cherchent (actif, investigation), un temps d''entraînement, puis une évaluation suivie d''une remédiation. Le curriculum sénégalais (CEB) demande de viser des compétences et de les intégrer dans des situations de la vie courante.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 2, 'Méthode magistrale (exposé du maître)

Époque : la plus ancienne forme d''enseignement scolaire ; dominante en Afrique francophone jusqu''aux années 1980.

Principe : le maître détient le savoir et l''expose ; les élèves écoutent, prennent note, répètent. On l''appelle aussi méthode transmissive, expositive ou dogmatique ; en arabe الطريقة الإلقائية.

Déroulement type : rappel de la leçon précédente ; exposé du maître au tableau ; questions de contrôle ; résumé copié ; exercices d''application.

Avantages : rapide ; adaptée à une grande quantité d''informations ; utile pour présenter une notion nouvelle que les élèves ne peuvent pas découvrir seuls ; facile dans les classes pléthoriques.

Limites : élèves passifs ; l''attention baisse après 10 à 15 minutes ; le maître ne sait pas qui a compris ; peu de place pour la pratique.

Bon usage aujourd''hui : garder des exposés courts (moins de 10 minutes), illustrés, suivis tout de suite d''une activité des élèves et de questions à toute la classe (ardoise levée). C''est la base de l''« enseignement explicite » (page 11), qui en corrige les défauts.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 3, 'Mémorisation et récitation (école coranique, daara)

Époque : tradition séculaire de l''enseignement islamique, encore vivante dans les daaras et les classes de Coran.

Principe : l''élève apprend par cœur un texte (le Coran, des poèmes, des règles) par répétition, à voix haute, sous le contrôle du maître (serigne, oustaz). Le texte est écrit sur la tablette (alluha), récité, puis effacé quand il est su.

Déroulement type : le maître lit ou fait lire le passage ; l''élève répète par petites parties ; récitation devant le maître qui corrige la prononciation (tajwid) ; révision régulière des passages anciens.

Avantages : mémoire très entraînée ; rigueur de la prononciation ; progression individuelle (chacun avance à son rythme) ; lien fort entre maître et élève.

Limites : risque de réciter sans comprendre le sens ; peu de travail d''écriture libre et de raisonnement si on s''arrête là.

Bon usage aujourd''hui : garder la force de la répétition et de la révision espacée, et y ajouter l''explication du sens, des questions de compréhension et l''utilisation du vocabulaire appris. Dans les écoles franco-arabes, la récitation se combine avec les autres méthodes de cette collection.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 4, 'Lecture : méthode syllabique

Époque : méthode la plus ancienne d''apprentissage de la lecture (le « b-a, ba »).

Principe : partir des lettres et des sons, les combiner en syllabes, puis en mots et en phrases. On va de la plus petite unité au sens : lettre → son → syllabe → mot → phrase. On l''appelle aussi méthode synthétique ou alphabétique.

Déroulement type : présentation d''un son et de sa lettre (étude du son) ; reconnaissance du son dans des mots dits à l''oral ; lecture de syllabes au tableau ; lecture de mots puis de petites phrases construits avec les sons déjà appris ; écriture.

Avantages : très efficace pour le décodage ; l''élève peut lire seul des mots nouveaux ; adaptée aux langues écrites comme elles se prononcent (wolof, pulaar, arabe vocalisé).

Limites : au début, les textes lus ont peu de sens ; risque d''une lecture lente, ânonnée, sans compréhension si l''on ne travaille pas aussi le sens.

Bon usage aujourd''hui : les recherches sur la lecture montrent que l''enseignement systématique du lien entre lettres et sons est indispensable. On le complète par la compréhension orale, le vocabulaire et la lecture de vrais petits textes dès que possible.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 5, 'Lecture : méthode globale

Époque : proposée au début du 20e siècle (Ovide Decroly, Belgique), très répandue en France dans les années 1960–1980.

Principe : partir du sens. L''enfant reconnaît d''abord des mots et des phrases entières, comme des images, à partir de textes qui l''intéressent ; l''analyse des lettres et des sons vient plus tard, ou se fait d''elle-même.

Déroulement type : un texte court lié à la vie de la classe est lu par le maître ; les élèves le mémorisent et reconnaissent des mots ; on compare des mots qui se ressemblent ; on reconstitue des phrases avec des étiquettes.

Avantages : motivation ; lecture tout de suite porteuse de sens ; place à l''expression des élèves.

Limites : les élèves qui ne découvrent pas seuls le code n''arrivent pas à lire des mots nouveaux ; mémoire saturée ; difficultés en orthographe. La méthode globale « pure » est aujourd''hui abandonnée par la plupart des systèmes éducatifs.

Bon usage aujourd''hui : en garder l''idée que lire, c''est comprendre, et quelques mots-outils fréquents appris globalement (et, est, le, la…), mais toujours avec un enseignement explicite du code.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 6, 'Lecture : méthode mixte

Époque : à partir des années 1970–1980 ; c''est la démarche de la plupart des manuels de lecture de l''élémentaire.

Principe : commencer par une phrase ou un petit texte compris (temps global), en extraire un mot puis un son (temps d''analyse), étudier ce son, puis le réutiliser dans de nouveaux mots et phrases (temps de synthèse). On l''appelle aussi méthode analytico-synthétique.

Déroulement type d''une leçon de lecture :
1. Phase orale : image ou situation, phrase-clé dite par les élèves.
2. Phase globale : lecture de la phrase écrite.
3. Phase analytique : on isole le mot, puis la syllabe, puis le son étudié.
4. Phase synthétique : nouvelles syllabes et nouveaux mots formés avec ce son.
5. Lecture de phrases, puis écriture.

Avantages : équilibre entre le sens et le code ; démarche connue des maîtres et des manuels.

Limites : si la phase globale dure trop longtemps, on retombe dans les défauts de la méthode globale.

Bon usage aujourd''hui : faire vite la phase globale et donner la plus grande place au code (sons, syllabes, mots nouveaux), avec beaucoup de lecture à voix haute par les élèves eux-mêmes.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 7, 'Pédagogie par objectifs (PPO)

Époque : née aux États-Unis dans les années 1950–1960 (Ralph Tyler, Benjamin Bloom, Robert Mager) ; base des programmes sénégalais avant le passage aux compétences dans les années 2000.

Principe : découper ce qu''il faut apprendre en objectifs précis et observables. Un objectif opérationnel dit ce que l''élève saura faire, dans quelles conditions et avec quel niveau de réussite. Exemple : « À la fin de la séance, l''élève doit pouvoir écrire sans erreur 4 nombres sur 5 dictés entre 100 et 999. »

Outils connus : la taxonomie de Bloom (connaître, comprendre, appliquer, analyser, synthétiser, évaluer) ; les verbes d''action (identifier, calculer, écrire…) au lieu de verbes flous (savoir, comprendre).

Avantages : séances bien préparées ; évaluation claire ; l''objectif spécifique de la fiche de préparation vient de cette pédagogie.

Limites : savoirs en miettes ; l''élève réussit chaque petit objectif sans savoir les mobiliser ensemble dans une situation réelle.

Bon usage aujourd''hui : garder la formulation précise des objectifs de séance (ce que demande encore la fiche de préparation), mais les relier à une compétence et à une situation d''intégration (pages 9 et 10).'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 8, 'Éducation nouvelle et méthodes actives (Freinet, Montessori, Decroly)

Époque : fin du 19e et première moitié du 20e siècle, en Europe ; influence durable sur la formation des maîtres.

Principe commun : l''enfant apprend en agissant, en manipulant, en cherchant ; le maître organise le milieu et accompagne plutôt qu''il n''expose. On parle de méthodes actives.

Maria Montessori (Italie) : matériel concret à manipuler, conçu pour que l''enfant se corrige lui-même ; liberté de choisir son activité ; très connue pour le préscolaire.

Célestin Freinet (France) : la classe produit de vrais écrits (texte libre, journal scolaire, correspondance avec une autre école) ; plans de travail individuels ; coopérative de classe.

Ovide Decroly (Belgique) : centres d''intérêt tirés de la vie de l''enfant ; observation, association, expression ; à l''origine de la méthode globale.

Avantages : motivation, autonomie, sens des apprentissages.

Limites : demande du matériel, du temps et des effectifs raisonnables ; les élèves les plus faibles peuvent se perdre sans guidage.

Bon usage au Sénégal : matériel local (cailloux, capsules, bâtonnets, bouteilles), correspondance entre classes, journal de classe affiché, coins de lecture ; et toujours un temps de synthèse guidé par le maître.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 9, 'Approche par les compétences (APC) et curriculum de l''éducation de base (CEB)

Époque : adoptée par de nombreux pays d''Afrique francophone dans les années 2000 ; au Sénégal, le curriculum de l''éducation de base (CEB) organise l''élémentaire selon cette approche.

Principe : une compétence est la capacité de mobiliser un ensemble de savoirs, savoir-faire et savoir-être pour résoudre une situation de la vie réelle. On ne vise plus seulement des objectifs séparés, mais leur utilisation ensemble.

Organisation du CEB : le programme est découpé en domaines (langue et communication ; mathématiques ; éducation à la science et à la vie sociale ; éducation physique, sportive et artistique), en compétences de base, en paliers et en objectifs d''apprentissage. L''élémentaire est organisé en étapes (CI–CP, CE1–CE2, CM1–CM2).

Démarche d''une séance APC :
1. Mise en situation : un problème proche de la vie des élèves.
2. Recherche par les élèves (seuls ou en groupes).
3. Mise en commun et confrontation.
4. Synthèse et institutionnalisation par le maître (ce qu''il faut retenir).
5. Application et entraînement.
6. Évaluation.

Avantages : apprentissages utiles et durables ; élèves actifs.

Limites : demande du temps et des maîtres formés ; dans les grandes classes, risque que seuls quelques élèves cherchent vraiment.

Conseil : SUNU ÉDUC prépare les fiches selon cette démarche ; vérifiez toujours la compétence et le palier dans le guide pédagogique officiel.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 10, 'Pédagogie de l''intégration

Époque : développée à partir des années 1990–2000 (Xavier Roegiers, Bureau d''ingénierie en éducation et en formation, BIEF) ; c''est une forme de l''APC utilisée dans plusieurs pays d''Afrique francophone.

Principe : après une série d''apprentissages ponctuels, on prévoit des moments où l''élève doit les intégrer, c''est-à-dire les mobiliser ensemble pour résoudre une situation complexe et nouvelle : la situation d''intégration.

Organisation : plusieurs semaines d''apprentissages, puis une semaine (ou des séances) d''intégration ; ensuite évaluation de la compétence et remédiation.

Une bonne situation d''intégration comporte : un contexte (une histoire proche de la vie de l''élève), des supports (texte, image, tableau, document), une consigne claire, et elle demande plusieurs savoirs à la fois.

Évaluation par critères : on note selon des critères (pertinence de la production, utilisation correcte des outils de la discipline, cohérence, présentation) ; la « règle des deux tiers » consiste à donner à l''élève trois occasions de montrer chaque critère et à considérer le critère maîtrisé s''il en réussit deux.

Avantages : sens des apprentissages ; évaluation de vraies compétences ; remédiation ciblée.

Limites : préparer de bonnes situations prend du temps ; SUNU ÉDUC peut en proposer, à adapter par le maître.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 11, 'Enseignement explicite

Époque : issu de recherches menées surtout aux États-Unis et au Canada depuis les années 1970–1980 (Barak Rosenshine et d''autres) ; très recommandé aujourd''hui pour les élèves en difficulté et pour les apprentissages de base (lecture, calcul).

Principe : le maître rend visible ce qu''il faut faire et comment le faire, puis retire peu à peu son aide. Trois étapes :
1. Modelage : « Je fais » — le maître montre et dit à voix haute comment il raisonne.
2. Pratique guidée : « Nous faisons » — les élèves font avec le maître, qui vérifie et corrige tout de suite.
3. Pratique autonome : « Tu fais » — l''élève fait seul, une fois qu''il réussit en pratique guidée.

Autres règles : commencer par une courte révision ; présenter peu de choses nouvelles à la fois ; poser beaucoup de questions à tous (ardoise) ; viser un taux de réussite élevé avant de passer à la suite ; réviser chaque semaine et chaque mois.

Avantages : très efficace pour les savoirs de base ; adapté aux grandes classes ; facile à mettre en œuvre avec ardoise et tableau.

Limites : à combiner avec des moments de recherche et de projet pour développer l''autonomie et la créativité.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 12, 'Pédagogie différenciée

Époque : formalisée en France dans les années 1970 (Louis Legrand, Philippe Meirieu, Philippe Perrenoud).

Principe : les élèves d''une même classe n''ont ni le même niveau, ni le même rythme, ni les mêmes façons d''apprendre. Le maître varie donc ses moyens pour que tous atteignent l''objectif commun.

On peut différencier :
- les contenus (exercices de difficulté graduée, mêmes notions) ;
- les supports (oral, écrit, image, objets à manipuler) ;
- les groupes (groupes de besoin temporaires, tutorat entre élèves) ;
- le temps et l''aide (plus de temps ou d''aide pour certains, défis pour les plus rapides) ;
- les productions (dessin, oral ou écrit selon l''élève).

Dans une grande classe : trois niveaux d''exercices au tableau (une, deux, trois étoiles) ; élèves-tuteurs ; un groupe de besoin pris par le maître pendant que les autres travaillent seuls.

Avantages : moins d''élèves laissés derrière ; meilleure motivation.

Limites : préparation plus longue ; les groupes ne doivent pas devenir des groupes fixes de « faibles » et de « forts ».

SUNU ÉDUC : après une évaluation, la page de la classe propose une remédiation ; l''assistant peut préparer des exercices à trois niveaux.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 13, 'Démarche d''investigation (sciences)

Époque : promue en France par « La main à la pâte » (Georges Charpak, Académie des sciences, 1996) et dans de nombreux pays ; adaptée à l''ESVS à l''élémentaire et aux sciences au moyen.

Principe : l''élève fait comme un petit chercheur : il se pose une question, propose des hypothèses, les vérifie par une expérience ou une observation, puis conclut.

Étapes :
1. Situation de départ et question (Pourquoi la plante pousse-t-elle vers la fenêtre ?).
2. Hypothèses des élèves, notées sans les juger.
3. Expérience, observation ou recherche documentaire pour vérifier.
4. Résultats et comparaison avec les hypothèses.
5. Conclusion et trace écrite (cahier d''expériences).

Matériel : très simple et local (bouteilles, graines, eau, sable, sel, piles et ampoules).

Avantages : compréhension réelle ; langage scientifique ; esprit critique.

Limites : prend du temps ; le maître doit bien préparer la question et la conclusion pour que tous retiennent l''essentiel.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 14, 'Pédagogie de projet

Époque : idée lancée par John Dewey et William Kilpatrick (États-Unis, début du 20e siècle) ; reprise par l''Éducation nouvelle.

Principe : la classe réalise une production concrète (jardin scolaire, journal, exposition, pièce de théâtre, campagne d''hygiène, correspondance) ; les apprentissages des disciplines servent à la réussir.

Étapes : choisir le projet avec les élèves ; planifier (tâches, groupes, calendrier) ; réaliser en faisant les apprentissages nécessaires ; présenter la production ; faire le bilan.

Exemple : un jardin scolaire mobilise la mesure et le calcul (mathématiques), l''observation des plantes (ESVS), l''écriture d''affiches (langue), le travail en groupe (vie sociale).

Avantages : motivation forte ; lien avec la vie de l''école et du quartier ; travail en équipe.

Limites : risque d''oublier les apprentissages au profit de la seule production ; demande une bonne organisation.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 15, 'Classe inversée

Époque : popularisée aux États-Unis à partir de 2007 (Jonathan Bergmann et Aaron Sams).

Principe : la partie « exposé » se fait avant la classe, à la maison (vidéo, lecture, audio), et le temps de classe sert aux exercices, aux questions et au travail en groupe avec l''aide du maître.

Au Sénégal : elle est possible surtout au moyen et au secondaire, quand les élèves ont accès à un téléphone ou au texte de la leçon. Variante sans numérique : donner à lire la leçon du manuel ou un court texte la veille, puis commencer la séance par des questions sur ce texte.

Avantages : plus de temps en classe pour pratiquer et aider ceux qui en ont besoin.

Limites : inégalités d''accès au numérique et au calme à la maison ; ne convient pas aux petites classes de l''élémentaire.

SUNU ÉDUC : l''espace élève (révision, quiz, « explique-moi ») peut servir de préparation avant la séance.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 16, 'Enseigner au bon niveau (TaRL) et remédiation par groupes

Époque : approche développée en Inde par l''organisation Pratham depuis les années 2000, évaluée par des chercheurs (J-PAL) et expérimentée dans plusieurs pays d''Afrique.

Principe : pendant une partie de la journée ou de l''année, les élèves ne sont pas regroupés par classe mais par niveau réel en lecture et en calcul, mesuré par un test très court et oral. Chaque groupe travaille à son niveau avec des activités simples et ludiques, puis on refait le test pour changer les élèves de groupe.

Niveaux de lecture typiques : ne reconnaît pas les lettres ; lettres ; mots ; paragraphe ; histoire. En calcul : nombres à un chiffre, à deux chiffres, opérations.

Avantages : progrès rapides sur les bases ; très utile quand beaucoup d''élèves du CE ou du CM ne savent pas encore bien lire.

Limites : demande une organisation d''école (plusieurs maîtres, temps réservé) ; les tests doivent être refaits régulièrement.

Dans SUNU ÉDUC : la remédiation proposée après une évaluation et le directeur, avec sa vue d''école, peuvent organiser des groupes de niveau entre plusieurs classes.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 17, 'Lecture en langues nationales et approche bilingue

Principe : un enfant apprend à lire plus vite et comprend mieux dans la langue qu''il parle à la maison. Une fois le code de lecture acquis dans sa langue, il le transfère au français (ou à l''arabe), en s''appuyant sur ce qu''il sait déjà.

Au Sénégal : plusieurs programmes ont expérimenté l''enseignement de la lecture en langues nationales dans les premières classes de l''élémentaire, par exemple le programme « Lecture pour tous » (2016–2022, ministère de l''Éducation nationale avec l''appui de l''USAID) en wolof, pulaar et seereer, du CI au CE1. Des initiatives régionales comme ELAN-Afrique (Organisation internationale de la Francophonie) ont aussi développé l''approche bilingue.

Démarche typique d''une leçon : conscience phonologique (jeux sur les sons) ; étude d''une lettre et de son son ; lecture de syllabes et de mots ; lecture d''un petit texte décodable ; compréhension ; écriture. Le français oral est enseigné en parallèle, puis la lecture en français s''appuie sur les acquis.

Avantages : meilleure compréhension ; moins d''échecs au début ; lien école-famille.

Limites : demande des manuels et des maîtres formés dans chaque langue.

Pour approfondir : les guides « Lecture pour tous » sont publiés sous licence ouverte (CC BY) ; demandez à l''administrateur de SUNU ÉDUC de les ajouter à la bibliothèque.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 18, 'Mathématiques : concret, imagé, abstrait (méthode dite « de Singapour »)

Époque : approche des manuels de mathématiques de Singapour depuis les années 1980, inspirée de psychologues comme Jerome Bruner ; largement reprise dans le monde depuis les bons résultats de Singapour aux évaluations internationales.

Principe : toute notion passe par trois étapes :
1. Concret : manipuler de vrais objets (bâtonnets, capsules, graines, pièces de monnaie).
2. Imagé : représenter par un dessin, un schéma ; le « modèle en barres » sert à résoudre les problèmes (on dessine des barres pour les quantités connues et inconnues).
3. Abstrait : écrire les nombres et les opérations.

Autres points : peu de notions par année mais bien approfondies ; beaucoup de verbalisation (l''élève explique comment il a trouvé) ; problèmes au centre de l''apprentissage ; calcul mental quotidien.

Exemple (CE1) : « Awa a 35 mangues, Moussa en a 12 de plus. Combien ont-ils en tout ? » — on dessine une barre pour Awa, une barre plus longue pour Moussa, puis on calcule.

Avantages : compréhension profonde, résolution de problèmes.

Limites : demande du temps de manipulation, à prévoir dans l''emploi du temps.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 19, 'Grands groupes et classes multigrades

Les classes pléthoriques (plus de 60 élèves) et les classes multigrades (deux niveaux ou plus avec un seul maître) sont fréquentes, surtout en milieu rural. Des techniques simples permettent d''y enseigner efficacement.

Grands groupes :
- Ardoise : tous répondent en même temps ; le maître voit d''un coup qui a compris.
- Questions à toute la classe, puis tirage au sort de qui répond (bâtonnets nominatifs).
- Travail par deux (voisins de banc) : « Pensez seul, discutez à deux, partagez ».
- Chefs de rang ou élèves-tuteurs pour distribuer, ramasser, aider.
- Routines fixes (entrée, distribution, rangement) pour ne pas perdre de temps.

Classes multigrades :
- Alterner : pendant que le maître enseigne directement à un niveau, l''autre fait un travail autonome préparé (exercices, lecture, fiche).
- Thème commun pour les deux niveaux avec des tâches différentes (même texte, questions plus ou moins difficiles).
- Tableau divisé en deux ; emploi du temps qui décale les disciplines.
- Tutorat des grands envers les petits.

Dans SUNU ÉDUC : le type de classe « multigrade » ou « double flux » se choisit à la création de la classe ; l''assistant peut préparer une fiche à deux niveaux.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 20, 'Évaluation formative et remédiation

Trois sortes d''évaluation :
- Diagnostique : avant d''apprendre, pour savoir d''où partent les élèves.
- Formative : pendant l''apprentissage, pour corriger tout de suite ; elle n''est pas forcément notée.
- Sommative (ou certificative) : à la fin (devoir, composition, examen), pour faire le bilan et noter.

Évaluation formative au quotidien : ardoise ; questions de fin de séance (« billet de sortie ») ; observation des cahiers ; auto-évaluation (feux rouge, orange, vert).

Remédiation : après une évaluation, on analyse les erreurs pour comprendre leur cause, puis on propose une nouvelle façon d''apprendre (pas seulement refaire le même exercice).
Étapes : 1. Relever les erreurs fréquentes. 2. En chercher la cause (notion non comprise, distraction, consigne mal lue, prérequis manquant). 3. Former des groupes de besoin. 4. Réexpliquer autrement (manipulation, schéma, exemple). 5. Proposer de nouveaux exercices et vérifier.

Critères minimaux et de perfectionnement : dans la pédagogie de l''intégration, on distingue les critères indispensables pour dire qu''une compétence est maîtrisée et les critères de perfectionnement (présentation, originalité).

Dans SUNU ÉDUC : la correction par photo relève les erreurs ; la page de la classe propose une remédiation à partir des notes du devoir ou de la composition.'),
('d96b0d7c-30ee-5595-b61c-c8cab2c452e0', 21, 'طرائق التدريس — ملخص للمدارس الفرنسية العربية

هذه خلاصة لأهم طرائق التدريس، القديمة والحديثة، يستعين بها المعلم في إعداد مذكرته.

الطريقة الإلقائية: يعرض المعلم المعلومات ويستمع التلاميذ. مناسبة لتقديم معلومة جديدة بسرعة، لكن يجب أن يكون العرض قصيرا وأن يتبعه نشاط للتلاميذ.

الطريقة الحوارية (السقراطية): يطرح المعلم أسئلة متدرجة تقود التلاميذ إلى اكتشاف المعلومة بأنفسهم. مفيدة في القراءة والتربية الإسلامية والتعبير.

الطريقة الاستقرائية: الانتقال من الأمثلة الجزئية إلى القاعدة العامة. خطواتها: التمهيد، عرض الأمثلة، الموازنة والربط، استنباط القاعدة، التطبيق. شائعة في دروس النحو والصرف.

الطريقة القياسية: الانتقال من القاعدة العامة إلى الأمثلة: تقديم القاعدة ثم شرحها بالأمثلة ثم التطبيق. سريعة لكنها أقل إشراكا للتلاميذ.

طريقة التلقين والحفظ: الترديد والتكرار ثم التسميع، وهي أساس تحفيظ القرآن الكريم في الكتاتيب (الدارات). يحسن ربطها بشرح المعنى.

المقاربة بالكفايات: الهدف أن يوظف التلميذ معارفه ومهاراته لحل وضعية من الحياة اليومية. خطوات الحصة: وضعية انطلاق، بحث التلاميذ، عرض ومناقشة، استنتاج وخلاصة، تطبيق، تقويم.

التعليم الصريح: النمذجة (أنا أعمل)، الممارسة الموجهة (نعمل معا)، الممارسة المستقلة (أنت تعمل).

التعليم المتمايز: تنويع التمارين والوسائل والمجموعات حسب مستوى التلاميذ مع هدف مشترك.

التقويم والعلاج: تقويم تشخيصي قبل التعلم، وتكويني أثناءه، وإجمالي في نهايته؛ ثم تحليل الأخطاء وتنظيم حصص علاجية في مجموعات حسب الحاجة.');
