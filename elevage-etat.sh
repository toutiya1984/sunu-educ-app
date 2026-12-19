#!/bin/bash
# ELEVAGE+ : etat technique du serveur. LECTURE SEULE : ne modifie rien, n'affiche ni nom, ni numero, ni message.
D=""; NODE=$(command -v node || true)
for P in $(pgrep -f 'apps/gateway/gateway.mjs' || true); do C=$(readlink "/proc/$P/cwd" || true); if [ -d "$C/apps/api" ]; then D="$C"; [ -n "$NODE" ] || NODE=$(readlink "/proc/$P/exe"); break; fi; done
[ -n "$D" ] || D=/root/elevage-plus-v2
[ -d "$D/apps/api" ] || { echo "ARRET : application introuvable. Envoyez une photo."; exit 1; }
DON="${DON:-$HOME/.yar-plus-test}"; S="$D/apps/api/social-server-test.mjs"; cd "$D" || exit 1
clear 2>/dev/null || true
echo "ETAT ELEVAGE+ (1) $($NODE -v) ffmpeg:$(command -v ffmpeg >/dev/null && echo oui || echo non) $(free -m | awk '/Mem/{print $7" Mo libres"}')"
echo "SVC $(systemctl list-unit-files --type=service 2>/dev/null | grep -iE 'elev|yar' | awk '{print $1":"$2}' | tr '\n' ' ') CRON $( (crontab -l 2>/dev/null; cat /etc/cron.d/* 2>/dev/null) | grep -ciE 'elevage|yar')"
for P in $(pgrep -f 'node .*(apps/|server)' || true); do echo "P $(ps -o ppid=,etimes= -p "$P" | tr -s ' ') $(tr '\0' ' ' < "/proc/$P/cmdline" | cut -c1-70)"; done
echo "--- PASSERELLE"; grep -nE '^ *\[/|public-feed|PASS_REQ=|8081' apps/gateway/gateway.mjs | cut -c1-200 | head -22
echo "--- TABLES"; "$NODE" --no-warnings --input-type=module -e '
import {readdirSync,statSync} from "node:fs"; import {DatabaseSync} from "node:sqlite"; const d=process.argv[1];
const voir=/community|media|market|safety|profile|page|interaction/;
const l=[]; for(const f of readdirSync(d)){const p=d+"/"+f; if(statSync(p).isDirectory()){for(const g of readdirSync(p)) if(g.endsWith(".sqlite")) l.push(f+"/"+g)} else if(f.endsWith(".sqlite")) l.push(f)}
console.log("bases: "+l.map(x=>x.replace(".sqlite","")).join(" "));
for(const f of l.filter(x=>voir.test(x))){try{const b=new DatabaseSync(d+"/"+f,{readOnly:true}); const t=b.prepare("SELECT name FROM sqlite_master WHERE type=\x27table\x27 AND name NOT LIKE \x27sqlite_%\x27").all().map(r=>r.name);
console.log("* "+f.replace(".sqlite","")+": "+t.map(n=>n+"("+b.prepare("PRAGMA table_info("+JSON.stringify(n)+")").all().map(c=>c.name).join(",")+")"+b.prepare("SELECT COUNT(*) n FROM "+JSON.stringify(n)).get().n).join(" | ")); b.close()}catch(e){console.log("* "+f+": "+e.message)}}
try{const b=new DatabaseSync(d+"/community.sqlite",{readOnly:true}); console.log("publications: "+b.prepare("SELECT p.status s,a.audience a,COUNT(*) n FROM posts p LEFT JOIN post_audiences a ON a.post_id=p.id GROUP BY 1,2").all().map(r=>r.s+"/"+r.a+"="+r.n).join(" "))}catch(e){console.log(e.message)}
' "$DON" 2>&1 | cut -c1-900
echo "--- ROUTES"; grep -nE "'/v2/(posts/create|post-media/read|post-media/attach|feed|videos)'" apps/api/*.mjs 2>/dev/null | sort -u | sed "s#apps/api/##g" | cut -c1-210 | head -14
echo "FIN. Envoyez une photo de tout cet ecran."
