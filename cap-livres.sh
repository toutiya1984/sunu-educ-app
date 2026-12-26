#!/bin/bash
# Installe ou met à jour l'application CAP Leadership.
# Adresse gratuite tout de suite ; cap.toutiya.com s'ajoute seule quand elle existe.
# Les autres sites du serveur ne sont pas modifiés.
set -euo pipefail
BASE="${BASE:-https://raw.githubusercontent.com/toutiya1984/sunu-educ-app/site-toutiya}"
SOMME="8cc195a46098b73f1fdc531bb4bc41c33b02b60204abb4915d484ea570cd374a"
CF=/etc/caddy/Caddyfile
IP=165.232.34.178
HOTE=cap.165-232-34-178.sslip.io
NOMS="$HOTE"
if getent ahostsv4 cap.toutiya.com 2>/dev/null | grep -q "^$IP "; then NOMS="$HOTE, cap.toutiya.com"; fi
DEST=/var/www/cap-leadership
DEBUT="# >>> application CAP (ajoute par cap-installer)"
FIN="# <<< application CAP"
stop() { echo; echo "ARRET : $1"; echo "Rien n'est casse. Envoyez une photo de cet ecran."; exit 1; }
[ "$(id -u)" = 0 ] || stop "il faut etre connecte en root."
command -v caddy >/dev/null || stop "Caddy est introuvable."
[ -f "$CF" ] || stop "le fichier $CF est introuvable."
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
echo "1/4 Telechargement..."
curl -fsSL "$BASE/cap-livres.tar.gz" -o "$T/a.tar.gz" || stop "telechargement impossible."
echo "$SOMME  $T/a.tar.gz" | sha256sum -c --quiet - || stop "le fichier recu est incomplet."
echo "2/4 Reglages..."
awk -v a="$DEBUT" -v b="$FIN" '$0==a{s=1} !s{print} $0==b{s=0}' "$CF" > "$T/base"
if grep -Eq 'cap\.(toutiya\.com|165-232-34-178\.sslip\.io)' "$T/base"; then stop "cette adresse est deja presente dans $CF."; fi
{ cat "$T/base"; printf '\n%s\n' "$DEBUT"; printf '%s {\n' "$NOMS"; cat <<'CADDY'
	root * /var/www/cap-leadership
	encode gzip
	header {
		X-Content-Type-Options nosniff
		Referrer-Policy strict-origin-when-cross-origin
		Permissions-Policy "camera=(), geolocation=(), microphone=(self)"
	}
	@page path / /index.html /sw.js *.webmanifest
	header @page Cache-Control no-cache
	@fiche path *.webmanifest
	header @fiche Content-Type application/manifest+json
	file_server
}
CADDY
printf '%s\n' "$FIN"; } > "$T/complet"
caddy validate --config "$T/complet" --adapter caddyfile > "$T/log" 2>&1 || { tail -3 "$T/log"; stop "Caddy refuse les reglages."; }
echo "3/4 Installation..."
mkdir -p /var/www "$T/app"; tar -xzf "$T/a.tar.gz" -C "$T/app" --no-same-owner
[ -f "$T/app/index.html" ] || stop "les fichiers sont absents."
rm -rf "$DEST.nouveau"; cp -r "$T/app" "$DEST.nouveau"; chmod -R u=rwX,go=rX "$DEST.nouveau"
rm -rf "$DEST.ancien"; if [ -d "$DEST" ]; then mv "$DEST" "$DEST.ancien"; fi
mv "$DEST.nouveau" "$DEST"
SAUV="/root/Caddyfile.$(date +%Y%m%d-%H%M%S)"; cp "$CF" "$SAUV"; cat "$T/complet" > "$CF"
if ! systemctl reload caddy; then cat "$SAUV" > "$CF"; systemctl reload caddy || true; stop "Caddy n'a pas redemarre, anciens reglages remis."; fi
echo "4/4 Verification (jusqu'a 2 minutes)..."
code() { curl -s -o /dev/null -m 10 -w '%{http_code}' "$1" || true; }
C=000; for _ in $(seq 1 24); do C=$(code "https://$HOTE/"); [ "$C" = 200 ] && break; sleep 5; done
echo; echo "  application CAP  : $C"; echo "  www.toutiya.com  : $(code https://www.toutiya.com/fr/)"; echo "  elevage-plus.com : $(code https://elevage-plus.com/)"
if [ "$C" = 200 ]; then echo; echo "TERMINE. Application en ligne : https://$HOTE"
else echo; echo "Les fichiers sont installes, mais l'adresse ne repond pas encore. Envoyez une photo de cet ecran."; fi
