#!/bin/bash
# ELEVAGE+ plus solide : 1) l'application redemarre toute seule avec le serveur ; 2) sauvegarde des donnees chaque nuit.
# Ne modifie pas l'application et ne l'arrete pas.
set -euo pipefail
BASE="${BASE:-https://raw.githubusercontent.com/toutiya1984/sunu-educ-app/site-toutiya}"
SOMME="a4ce2c3938134248f8ad18b04218f0a03a710f75cfd7bd2bf375f0345b2a7304"
LIB="${LIB:-/usr/local/lib/elevage}"; U="${U:-/etc/systemd/system}"; DON="${DON:-/root/.yar-plus-test}"; OU="${OU:-/root/sauvegardes-elevage}"
stop() { echo; echo "ARRET : $1"; echo "ELEVAGE+ continue de marcher comme avant. Envoyez une photo de cet ecran."; exit 1; }
[ "$(id -u)" = 0 ] || stop "il faut etre connecte en root."
echo "1/4 Recherche de l'application..."
A=""; NODE=$(command -v node || true)
for P in $(pgrep -f 'apps/gateway/gateway.mjs' || true); do C=$(readlink "/proc/$P/cwd" || true); if [ -f "$C/scripts/demarrer.sh" ]; then A="$C"; [ -n "$NODE" ] || NODE=$(readlink "/proc/$P/exe"); break; fi; done
[ -n "$A" ] || stop "l'application ou son script de demarrage est introuvable."
[ -n "$NODE" ] || stop "Node est introuvable."; NODE=$(readlink -f "$NODE")
[ -d "$DON" ] || stop "le dossier des donnees est introuvable."
echo "  trouvee : $A"
echo "2/4 Installation..."
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL "$BASE/elevage-solide.tar.gz" -o "$T/p.tar.gz" || stop "telechargement impossible."
echo "$SOMME  $T/p.tar.gz" | sha256sum -c --quiet - || stop "le fichier recu est incomplet."
mkdir -p "$LIB"; tar -xzf "$T/p.tar.gz" -C "$LIB" --no-same-owner; chmod 755 "$LIB"; chmod 644 "$LIB"/*
CHEMIN="$(dirname "$NODE"):/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
cat > "$U/elevage-veille.service" <<UNIT
[Unit]
Description=ELEVAGE+ : relance les services arretes
After=network.target
[Service]
Type=oneshot
KillMode=process
Environment=HOME=/root
Environment=PATH=$CHEMIN
Environment=APP=$A
ExecStart=/bin/bash $LIB/veiller.sh
TimeoutStartSec=120
UNIT
cat > "$U/elevage-veille.timer" <<UNIT
[Unit]
Description=ELEVAGE+ : au demarrage du serveur, puis toutes les 5 minutes
[Timer]
OnBootSec=20s
OnUnitInactiveSec=5min
[Install]
WantedBy=timers.target
UNIT
cat > "$U/elevage-sauvegarde.service" <<UNIT
[Unit]
Description=ELEVAGE+ : sauvegarde des donnees
[Service]
Type=oneshot
Nice=10
Environment=PATH=$CHEMIN
Environment=DON=$DON
Environment=OU=$OU
Environment=NODE=$NODE
ExecStart=/bin/bash $LIB/sauver.sh
UNIT
cat > "$U/elevage-sauvegarde.timer" <<UNIT
[Unit]
Description=ELEVAGE+ : sauvegarde chaque nuit
[Timer]
OnCalendar=*-*-* 03:15:00
Persistent=true
[Install]
WantedBy=timers.target
UNIT
systemctl daemon-reload
echo "3/4 Premiere sauvegarde..."
systemctl start elevage-sauvegarde.service || { journalctl -u elevage-sauvegarde -n 5 --no-pager -o cat || true; stop "la sauvegarde n'a pas marche."; }
F=$(ls -1t "$OU"/elevage-*.tgz | head -1); echo "  $(tar -tzf "$F" | grep -cE '\.(sqlite|db)$') bases, $(du -h "$F" | cut -f1) : $F"
systemctl enable --now elevage-sauvegarde.timer >/dev/null 2>&1 || stop "la sauvegarde de nuit n'est pas activee."
echo "4/4 Demarrage automatique..."
systemctl start elevage-veille.service || stop "la veille n'a pas marche."
systemctl enable --now elevage-veille.timer >/dev/null 2>&1 || stop "la veille n'est pas activee."
N=0; for P in 8092 8082 8089 8085 8088 8081 8100; do if curl -s -m 5 -o /dev/null "http://127.0.0.1:$P/"; then N=$((N+1)); fi; done
echo; echo "  services actifs       : $N sur 7"
echo "  demarrage automatique : $(systemctl is-enabled elevage-veille.timer)"
echo "  sauvegarde de nuit    : $(systemctl is-enabled elevage-sauvegarde.timer)"
echo "  GitHub sur ce serveur : $(if command -v gh >/dev/null && gh auth status >/dev/null 2>&1; then gh api user -q .login 2>/dev/null || echo connecte; else echo non connecte; fi)"
echo; echo "TERMINE. ELEVAGE+ redemarre tout seul et ses donnees sont sauvegardees chaque nuit."
