# Site www.toutiya.com

Cette branche contient le site de Toutiya Business Services. Elle est indépendante de l'application SUNU ÉDUC (branche `main`).

- `toutiya-site.tar.gz` : les pages du site, prêtes à installer
- `installer.sh` : installation ou mise à jour sur le serveur

Sur le serveur, en root :

    curl -fsSL https://raw.githubusercontent.com/toutiya1984/sunu-educ-app/site-toutiya/installer.sh | bash

Les photos du site ont chacune leur auteur et leur licence (CC0, CC BY 4.0 ou CC BY-SA 4.0) : voir https://www.toutiya.com/fr/credits-photos/

- `elevage-logo.sh` et `elevage-logo.tar.gz` : pose le logo ELEVAGE+ comme icône de l’application elevage-plus.com
- `elevage-entete.sh` et `elevage-entete.tar.gz` : montre le logo dans l’application ELEVAGE+ (accueil et connexion)
- `elevage-accueil.sh` et `elevage-accueil.tar.gz` : accueil des visiteurs sans compte dans ELEVAGE+
- `elevage-etat.sh` : état technique d’ELEVAGE+, lecture seule
- `elevage-solide.sh` et `elevage-solide.tar.gz` : redémarrage automatique et sauvegarde de nuit d’ELEVAGE+
- `elevage-code.sh` : copie chiffrée du code d’ELEVAGE+ (sans données ni mots de passe)
- `elevage-public.sh` et `elevage-public.bin` (verrouillé) : « regarder sans compte » sur ELEVAGE+
- `elevage-connexion.sh` et `elevage-connexion.bin` (verrouillé) : « rester connecté » sur ELEVAGE+

## Application CAP Leadership (cap.toutiya.com)

- `cap-app.tar.gz` : les fichiers de l’application installable
- `cap.sh` : installation ou mise à jour sur le serveur
