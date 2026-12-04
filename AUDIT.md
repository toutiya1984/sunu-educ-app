# SUNU ÉDUC — Audit du sprint 1 (jours 1–15)

Date : 4 décembre 2026 · Branche : `amelioration/sprint-1`
Référence : cahier des charges complémentaire SUNU ÉDUC 2.0 (CDC-01 à CDC-24).

## 1. Ce qui a été audité

| Élément | Où | État |
|---|---|---|
| Application web installable (PWA) | `index.html`, `sw.js`, `manifest.webmanifest` | Lu en entier |
| Fonctions serveur Supabase `ia` et `paiement` | absentes du dépôt | **Non audité** |
| Structure de la base et règles d'accès (RLS) | absentes du dépôt | **Non audité** |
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

## 3. Risques restant à traiter (par priorité)

| # | Risque | Exigence | Action |
|---|---|---|---|
| 1 | Les règles d'accès (RLS) des 7 tables ne sont pas vérifiables : si une seule est mal réglée, un enseignant peut lire les élèves d'un autre. | SEC-02, SEC-07 | Exporter le schéma et les politiques RLS dans `supabase/` ; tester les refus d'accès. |
| 2 | Chacun choisit son rôle (Directeur, Inspecteur…) dans « Mon profil ». | CDC-13 | Le rôle doit être attribué côté serveur ; le client ne doit pas pouvoir le modifier. |
| 3 | Les fonctions `ia` et `paiement` ne sont pas dans le dépôt : pas de contrôle des quotas, des clés ni de la rétention des photos. | SEC-10, SEC-13 | Ajouter `supabase/functions/` au dépôt. |
| 4 | Pas de suppression de compte en libre-service. | SEC-09 | Ajouter « Supprimer mon compte » avec confirmation. |
| 5 | Mot de passe oublié : « contactez l'administrateur ». | Ergonomie | Proposer directement la connexion par code SMS. |
| 6 | Tarif décidé : Enseignant Pro à 2 000 F/mois et 20 000 F/an (affichage corrigé). Le montant réellement payé est fixé dans la fonction `paiement`, absente du dépôt. | CDC-22 | Mettre la fonction `paiement` au même tarif avant de quitter la phase pilote. |
| 7 | Tout le code tient dans un seul fichier. | CDC-23 | Découper en modules avant d'ajouter SUNU SEARCH et SUNU JOURNAL. |

## 4. Limites de ce sprint

- Les tests utilisent un faux Supabase : il faut refaire le parcours hors connexion sur un vrai téléphone Android (mode avion), avec un compte de test.
- Une modification faite sans réseau et refusée ensuite par le serveur est signalée à l'enseignant mais n'est pas conservée.
- Créer une classe ou un devoir demande toujours du réseau (identifiant attribué par le serveur).
