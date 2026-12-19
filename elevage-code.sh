#!/bin/bash
# ELEVAGE+ : copie CHIFFREE du code de l'application, pour la preparer et l'essayer avant de la modifier.
# LECTURE SEULE pour l'application. Les bases, photos, videos, fichiers de mots de passe et cles ne sont pas copies.
set -euo pipefail
WEB="${WEB:-/var/www/toutiya}"; DON="${DON:-/root/.yar-plus-test}"; NOM=elevage-code.zip
stop() { echo; echo "ARRET : $1"; echo "Rien n'est casse. Envoyez une photo de cet ecran."; exit 1; }
[ "$(id -u)" = 0 ] || stop "il faut etre connecte en root."
[ -d "$WEB" ] || stop "le dossier du site est introuvable."
command -v openssl >/dev/null || stop "openssl est introuvable."
command -v python3 >/dev/null || stop "python3 est introuvable."
A=""; NODE=$(command -v node || true); PIDS=$(pgrep -f 'apps/gateway/gateway.mjs' || true)
for P in $PIDS; do C=$(readlink "/proc/$P/cwd" || true); if [ -d "$C/apps/gateway" ]; then A="$C"; [ -n "$NODE" ] || NODE=$(readlink "/proc/$P/exe"); break; fi; done
[ -n "$A" ] || stop "l'application est introuvable."
umask 077; T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; mkdir "$T/c"
echo "1/3 Copie du code (sans les donnees)..."
cat > "$T/cert.pem" <<'CERT'
-----BEGIN CERTIFICATE-----
MIIEETCCAnmgAwIBAgIUSqJ/1/HXmJT2jZ05iRqC8W0cIx8wDQYJKoZIhvcNAQEL
BQAwGDEWMBQGA1UEAwwNY29waWUtZWxldmFnZTAeFw0yNjEyMTkwNDExMjNaFw0y
NzAyMTcwNDExMjNaMBgxFjAUBgNVBAMMDWNvcGllLWVsZXZhZ2UwggGiMA0GCSqG
SIb3DQEBAQUAA4IBjwAwggGKAoIBgQC91b3VULXdknfWPQbTi6Z8g1B9fji7c0D+
G4aYvlUyPi8Q+NSKhf7ad5MnCpsJZ8hsm66zPea/QXf4czV7TI+w18lFX4A7Lrse
r2CpfMGPCD2+khbC9BfXE38HqnQMS40gWHFskhccM12kI16arw6CT8KE2hHT3Ydt
5iMjg8kLdScHdW/J1WU7OkXtC/BJNW818U4kTkBELwqXCqaEJPDbWmRl53fNKkA4
WuKVigi8Oa5kE7XK5saZlvPaS+Raf2nJvMEqSUDljDrKRt+YBNFULqUE+aML1Gd4
50DrRlSMF0t/UA1tBGxtunQvHq9yrblpshzRSCuzBheeRFj7gTcAym/hWA3F3MvN
gQEbzJPYs/7Ubk+lkAnFeKofYkdFWrld6d3lRlChl/xhmi8Ehcxx5zE33Nk53FIr
IO4soBMVRLtuA5dnND2VFvKlkTqK4rMcqrXB9qrFO0Nh7KP6tVR23yQVK4eDOR1+
7AH6yGLPPictsn7OfYFdNtleC8lWEC8CAwEAAaNTMFEwHQYDVR0OBBYEFB5sl7VF
P3n1Pm5tdJ306/yiBt/2MB8GA1UdIwQYMBaAFB5sl7VFP3n1Pm5tdJ306/yiBt/2
MA8GA1UdEwEB/wQFMAMBAf8wDQYJKoZIhvcNAQELBQADggGBAKWhcAiqNv7RActw
TKEiaDKiar1m9fqKfYyUDAMtT+z6XYAc+pKAgrHE+1knf9yUJ4BhMGa/MXkpJJEy
S49F3NDfWood6wp0HnK5DgdXfnL+8Cb0uvKSf6nwGYSDS0Or4Yas2p+Hunm5FkVS
PMcxJnhsYA0sHytQILFB7xu1xmDCZZQZLoa5edlWSSY8YWgPAbJ4YCxim5CyM5sH
ifxtEa1pAIi9dKwuhQGfKaG2moPeWJr8Dd1ZK7VNgcNMGOIG2ra7zjvI6hmN4oI1
4VimjmGfVnRyrMP1Ji30HtOHxd8E1SeC5pcWHcrnLrZxpmXmsypQqg7hIDj5EXKl
G9resuqj+x80OG7+OuTOYt6n9ekqGWVmKECABHWhuhZHl5dyjt3/ylHPiizVJ909
Dq8gFOW4yiWEwc9epzA61odlXKdhKDiRT9+CHT4+/DAZVqxOsRHGjgcrcqGtIc7w
dmnJ94SXA2chOuQJdtRHNpIdot1oxMWNUNY9oKbVCc20l5kV8w==
-----END CERTIFICATE-----
CERT
python3 -I - "$A" "$T/c" "$DON" <<'PY'
import os,sys,re,shutil,sqlite3
A,D,DON=sys.argv[1:4]; exclus=[]; n=0
DIRS={'node_modules','.git','logs','log','tmp','uploads','backups','backup','sauvegardes','.cache','coverage'}
CODE={'.mjs','.js','.cjs','.ts','.json','.css','.html','.svg','.md','.sh','.sql','.txt','.yml','.yaml','.webmanifest','.toml'}
IMG={'.png','.jpg','.jpeg','.webp','.ico','.woff2'}
cle=re.compile(r'(^\.env|secret|passw|credential|id_rsa|id_ed25519|\.pem$|\.key$|\.p12$|\.sqlite|\.db$|\.log$)',re.I)
secret=re.compile(rb'-----BEGIN [A-Z ]*PRIVATE KEY|gh[pousr]_[A-Za-z0-9]{30}|sk-[A-Za-z0-9_-]{24}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{30}|xox[bp]-')
perso=re.compile(r'(^|/)(media|medias|photos|videos|data|donnees)/',re.I); gens=re.compile(r'(compte|membre|member|user|utilisateur|contact|client).*\.(json|txt|yml|yaml)$',re.I)
tel=re.compile(rb'\+221[0-9]{9}')
for r,ds,fs in os.walk(A):
    rel=os.path.relpath(r,A); keep=[]
    for d in ds:
        if d in DIRS or os.path.islink(os.path.join(r,d)): exclus.append(os.path.join(rel,d)+'/ (dossier)')
        else: keep.append(d)
    ds[:]=keep
    for f in fs:
        p=os.path.join(r,f); q=os.path.normpath(os.path.join(rel,f)); e=os.path.splitext(f)[1].lower()
        if os.path.islink(p) or not os.path.isfile(p): exclus.append(q+' (lien)'); continue
        t=os.path.getsize(p)
        if (cle.search(f) and e not in('.mjs','.js','.css','.html','.md')) or e not in CODE|IMG or t>(400000 if e in IMG else 2000000): exclus.append(f'{q} ({t})'); continue
        if (e in IMG and perso.search(q)) or gens.search(f): exclus.append(f'{q} ({t}, par prudence)'); continue
        b=open(p,'rb').read()
        if secret.search(b): exclus.append(q+' (contient une cle : non copie)'); continue
        if e not in IMG and tel.search(b): b=tel.sub(b'+221700000000',b)
        o=os.path.join(D,'code',q); os.makedirs(os.path.dirname(o),exist_ok=True); open(o,'wb').write(b); n+=1
open(os.path.join(D,'EXCLUS.txt'),'w').write('\n'.join(exclus))
# Plan des bases : tables et colonnes seulement, aucune ligne
s=[]
for r,ds,fs in os.walk(DON):
    for f in sorted(fs):
        if not f.endswith(('.sqlite','.db')): continue
        p=os.path.join(r,f); s.append('-- BASE '+os.path.relpath(p,DON))
        try:
            c=sqlite3.connect('file:'+p+'?mode=ro',uri=True,timeout=5)
            for nom,typ,sql in c.execute("select name,type,sql from sqlite_master where sql is not null and name not like 'sqlite_%'").fetchall():
                nb=c.execute('select count(*) from "%s"'%nom).fetchone()[0] if typ=='table' else ''
                s.append(f'{sql}; -- {nb}')
            c.close()
        except Exception as x: s.append('-- '+type(x).__name__)
open(os.path.join(D,'bases.sql'),'w').write('\n'.join(s))
# Reglages des services : noms seulement ; valeur gardee si c'est un port, un dossier ou une adresse locale
l=[]
for pid in os.listdir('/proc'):
    if not pid.isdigit(): continue
    try:
        if not os.path.realpath(f'/proc/{pid}/cwd').startswith(A): continue
        cmd=open(f'/proc/{pid}/cmdline','rb').read().split(b'\0')
        if b'node' not in cmd[0]: continue
        l.append('# '+' '.join(os.path.basename(x.decode('utf8','replace')) if i==0 else (x.decode('utf8','replace') if re.match(rb'^[\w./-]{1,120}$',x) and (b'/' in x or len(x)<12) else '…') for i,x in enumerate(cmd) if x))
        for v in open(f'/proc/{pid}/environ','rb').read().split(b'\0'):
            k,_,x=v.decode('utf8','replace').partition('=')
            if k: l.append(f'  {k}='+(x if re.match(r'^(/[\w./-]*|\d{1,5}|https?://(127\.0\.0\.1|localhost)(:\d+)?/?)$',x) and not re.search('PIN|PASS|CODE|SECRET|TOKEN|KEY',k,re.I) else '…'))
    except OSError: pass
open(os.path.join(D,'services.txt'),'w').write('\n'.join(l))
print(f'  {n} fichiers de code copies, {len(exclus)} elements laisses de cote')
if n<10: sys.exit('trop peu de fichiers')
PY
"$NODE" -v > "$T/c/node.txt" 2>/dev/null || true
echo "2/3 Protection de la copie..."
tar -czf "$T/code.tgz" -C "$T/c" .
openssl cms -encrypt -binary -aes-256-cbc -in "$T/code.tgz" -outform DER -out "$T/code.cms" "$T/cert.pem" || stop "la protection n'a pas marche."
if head -c 4 "$T/code.cms" | grep -q $'\x1f'; then stop "la copie n'est pas protegee."; fi
python3 -I -c 'import zipfile,sys; z=zipfile.ZipFile(sys.argv[2],"w"); z.write(sys.argv[1],"code.cms"); z.close()' "$T/code.cms" "$T/$NOM"
echo "3/3 Mise a disposition pendant 3 heures..."
install -m 644 "$T/$NOM" "$WEB/$NOM"
systemd-run --quiet --on-active=3h /bin/rm -f "$WEB/$NOM" >/dev/null 2>&1 || stop_auto=non
echo; echo "  taille : $(du -h "$WEB/$NOM" | cut -f1)   controle : $(sha256sum "$WEB/$NOM" | cut -c1-12)"
[ "${stop_auto:-oui}" = oui ] || echo "  (effacement automatique non programme)"
echo; echo "TERMINE. La copie est prete et protegee."
