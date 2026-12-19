#!/bin/bash
# Pose le logo officiel d'ELEVAGE+ comme icone de l'application (telephone).
# Remplace seulement 4 images et une ligne de reglage. Aucun compte ni aucune donnee n'est touche.
set -euo pipefail
BASE="${BASE:-https://raw.githubusercontent.com/toutiya1984/sunu-educ-app/site-toutiya}"
SOMME="1251bc93323cc2b3bfaf6acceffe79f954ac39195f85b4b95d880e94a639d07d"
PORT="${PORT:-8100}"; SITE="${SITE:-https://elevage-plus.com}"; COPIES="${COPIES:-/root}"
NOMS="icone-192.png icone-512.png icone-masque-512.png icone-apple-180.png"
stop() { echo; echo "ARRET : $1"; echo "ELEVAGE+ n'a pas change. Envoyez une photo de cet ecran."; exit 1; }

echo "1/4 Recherche de l'application ELEVAGE+..."
D=""
for P in $(pgrep -f 'apps/gateway/gateway.mjs' || true); do
  C=$(readlink "/proc/$P/cwd" || true); if [ -f "$C/apps/web/app/manifest.json" ]; then D="$C/apps/web/app"; break; fi
done
if [ -z "$D" ] && [ -f /root/elevage-plus-v2/apps/web/app/manifest.json ]; then D=/root/elevage-plus-v2/apps/web/app; fi
[ -n "$D" ] || stop "le dossier de l'application est introuvable."
grep -q '"name": *"ELEVAGE+"' "$D/manifest.json" || stop "ce n'est pas l'application ELEVAGE+."
for N in $NOMS; do [ -f "$D/$N" ] || stop "l'image $N est introuvable."; done
echo "  trouvee : $D"

echo "2/4 Telechargement du logo..."
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL "$BASE/elevage-logo.tar.gz" -o "$T/logo.tar.gz" || stop "telechargement impossible."
echo "$SOMME  $T/logo.tar.gz" | sha256sum -c --quiet - || stop "le fichier recu est incomplet."
mkdir "$T/n"; tar -xzf "$T/logo.tar.gz" -C "$T/n" --no-same-owner
for N in $NOMS; do [ -s "$T/n/$N" ] || stop "l'image $N manque dans le paquet."; done

echo "3/4 Copie de l'ancienne version, puis installation..."
SAUV="$COPIES/elevage-icones-$(date +%Y%m%d-%H%M%S)"; mkdir -p "$SAUV"
for N in $NOMS manifest.json; do cp -p "$D/$N" "$SAUV/"; done
# Tant que tout n'est pas verifie, la moindre erreur remet l'ancienne version
fin() { R=$?; trap - EXIT; set +e; if [ "$OK" = 0 ]; then for N in $NOMS manifest.json; do cat "$SAUV/$N" > "$D/$N"; done; echo; echo "ARRET : ${CAUSE:-une etape a echoue.}"; echo "L'ancienne icone est remise, rien n'est casse. Envoyez une photo de cet ecran."; R=1; fi; rm -rf "$T"; exit $R; }
OK=0; CAUSE=""; trap fin EXIT
remettre() { CAUSE="$1"; exit 1; }
for N in $NOMS; do cat "$T/n/$N" > "$D/$N" || remettre "ecriture impossible."; done
sed -E 's#(/app/icone-[a-z0-9-]+\.png)(\?v=[a-z0-9]+)?#\1?v=logo1#g' "$SAUV/manifest.json" > "$T/manifest.json"
cat "$T/manifest.json" > "$D/manifest.json"
[ "$(grep -c 'v=logo1"' "$D/manifest.json" || true)" -ge 3 ] || remettre "reglage non modifie."

echo "4/4 Verification..."
for N in $NOMS; do
  A=$(sha256sum < "$T/n/$N"); B=$(curl -s -m 10 "http://127.0.0.1:$PORT/app/$N?v=logo1" | sha256sum || true)
  [ "$A" = "$B" ] || remettre "l'application ne montre pas la nouvelle image $N."
done
code() { curl -s -o /dev/null -m 15 -w '%{http_code}' "$1" || true; }
[ "$(code "http://127.0.0.1:$PORT/")" = 200 ] || remettre "l'application ne repond plus."
OK=1
echo; echo "  elevage-plus.com : $(code "$SITE/")"; echo "  icone            : $(code "$SITE/app/icone-512.png?v=logo1")"
echo "  ancienne version gardee dans : $SAUV"
echo; echo "TERMINE. Le logo ELEVAGE+ est l'icone de l'application."
