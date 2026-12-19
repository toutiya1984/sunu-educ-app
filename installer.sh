#!/bin/bash
# Installe ou met à jour www.toutiya.com sur le serveur.
# Les autres sites du serveur (ELEVAGE+, Wi-Fi GO) ne sont pas modifiés.
set -euo pipefail
BASE="${BASE:-https://raw.githubusercontent.com/toutiya1984/sunu-educ-app/site-toutiya}"
SOMME="e8a43cdf8835625c9a0128de67f1b7e63f2e816a496cd42778a11215e83d9828"
CF=/etc/caddy/Caddyfile
DEST=/var/www/toutiya
DEBUT="# >>> toutiya.com (ajoute par installer.sh)"
FIN="# <<< toutiya.com"
stop() { echo; echo "ARRET : $1"; echo "Rien n'est casse. Envoyez une photo de cet ecran."; exit 1; }

[ "$(id -u)" = 0 ] || stop "il faut etre connecte en root."
command -v caddy >/dev/null || stop "Caddy est introuvable."
[ -f "$CF" ] || stop "le fichier $CF est introuvable."
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT

echo "1/4 Telechargement du site..."
curl -fsSL "$BASE/toutiya-site.tar.gz" -o "$T/site.tar.gz" || stop "telechargement impossible."
echo "$SOMME  $T/site.tar.gz" | sha256sum -c --quiet - || stop "le fichier recu est incomplet."

echo "2/4 Preparation des reglages..."
awk -v a="$DEBUT" -v b="$FIN" '$0==a{s=1} !s{print} $0==b{s=0}' "$CF" > "$T/base"
if grep -Eq '(^|[[:space:],/])(www\.)?toutiya\.com' "$T/base"; then stop "toutiya.com est deja present dans $CF."; fi
bloc() { printf '\n%s\n' "$DEBUT"; cat; printf '%s\n' "$FIN"; }
{ cat "$T/base"; bloc <<'CADDY'
toutiya.com {
	redir https://www.toutiya.com{uri} permanent
}
www.toutiya.com {
	root * /var/www/toutiya
	encode zstd gzip
	header {
		Strict-Transport-Security "max-age=31536000"
		X-Content-Type-Options nosniff
		Referrer-Policy strict-origin-when-cross-origin
		Permissions-Policy "camera=(), microphone=(), geolocation=()"
		Content-Security-Policy "default-src 'self'; img-src 'self' data:; style-src 'self' 'unsafe-inline'; script-src 'self'; object-src 'none'; base-uri 'self'; form-action 'self'; frame-ancestors 'self'"
	}
	@durable path /assets/fonts/* /assets/site.*
	header @durable Cache-Control "public, max-age=31536000, immutable"
	@images path /assets/img/* /assets/photos/* /assets/modeles/* *.png *.jpg *.svg *.ico
	header @images Cache-Control "public, max-age=604800"
	@appli path /sw.js *.webmanifest
	header @appli Cache-Control no-cache
	@fiche path *.webmanifest
	header @fiche Content-Type application/manifest+json
	@ar header Accept-Language ar*
	@fr header Accept-Language fr*
	@none header !Accept-Language
	route / {
		header Vary Accept-Language
		redir @ar /ar/ 302
		redir @fr /fr/ 302
		redir @none /fr/ 302
		redir * /en/ 302
	}
	@court path /app /app/ /applications /applications/
	route @court {
		header Vary Accept-Language
		redir @ar /ar/app/ 302
		redir @fr /fr/application/ 302
		redir @none /fr/application/ 302
		redir * /en/app/ 302
	}
	file_server
	handle_errors {
		rewrite * /404.html
		file_server
	}
}
CADDY
} > "$T/complet"
{ cat "$T/base"; bloc <<'CADDY'
toutiya.com {
	redir https://www.toutiya.com{uri} permanent
}
www.toutiya.com {
	root * /var/www/toutiya
	encode gzip
	file_server
}
CADDY
} > "$T/simple"
CHOIX="$T/complet"
if ! caddy validate --config "$T/complet" --adapter caddyfile > "$T/log" 2>&1; then
  echo "Note : reglages complets refuses, j'utilise les reglages simples."; grep -i error "$T/log" | tail -2 || true
  CHOIX="$T/simple"
  caddy validate --config "$T/simple" --adapter caddyfile > "$T/log" 2>&1 || { tail -3 "$T/log"; stop "Caddy refuse les reglages."; }
fi

echo "3/4 Installation des pages..."
mkdir -p /var/www "$T/site"
tar -xzf "$T/site.tar.gz" -C "$T/site" --no-same-owner
[ -f "$T/site/fr/index.html" ] || stop "les pages sont absentes."
rm -rf "$DEST.nouveau"; cp -r "$T/site" "$DEST.nouveau"; chmod -R u=rwX,go=rX "$DEST.nouveau"
rm -rf "$DEST.ancien"; if [ -d "$DEST" ]; then mv "$DEST" "$DEST.ancien"; fi
mv "$DEST.nouveau" "$DEST"
SAUV="/root/Caddyfile.$(date +%Y%m%d-%H%M%S)"; cp "$CF" "$SAUV"; cat "$CHOIX" > "$CF"
if ! systemctl reload caddy; then cat "$SAUV" > "$CF"; systemctl reload caddy || true; stop "Caddy n'a pas redemarre, anciens reglages remis."; fi

echo "4/4 Verification (jusqu'a 2 minutes, pour le cadenas HTTPS)..."
code() { curl -s -o /dev/null -m 10 -w '%{http_code}' "$1" || true; }
C=000; for _ in $(seq 1 24); do C=$(code https://www.toutiya.com/fr/); [ "$C" = 200 ] && break; sleep 5; done
echo; echo "  www.toutiya.com  : $C"; echo "  elevage-plus.com : $(code https://elevage-plus.com/)"
if [ "$C" = 200 ]; then echo; echo "TERMINE. Votre site est en ligne : https://www.toutiya.com"
else echo; echo "Les fichiers sont installes, mais le site ne repond pas encore. Envoyez une photo de cet ecran."; fi
