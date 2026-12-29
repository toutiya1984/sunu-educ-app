#!/bin/bash
# ELEVAGE+ : « partager partout » (WhatsApp, Facebook, Telegram, X, SMS, e-mail, autres applications)
# Copie l'ancienne version, pose la nouvelle, verifie ; en cas de probleme, tout revient comme avant.
# Ne touche ni aux comptes, ni aux publications, ni aux messages. Personne n'est deconnecte.
set -euo pipefail
BASE="${BASE:-https://raw.githubusercontent.com/toutiya1984/sunu-educ-app/site-toutiya}"
SOMME="dd3c58d501794c60c9a6b9eed659c995afe269a7a16a7898983f6f86349b267d"
COPIES="${COPIES:-/root}"; PAUSE="${PAUSE:-/run/elevage-pause}"; G=http://127.0.0.1:8100
OK=0; POSE=0; A=""; T=$(mktemp -d); C="$COPIES/elevage-partage-$(date +%Y%m%d-%H%M%S)"
code() { curl -s -m 10 -o "$T/r" -w '%{http_code}' "$@" || true; }
relancer() {
  local s p i
  for s in apps/api/social-server-test.mjs apps/gateway/gateway.mjs; do
    for p in $(pgrep -f "node $s" || true); do
      [ "$(readlink "/proc/$p/cwd" || true)" = "$A" ] || continue
      kill "$p" 2>/dev/null || true
      for i in $(seq 40); do [ -d "/proc/$p" ] || break; sleep 0.2; done
      if [ -d "/proc/$p" ]; then kill -9 "$p" 2>/dev/null || true; sleep 0.5; fi
    done
  done
  (cd "$A" && setsid bash scripts/demarrer.sh </dev/null >"$T/demarrage" 2>&1) || true
  for i in $(seq 30); do
    if [ "$(code $G/health)" = 200 ] && [ "$(code http://127.0.0.1:8092/health)" = 200 ] && [ "$(code http://127.0.0.1:8082/health)" = 200 ]; then return 0; fi
    sleep 0.5
  done
  return 1
}
fin() {
  trap - EXIT; set +e
  if [ "$OK" = 0 ] && [ "$POSE" = 1 ]; then
    echo "Retour a l'ancienne version..."
    while read -r _ f; do if [ -f "$C/$f" ]; then cat "$C/$f" > "$A/$f"; else rm -f "$A/$f"; fi; done < "$T/p/apres.txt"
    if relancer; then echo "ELEVAGE+ marche comme avant."; else echo "ATTENTION : ELEVAGE+ n'a pas redemarre."; fi
  fi
  rm -f "$PAUSE"
  rm -rf "$T"
  [ "$OK" = 1 ] || exit 1
}
trap fin EXIT
stop() { echo; echo "ARRET : $1"; echo "Envoyez une photo de cet ecran."; exit 1; }
[ "$(id -u)" = 0 ] || stop "il faut etre connecte en root."
[ -n "${CLE:-}" ] || stop "la commande est incomplete : recopiez-la en entier."
export CLE
echo "1/5 Recherche de l'application..."
for P in $(pgrep -f 'apps/gateway/gateway.mjs' || true); do D=$(readlink "/proc/$P/cwd" || true); if [ -f "$D/scripts/demarrer.sh" ]; then A="$D"; break; fi; done
[ -n "$A" ] || stop "l'application est introuvable."
echo "  trouvee : $A"
echo "2/5 Telechargement..."
curl -fsSL "$BASE/elevage-partage.bin" -o "$T/p.bin" || stop "telechargement impossible."
echo "$SOMME  $T/p.bin" | sha256sum -c --quiet - 2>/dev/null || stop "le fichier recu est incomplet."
openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass env:CLE -in "$T/p.bin" -out "$T/p.tgz" 2>/dev/null || stop "la commande est incomplete : recopiez-la en entier."
unset CLE
mkdir "$T/p"; tar -xzf "$T/p.tgz" -C "$T/p" --no-same-owner
if (cd "$A" && sha256sum -c --quiet "$T/p/apres.txt" >/dev/null 2>&1); then
  echo "  deja posee : simple verification."
else
  if ! (cd "$A" && sha256sum -c --quiet "$T/p/avant.txt" >"$T/diff" 2>&1); then
    echo "  fichiers differents de la copie :"; sed 's/^/    /' "$T/diff" | head -8
    stop "l'application a change depuis la copie du code. Rien n'a ete modifie."
  fi
  echo "3/5 Copie de l'ancienne version..."
  while read -r _ f; do mkdir -p "$C/$(dirname "$f")"; cp -p "$A/$f" "$C/$f"; done < "$T/p/avant.txt"
  echo "4/5 Pose et redemarrage (quelques secondes)..."
  touch "$PAUSE"; POSE=1
  while read -r _ f; do mkdir -p "$A/$(dirname "$f")"; cat "$T/p/neuf/$f" > "$A/$f"; done < "$T/p/apres.txt"
  (cd "$A" && sha256sum -c --quiet "$T/p/apres.txt") || stop "la pose est incomplete."
  relancer || { tail -5 "$A/logs/passerelle.log" 2>/dev/null || true; tail -5 "$A/logs/social.log" 2>/dev/null || true; stop "l'application n'a pas redemarre."; }
fi
echo "5/5 Verification..."
for u in /v2/feed /v2/profile /v1/market /v1/farms; do
  [ "$(code "$G$u")" = 401 ] || stop "« $u » devrait demander un compte."
done
[ "$(code "$G/v2/public/fil")" = 200 ] || stop "la vue sans compte ne repond pas."
[ "$(code -H 'Content-Type: application/json' -d '{"identifier":"essai@exemple.invalid","password":"mauvais-mot-de-passe"}' "$G/v1/auth/login")" = 400 ] || stop "la connexion ne repond pas comme prevu."
if [ "$(code "$G/")" != 200 ] || ! grep -q 'a-rester' "$T/r"; then stop "la page de connexion n'est pas la bonne."; fi
X=00000000-0000-4000-8000-000000000000
[ "$(code "$G/v2/public/publication?id=$X")" = 404 ] || stop "la fiche publique d'une publication ne repond pas."
if [ "$(code "$G/p/$X")" != 200 ] || ! grep -q 'og:title' "$T/r" || ! grep -q 'reservee\|réservée' "$T/r"; then stop "la page des liens partages ne repond pas."; fi
if [ "$(code "$G/app/js/partage.mjs")" != 200 ] || ! grep -q 'wa.me' "$T/r"; then stop "le menu de partage manque."; fi
if [ "$(code "$G/app/js/fil.mjs")" != 200 ] || ! grep -q 'ouvrirPartage' "$T/r"; then stop "le fil n'utilise pas le nouveau menu."; fi
echo "  partage en marche, comptes proteges"
N=0; for P in 8092 8082 8089 8085 8088 8081 8100; do if curl -s -m 5 -o /dev/null "http://127.0.0.1:$P/"; then N=$((N+1)); fi; done
OK=1
echo; echo "  services actifs : $N sur 7"
[ "$POSE" = 0 ] || echo "  ancienne version gardee : $C"
echo; echo "TERMINE. Le partage vers WhatsApp, Facebook et les autres reseaux est en ligne."
