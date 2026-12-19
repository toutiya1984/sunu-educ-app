#!/bin/bash
# ELEVAGE+ : un vrai accueil pour les visiteurs sans compte, a la place des publications de demonstration.
# Modifie 2 fichiers d'affichage (js/fil.mjs et style.css). Aucun compte ni aucune donnee n'est touche.
set -euo pipefail
BASE="${BASE:-https://raw.githubusercontent.com/toutiya1984/sunu-educ-app/site-toutiya}"
SOMME="8dc350fa395f8c4132ee03ad8250fac4e29e0b4cd1baf6742b3690eb785ab781"
PORT="${PORT:-8100}"; SITE="${SITE:-https://elevage-plus.com}"; COPIES="${COPIES:-/root}"
stop() { echo; echo "ARRET : $1"; echo "ELEVAGE+ n'a pas change. Envoyez une photo de cet ecran."; exit 1; }

echo "1/4 Recherche de l'application ELEVAGE+..."
D=""; NODE=$(command -v node || true)
for P in $(pgrep -f 'apps/gateway/gateway.mjs' || true); do
  C=$(readlink "/proc/$P/cwd" || true); if [ -f "$C/apps/web/app/js/fil.mjs" ]; then D="$C/apps/web/app"; [ -n "$NODE" ] || NODE=$(readlink "/proc/$P/exe" || true); break; fi
done
if [ -z "$D" ] && [ -f /root/elevage-plus-v2/apps/web/app/js/fil.mjs ]; then D=/root/elevage-plus-v2/apps/web/app; fi
[ -n "$D" ] || stop "le dossier de l'application est introuvable."
[ -n "$NODE" ] || stop "Node est introuvable."
echo "  trouvee : $D"

echo "2/4 Telechargement et preparation..."
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL "$BASE/elevage-accueil.tar.gz" -o "$T/p.tar.gz" || stop "telechargement impossible."
echo "$SOMME  $T/p.tar.gz" | sha256sum -c --quiet - || stop "le fichier recu est incomplet."
mkdir "$T/n" "$T/s"; tar -xzf "$T/p.tar.gz" -C "$T/n" --no-same-owner
"$NODE" "$T/n/poser.mjs" "$D" "$T/n" "$T/s" 2>"$T/log" || { grep -m1 Error "$T/log" || true; stop "le programme de l'application est different de celui attendu."; }
"$NODE" --check "$T/s/fil.mjs" || stop "le nouveau programme contient une erreur."

echo "3/4 Copie de l'ancienne version, puis installation..."
SAUV="$COPIES/elevage-accueil-$(date +%Y%m%d-%H%M%S)"; mkdir -p "$SAUV"; cp -p "$D/js/fil.mjs" "$D/style.css" "$SAUV/"
# Tant que tout n'est pas verifie, la moindre erreur remet l'ancienne version
fin() { R=$?; trap - EXIT; set +e; if [ "$OK" = 0 ]; then cat "$SAUV/fil.mjs" > "$D/js/fil.mjs"; cat "$SAUV/style.css" > "$D/style.css"; echo; echo "ARRET : ${CAUSE:-une etape a echoue.}"; echo "L'ancienne version est remise, rien n'est casse. Envoyez une photo de cet ecran."; R=1; fi; rm -rf "$T"; exit $R; }
OK=0; CAUSE=""; trap fin EXIT
remettre() { CAUSE="$1"; exit 1; }
cat "$T/s/fil.mjs" > "$D/js/fil.mjs"; cat "$T/s/style.css" > "$D/style.css"

echo "4/4 Verification..."
pareil() { A=$(sha256sum < "$1"); B=$(curl -s -m 10 "http://127.0.0.1:$PORT/app/$2" | sha256sum || true); [ "$A" = "$B" ] || remettre "l'application ne montre pas $2."; }
pareil "$T/s/fil.mjs" js/fil.mjs; pareil "$T/s/style.css" style.css
code() { curl -s -o /dev/null -m 15 -w '%{http_code}' "$1" || true; }
[ "$(code "http://127.0.0.1:$PORT/")" = 200 ] || remettre "l'application ne repond plus."
OK=1
echo; echo "  elevage-plus.com : $(code "$SITE/")"
echo "  ancienne version gardee dans : $SAUV"
echo; echo "TERMINE. Les visiteurs voient maintenant un vrai accueil."
