#!/bin/bash
# Montre le logo ELEVAGE+ dans l'application : en haut de l'accueil et sur la page de connexion.
# Corrige aussi les boutons Modifier / Supprimer qui touchaient le signet.
# Ajoute 2 images et quelques lignes de style. Aucun compte ni aucune donnee n'est touche.
set -euo pipefail
BASE="${BASE:-https://raw.githubusercontent.com/toutiya1984/sunu-educ-app/site-toutiya}"
SOMME="db514aad6e7d50630a60da712a95bbd6491cf661efce1b1ebc3d490e8c870437"
PORT="${PORT:-8100}"; SITE="${SITE:-https://elevage-plus.com}"; COPIES="${COPIES:-/root}"
DEBUT='/* >>> logo ELEVAGE+ */'; FIN='/* <<< logo ELEVAGE+ */'
stop() { echo; echo "ARRET : $1"; echo "ELEVAGE+ n'a pas change. Envoyez une photo de cet ecran."; exit 1; }

echo "1/4 Recherche de l'application ELEVAGE+..."
D=""
for P in $(pgrep -f 'apps/gateway/gateway.mjs' || true); do
  C=$(readlink "/proc/$P/cwd" || true); if [ -f "$C/apps/web/app/style.css" ]; then D="$C/apps/web/app"; break; fi
done
if [ -z "$D" ] && [ -f /root/elevage-plus-v2/apps/web/app/style.css ]; then D=/root/elevage-plus-v2/apps/web/app; fi
[ -n "$D" ] || stop "le dossier de l'application est introuvable."
for M in '.logo {' '.ronds {' '.post-gestes {'; do grep -qF "$M" "$D/style.css" || stop "le style de l'application est different de celui attendu."; done
echo "  trouvee : $D"

echo "2/4 Telechargement..."
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL "$BASE/elevage-entete.tar.gz" -o "$T/p.tar.gz" || stop "telechargement impossible."
echo "$SOMME  $T/p.tar.gz" | sha256sum -c --quiet - || stop "le fichier recu est incomplet."
mkdir "$T/n"; tar -xzf "$T/p.tar.gz" -C "$T/n" --no-same-owner
for N in logo-entete.png logo-complet.png ajout.css; do [ -s "$T/n/$N" ] || stop "$N manque dans le paquet."; done

echo "3/4 Copie de l'ancienne version, puis installation..."
SAUV="$COPIES/elevage-style-$(date +%Y%m%d-%H%M%S)"; mkdir -p "$SAUV"; cp -p "$D/style.css" "$SAUV/"
for N in logo-entete.png logo-complet.png; do if [ -f "$D/$N" ]; then cp -p "$D/$N" "$SAUV/"; fi; done
# Tant que tout n'est pas verifie, la moindre erreur remet l'ancienne version
fin() { R=$?; trap - EXIT; set +e; if [ "$OK" = 0 ]; then cat "$SAUV/style.css" > "$D/style.css"; for N in logo-entete.png logo-complet.png; do if [ -f "$SAUV/$N" ]; then cat "$SAUV/$N" > "$D/$N"; else rm -f "$D/$N"; fi; done; echo; echo "ARRET : ${CAUSE:-une etape a echoue.}"; echo "L'ancienne version est remise, rien n'est casse. Envoyez une photo de cet ecran."; R=1; fi; rm -rf "$T"; exit $R; }
OK=0; CAUSE=""; trap fin EXIT
remettre() { CAUSE="$1"; exit 1; }
for N in logo-entete.png logo-complet.png; do cat "$T/n/$N" > "$D/$N"; chmod a+r "$D/$N"; done
awk -v a="$DEBUT" -v b="$FIN" '$0==a{s=1} !s{print} $0==b{s=0}' "$SAUV/style.css" > "$T/style.css"
cat "$T/n/ajout.css" >> "$T/style.css"; cat "$T/style.css" > "$D/style.css"

echo "4/4 Verification..."
pareil() { A=$(sha256sum < "$1"); B=$(curl -s -m 10 "http://127.0.0.1:$PORT/app/$2" | sha256sum || true); [ "$A" = "$B" ] || remettre "l'application ne montre pas $2."; }
pareil "$T/n/logo-entete.png" "logo-entete.png?v=logo1"; pareil "$T/n/logo-complet.png" "logo-complet.png?v=logo1"; pareil "$T/style.css" "style.css"
code() { curl -s -o /dev/null -m 15 -w '%{http_code}' "$1" || true; }
[ "$(code "http://127.0.0.1:$PORT/")" = 200 ] || remettre "l'application ne repond plus."
OK=1
echo; echo "  elevage-plus.com : $(code "$SITE/")"; echo "  logo             : $(code "$SITE/app/logo-entete.png?v=logo1")"
echo "  ancienne version gardee dans : $SAUV"
echo; echo "TERMINE. Le logo est visible dans l'application ELEVAGE+."
