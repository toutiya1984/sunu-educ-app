{const $=i=>document.getElementById(i),LANG=['fr','en','ar','wo'];
let L=0,view='accueil',D={n:'',s:0,m:''};
const t=k=>S[k][L],x=a=>a[L],num=n=>n.toLocaleString(L===1?'en':'fr').replace(/\s/g,'\u00a0');
const svg=i=>`<svg class="i" viewBox="0 0 24 24" aria-hidden="true"><path d="${ICON[i]}"/></svg>`,tile=(i,c)=>`<span class="ti" style="--c:${c}">${svg(i)}</span>`;
const link=(id,c)=>`<li><a class="ml" href="#${id}">${tile(id,c)}<span><b>${x(V[id][0])}</b><span>${x(V[id][1])}</span></span></a></li>`;
const icons=()=>`<div class="apps">${P.map(p=>`<a href="#${p.id}">${tile(p.id,p.c)}<b>${x(SHORT[p.id]||p.t)}</b></a>`).join('')}<a href="#programmes">${tile('programmes','#17703d')}<b>${t('allp')}</b></a></div>`;
// Arbre de l'ADIB : neuf programmes posés dans le feuillage (repère 360 × 410)
const NODE=[[74,58],[180,26],[286,58],[56,148],[180,118],[304,148],[84,236],[180,210],[276,236]];
const ART=(()=>{let q=23;const rnd=()=>(q=q*16807%2147483647)/2147483647,f=n=>n.toFixed(1),wood=['','',''],lf=['','','','',''];
  // Branches : chaque rameau s'affine, se courbe et se divise
  const limb=(x,y,g,l,w,n)=>{const h=g+(rnd()-.5)*.5,x1=x+Math.cos(g)*l*.55,y1=y+Math.sin(g)*l*.55,x2=x1+Math.cos(h)*l*.5,y2=y1+Math.sin(h)*l*.5,w2=w*.62,nx=-Math.sin(g),ny=Math.cos(g),mx=-Math.sin(h),my=Math.cos(h);
    wood[0]+=`M${f(x+nx*w/2)} ${f(y+ny*w/2)}Q${f(x1+nx*w*.42)} ${f(y1+ny*w*.42)} ${f(x2+mx*w2/2)} ${f(y2+my*w2/2)}L${f(x2-mx*w2/2)} ${f(y2-my*w2/2)}Q${f(x1-nx*w*.42)} ${f(y1-ny*w*.42)} ${f(x-nx*w/2)} ${f(y-ny*w/2)}Z`;
    if(w>5)wood[1]+=`M${f(x-nx*w*.2)} ${f(y-ny*w*.2)}Q${f(x1-nx*w*.18)} ${f(y1-ny*w*.18)} ${f(x2-mx*w2*.2)} ${f(y2-my*w2*.2)}`;
    if(n){limb(x2,y2,h-.35-rnd()*.25,l*.74,w2,n-1);limb(x2,y2,h+.35+rnd()*.25,l*.74,w2,n-1)}};
  [[168,308,-2.42,66,16,1],[173,300,-2.05,70,17,1],[181,296,-1.55,80,18,1],[188,300,-1.08,70,17,1],[193,308,-.72,66,16,1]].forEach(b=>limb(...b));
  // Couronne irrégulière : r(angle) dessine les bosses du feuillage
  const edge=g=>1+.05*Math.sin(5*g+.6)+.035*Math.sin(9*g+2)+.02*Math.sin(15*g),R=176,cx=180,cy=138,ry=g=>Math.sin(g)<0?148:138;
  let base='';for(let k=0;k<=72;k++){const g=k/72*6.2832,r=edge(g)*.93;base+=(k?'L':'M')+f(cx+Math.cos(g)*R*r)+' '+f(cy+Math.sin(g)*ry(g)*r)}
  for(let y=-18;y<296;y+=8.5)for(let x=-6;x<368;x+=8.5){const u=x+rnd()*9-4.500,v=y+rnd()*9-4.500,g=Math.atan2((v-cy)/143,(u-cx)/R),d=Math.hypot((u-cx)/R,(v-cy)/ry(g))/edge(g);if(d>1.02)continue;
    const t=g+(rnd()-.5)*1.7+.5,l=(6.500+rnd()*4)*(d>.9?.85:1),c=Math.cos(t)*l,s=Math.sin(t)*l;
    // Lumière venant du haut à gauche, touffes plus claires ou plus sombres
    const lum=2.45-(u-cx)/R*.9-(v-cy)/143*1.5+Math.sin(u/21+Math.sin(v/27)*1.6)*Math.sin(v/19)*1.1+(rnd()-.5)*1.3,k=Math.max(0,Math.min(4,Math.round(lum)));
    lf[k]+=`M${f(u-c)} ${f(v-s)}Q${f(u-s*.62)} ${f(v+c*.62)} ${f(u+c)} ${f(v+s)}Q${f(u+s*.62)} ${f(v-c*.62)} ${f(u-c)} ${f(v-s)}`}
  let herbe='';for(let x=4;x<358;x+=5+rnd()*6){const y=371-11*Math.sin(x/360*3.1416)+rnd()*2;herbe+=`M${f(x)} ${f(y)}q1-5 ${f(rnd()*4-1)}-${f(5+rnd()*4)}`}
  const house=(x,w,h,c)=>`<path d="M${x} 368v-${h}h${w}v${h}z" fill="${c}"/><path d="M${x-3} ${368-h}l${w/2+3}-10 ${w/2+3} 10z" fill="#b4693f"/><path d="M${x+w/2-3} 368v-10h6v10z" fill="#fff9"/>`;
  return `<svg viewBox="0 -12 360 422" aria-hidden="true">${house(10,30,20,'#f3d9b5')}${house(48,26,26,'#cfe3f2')}${house(286,28,24,'#f6cfc0')}${house(322,29,19,'#dcebc9')}<path d="M0 372Q180 350 360 372V392Q180 404 0 392Z" fill="#a9d18e"/><path d="${herbe}" class="hb"/><ellipse cx="184" cy="374" rx="92" ry="9" fill="#5f9a55" opacity=".5"/>
  <path d="M112 379C140 376 157 366 161 344C165 322 164 308 158 290L204 290C197 308 196 324 200 344C204 366 222 376 250 380C226 382 212 380 200 374C196 380 192 386 184 388C180 382 178 380 174 376C166 382 150 384 112 379Z" fill="#7a4f2e"/><path d="${wood[0]}" fill="#7a4f2e"/><path d="${wood[1]}" class="cl"/><path d="M170 300C174 322 172 346 162 366M180 296C182 324 180 350 178 372M191 302C188 326 190 350 200 368" class="ec"/><path d="M166 300C170 322 168 344 156 364" class="cl"/>
</svg><svg viewBox="0 -12 360 422" class="feu" aria-hidden="true"><path d="${base}Z" fill="#1d5f31"/>${lf.map((d,k)=>`<path d="${d}" fill="${['#1f6a35','#2c8040','#429640','#64ab43','#8fc654'][k]}"/>`).join('')}</svg>`})();
const tree=()=>`<div class="tw"><div class="tree">${ART}${P.map((p,i)=>`<a href="#${p.id}" style="left:${NODE[i][0]/3.6}%;top:${(NODE[i][1]+12)/4.22}%;--c:${p.c};--w:${-i*.7}s">${tile(p.id,p.c)}<b>${x(SHORT[p.id]||p.t)}</b></a>`).join('')}<span class="ois" id="ois" aria-hidden="true"><svg viewBox="0 0 48 40"><path d="M8 24Q14 13 27 16Q31 9 38 12L45 15L38 18Q36 30 22 31L3 35L10 28Z" fill="#ffc53d"/><path d="M38 12L45 15L38 18Z" fill="#e8722a"/><circle cx="35" cy="14.500" r="1.500" fill="#17342a"/><path class="aile" d="M14 23Q18 5 29 3Q31 15 25 25Z" fill="#f29d1f"/></svg></span></div><div class="vu"><a id="vu"></a><button id="tp" type="button"></button></div></div>`;
// L'oiseau passe d'un programme à l'autre ; bouton pause, et arrêt si l'arbre n'est pas visible ou si on le touche
const VOL=[0,1,2,5,8,7,6,3,4];let pas=0,stop=matchMedia('(prefers-reduced-motion:reduce)').matches,vol;
const poser=()=>{const as=document.querySelectorAll('.tree>a');if(!as.length)return;const k=VOL[pas%VOL.length],p=P[k],[n,m]=NODE[k];as.forEach((e,i)=>e.classList.toggle('on',i===k));
  $('ois').style.transform=`translate(${(n+13)/3.6}cqw,${(m-37)/3.6}cqw)`;const v=$('vu');v.href='#'+p.id;v.style.setProperty('--c',p.c);v.innerHTML=`${tile(p.id,p.c)}<span><b>${x(p.t)}</b><span>${x(p.d)}</span></span>`;v.classList.remove('neuf');void v.offsetWidth;v.classList.add('neuf')};
const bouton=()=>{const b=$('tp');if(b){b.innerHTML=`<svg class="i" viewBox="0 0 24 24" aria-hidden="true"><path d="${stop?'M8 5l11 7-11 7z':'M8.500 5.500v13M15.500 5.500v13'}"/></svg>`;b.setAttribute('aria-label',t(stop?'tpl':'tps'));document.querySelector('.tw').classList.toggle('arret',stop)}};
const tour=()=>{clearInterval(vol);if(!$('ois'))return;poser();bouton();$('tp').onclick=()=>{stop=!stop;bouton();if(!stop){pas++;poser()}};
  vol=setInterval(()=>{const w=document.querySelector('.tw');if(!w)return clearInterval(vol);const r=w.getBoundingClientRect();if(stop||document.hidden||r.bottom<120||r.top>innerHeight||w.matches(':hover')&&matchMedia('(hover:hover)').matches||w.contains(document.activeElement)&&document.activeElement.matches(':focus-visible'))return;pas++;poser()},3400)};
const acte=(p,m)=>`<li><a class="ml" href="#${p.id}">${tile(p.id,p.c)}<span><b>${x(p.t)}</b><span>${x(MOIS[p.id][m])}</span></span></a></li>`;
let month=null;const has=i=>P.filter(p=>p.m?.includes(i));
const first=()=>{const d=new Date,y=d.getFullYear();for(let i=y===2027?d.getMonth():0;i<12;i++)if(has(i).length)return i;return 10};
const planner=()=>{const m=month??first(),a=has(m);return `<section class="pan" id="pl"><h2>${x(V.agenda[0])}</h2><div class="chips" role="group">${MONTHS[L].map((n,i)=>`<button data-m="${i}" aria-pressed="${i===m}">${n}<span>${has(i).map(p=>`<i style="background:${p.c}"></i>`).join('')}</span></button>`).join('')}</div><ul aria-live="polite">${a.map(p=>acte(p,m)).join('')||`<li class="em">${t(m===11?'agb':'agp')}</li>`}</ul></section>`};
const MAIN=[['mission','#1a7a52'],['programmes','#1f6fa8'],['agenda','#8f5429'],['engager','#b23a4e'],['contact','#0f7378']];
const MENU=[['mission','#1a7a52'],['histoire','#a0387a'],['programmes','#1f6fa8'],['agenda','#8f5429'],['engager','#b23a4e'],['carte','#6a4fa0'],['partenaires','#44607a'],['contact','#0f7378']];
const rest=()=>[...GROUPS[0][2],...GROUPS[2][2],...GROUPS[3][2],'mentions'].filter(i=>!MAIN.some(m=>m[0]===i));
const dakar=()=>new Date().toLocaleTimeString('fr-FR',{timeZone:'Africa/Dakar',hour:'2-digit',minute:'2-digit'});
const rows=a=>`<ul class="ways">${a.map(([h,n,i,c,o])=>`<li><a href="${h}"${o||''}>${tile(i,c)}<b>${n}</b></a></li>`).join('')}</ul>`;
const waurl=()=>'https://wa.me/'+CONTACT.wa.replace(/\D/g,'');
const prog=id=>P.find(p=>p.id===id),band=(h,c='')=>`<section class="band ${c}"><div class="in">${h}</div></section>`;
const ban=(id,c)=>{const g=GROUPS.find(g=>g[2].includes(id)),p=prog(id);
  return `<section class="ban" style="--c:${c||p?.c||g?.[1]||'#0b6b43'}"><div class="in"><nav class="crumb" aria-label="Navigation"><a href="#accueil">${x(V.accueil[0])}</a>${g?`<span>/</span>${p?`<a href="#programmes">${t(g[0])}</a>`:`<span>${t(g[0])}</span>`}`:''}<button class="shr" data-sh="${id}"><svg class="i" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 15V3.500M7.500 8L12 3.500 16.500 8M5 12.500V20h14v-7.500"/></svg>${t('shr')}</button></nav><div class="pr"><span class="bi">${svg(ICON[id]?id:'ressources')}</span><div><h1 tabindex="-1">${x(V[id][0])}</h1><p>${x(V[id][1])}</p></div>${p?`<p class="goal">${p.n?`<b>${p.n}</b> ${x(p.u)}<br>${t('tgt')}`:t('tbd')}</p>`:''}</div></div></section>`};
// Grandes tuiles en couleur : icône, titre, et l'objectif en gros chiffre
const big=(h,i,c,n,x2='',o='')=>`<li><a href="${h}" style="--c:${c}"${o}><span class="gi">${svg(i)}</span><span class="gh" aria-hidden="true">${svg(i)}</span><b>${n}</b>${x2}</a></li>`;
const grid=ps=>`<ul class="tuiles">${ps.map(p=>big('#'+p.id,p.id,p.c,x(SHORT[p.id]||p.t),`<span class="ds">${x(p.d)}</span><span class="ob">${p.n?`<strong>${p.n}</strong> ${x(p.u)}`:t('tbd')}</span>`)).join('')}</ul>`;
const news=()=>`<ul class="rows">${[1,0].map(i=>`<li><time>${x(S.dates[i])}</time><h3>${t('n'+(i+1))}</h3><p>${t('n'+(i+1)+'d')}</p></li>`).join('')}</ul>`;
const cells=a=>`<div class="cells">${a.map(([h,p,k])=>`<div>${k?`<span class="k">${k}</span>`:''}<h3>${x(h)}</h3><p>${x(p)}</p></div>`).join('')}</div>`;
const call=()=>`<section class="band call"><div class="in"><h2>${x(V.engager[1])}</h2><div class="acts"><a class="btn" href="#engager">${x(V.engager[0])}</a><a class="btn alt" href="#partenaires">${x(V.partenaires[0])}</a></div></div></section>`;
const bars=()=>`<ul class="bars">${H.map(([y,n])=>`<li>${y}<span style="width:${n/15}%">${num(n)}</span></li>`).join('')}</ul>`;
const tel=()=>`<a href="tel:${CONTACT.tel.replace(/[^+\d]/g,'')}"><bdi>${CONTACT.tel}</bdi></a>`,wa=()=>`<a href="https://wa.me/${CONTACT.wa.replace(/\D/g,'')}" target="_blank" rel="noopener"><bdi>+${CONTACT.wa}</bdi></a>`,mail=()=>`<a href="mailto:${CONTACT.mail}"><bdi>${CONTACT.mail}</bdi></a>`;
const form=()=>`<form id="f"><h2>${t('q0')}</h2><label>${t('q1')}<input id="fn" autocomplete="name" required maxlength="80"></label><label>${t('q2')}<select id="fs">${S.opt.map((o,i)=>`<option value="${i}">${x(o)}</option>`).join('')}</select></label><label>${t('q3')}<textarea id="fm" rows="5" required maxlength="1000"></textarea></label><a class="btn" id="fw" href="https://wa.me/${CONTACT.wa.replace(/\D/g,'')}" target="_blank" rel="noopener">${t('b1')}</a><button class="btn alt">${t('b2')}</button><p id="st" role="status"></p><p class="note">${t('qn')}</p></form>`;
// Agenda : l'année en 12 cases, puis le détail du mois touché
const agenda=()=>{const m=month??first(),l=has(m);return `<div id="an"><div class="an" role="group" aria-label="${x(V.agenda[0])}">${MONTHS[L].map((n,i)=>`<button data-y="${i}" aria-pressed="${i===m}" aria-label="${n} : ${has(i).map(p=>x(p.t)).join(', ')||t(i===11?'agb':'agp')}"><b>${n}</b><span>${has(i).map(p=>`<i style="background:${p.c}">${svg(p.id)}</i>`).join('')||'<u></u>'}</span></button>`).join('')}</div><div aria-live="polite"><h2 class="cap sp">${MONTHS[L][m]} 2027</h2>${l.length?`<ul class="ways">${l.map(p=>acte(p,m)).join('')}</ul>`:`<p style="margin:10px 0 20px">${t(m===11?'agb':'agp')}</p>`}</div></div>`};
const photos=()=>`<h2>${t('phT')}</h2><div class="ph">${S.ph.map((c,i)=>`<figure><img src="/photo-${i+1}.webp" alt="${x(c)}" width="576" height="432" loading="lazy"><figcaption>${x(c)}</figcaption></figure>`).join('')}</div><p class="note">${t('phn')}</p>`;
// ===== Achat de la carte : formulaire, aperçu, demande WhatsApp, puis lien délivré par la trésorerie =====
let C={s:1,n:'',z:'',p:'',r:'',o:'',q:null},recu=null,tic=0;try{C={...C,...JSON.parse(localStorage.getItem('adib-carte')||'{}')}}catch{}
const keep=()=>{try{localStorage.setItem('adib-carte',JSON.stringify(C))}catch{}},esc=s=>String(s).replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';');
const cvs=k=>`<canvas class="kc" data-k="${k}" data-f="r" role="img" aria-label="${MC.t[L]}" width="984" height="622"></canvas><canvas class="kc" data-k="${k}" data-f="v" role="img" aria-label="${MC.t[L]}" width="984" height="622"></canvas>`;
const rg=(k,i,m,M)=>`<label class="rg">${t(k)}<input type="range" data-r="${i}" min="${m}" max="${M}" step=".01" value="${C.q[i]}"></label>`;
const model=()=>['recto','verso'].map(f=>`<img class="kc" src="/carte-${f}.webp" alt="${MC.t[L]}" width="984" height="622" loading="lazy">`).join('');
const pick=()=>`<div class="pick">${C.p?`<img id="ci" src="${C.p}" alt="" width="102" height="120">`:''}<label class="btn soft">${t(C.p?'cpc':'cpp')}<input type="file" id="cf" accept="image/jpeg,image/png,image/webp" class="vh" aria-label="${t('cp')}"></label></div>${C.o&&C.q?`<p class="note" style="margin-top:12px">${t('ca')}</p>${rg('cz1',0,1,5)}${rg('cy1',2,0,1)}${rg('cx1',1,0,1)}`:''}<p id="cm" class="note" role="status"></p>`;
const wipe=()=>C.n||C.p?`<button class="shf" id="xk" type="button">${t('cx')}</button>`:'';
const steps=()=>`<h2 class="sp">${t('kh')}</h2><ol class="steps">${S.ks.map(s=>`<li>${x(s)}</li>`).join('')}</ol>`;
function achat(){
  if(recu){if(recu.bad)return `<p class="warnb">${t('cb')}</p><a class="btn" style="margin-top:18px" href="${waurl()}" target="_blank" rel="noopener">WhatsApp</a>`;
    if(!recu.go)return recu.st?`<div class="cd"><p>${t('cok')}</p><button class="btn" id="gen" type="button" style="margin-top:18px">${t('cg')}</button></div>`:'';
    if(!recu.ok)return `<div class="cd"><p>${t('c3w')}</p><b id="cd">5</b></div>`;
    return `<div class="cd ok"><p>${t('c3t')}</p><b><bdi>${esc(recu.i)}</bdi></b></div><div class="cards">${cvs('f')}</div><div class="acts"><button class="btn" id="dk" type="button">${t('cd')}</button></div><div style="margin-top:18px">${pick()}</div><p class="note" style="margin-top:14px">${t('cl')}</p>${wipe()}`}
  if(C.s===2)return `<div class="two"><div><h2>${t('cq')}</h2><div class="pan" style="margin:14px 0;display:flex;gap:16px;align-items:center"><img src="${C.p}" alt="" width="102" height="120" style="border-radius:10px;flex:none"><div><b style="font-size:18px;overflow-wrap:anywhere"><bdi>${esc(C.n)}</bdi></b><p><bdi>${esc(C.z)}</bdi></p><button class="shf" id="ek" type="button">${t('ce')}</button></div></div><p class="note">${t('cq2')}</p></div><div><h2>${t('c2t')}</h2>${PAY?`<p>${t('cn1')}</p><p class="price"><bdi>${PAY}</bdi></p><p><b>${t('cn2w')}</b></p>`:''}<p class="warnb">${t(PAY?'kw':'cn0')}</p><form id="fk" style="margin-top:18px"><label>${t('cr')}<input id="cr" autocomplete="off" maxlength="40" dir="ltr" value="${esc(C.r)}"></label><a class="btn" id="fkw" href="${waurl()}" target="_blank" rel="noopener">${t('cs')}</a></form><p style="margin:14px 0">${t('cv')}</p><p class="note">${t('kx')}</p>${wipe()}</div></div>`;
  return `<div class="two"><div><div class="cards" style="margin-top:0">${model()}</div><p class="note" style="margin:0 0 20px">${t('mcp')}</p><h2>${t('kp')}</h2><p class="price">${CARD_PRICE}</p></div><form id="fk"><h2>${t('c1t')}</h2><label>${t('q1')}<input id="cn" autocomplete="name" required maxlength="60" value="${esc(C.n)}"></label><label>${t('cz')}<input id="cz" required maxlength="40" value="${esc(C.z)}" placeholder="Pikine, Guédiawaye, Keur Massar…"></label><div><b style="font-size:15px;display:block;margin-bottom:6px">${t('cp')}</b>${pick()}</div><button class="btn" id="gk">${t('cn2')}</button><p class="note">${t('kx')}</p>${wipe()}</form></div>${steps()}`}
const img=u=>new Promise((y,n)=>{const i=new Image;i.onload=()=>y(i);i.onerror=n;i.src=u});let logo;
async function draw(){const all=[...document.querySelectorAll('canvas.kc')];if(!all.length)return;try{logo??=await img('/logo-carte.webp')}catch{}
  try{await Promise.all(['600 20px Inter','700 20px Inter','400 20px Inter'].map(f=>document.fonts.load(f)))}catch{}
  let photo;if(C.p)try{photo=await img(C.p)}catch{}
  for(const c of all){const d=recu;carte(c,c.dataset.f,d,{logo,photo,st:d.st,sg:d.sg})}}
const frame=async()=>{const i=await img(C.o),c=document.createElement('canvas');c.width=406;c.height=476;const [z,u,v]=C.q,k=Math.max(406/i.width,476/i.height)*z,w=i.width*k,h=i.height*k,g=c.getContext('2d');g.fillStyle='#fff';g.fillRect(0,0,406,476);g.drawImage(i,(406-w)*u,(476-h)*v,w,h);C.p=c.toDataURL('image/jpeg',.88)};
async function photo(f){try{const i=await img(await new Promise((y,n)=>{const r=new FileReader;r.onload=()=>y(r.result);r.onerror=n;r.readAsDataURL(f)})),c=document.createElement('canvas'),k=Math.min(1,1200/Math.max(i.width,i.height));c.width=i.width*k;c.height=i.height*k;c.getContext('2d').drawImage(i,0,0,c.width,c.height);C.o=c.toDataURL('image/jpeg',.85);C.q=[i.height/i.width>1.5?1.6:1,.5,i.height/i.width>1.3?0:.2];await frame();keep();page()}catch{$('cm').textContent=t('cf0')}}
// Le lien de la trésorerie est signé : on vérifie la signature avant d'afficher quoi que ce soit
async function open1(h){clearInterval(tic);recu={};try{
    if(typeof SCEAU==='undefined')await new Promise((y,n)=>{const e=document.createElement('script');e.src='/sceau.js';e.onload=y;e.onerror=n;document.head.append(e)});
    const [,p,g]=h.split('.'),P=b64u(p),pub=await crypto.subtle.importKey('jwk',CLE,{name:'ECDSA',namedCurve:'P-256'},false,['verify']);
    if(!await crypto.subtle.verify({name:'ECDSA',hash:'SHA-256'},pub,b64u(g),P))throw 0;
    const [n,i,z,f,d,v,k]=JSON.parse(new TextDecoder().decode(P)),key=await crypto.subtle.importKey('raw',b64u(k),'AES-GCM',false,['decrypt']);
    const dec=async s=>{const b=b64u(s),u=new Uint8Array(await crypto.subtle.decrypt({name:'AES-GCM',iv:b.slice(0,12)},key,b.slice(12)));return img('data:image/webp;base64,'+btoa(Array.from(u,c=>String.fromCharCode(c)).join('')))};
    recu={n,i,z,f,d,v,st:await dec(SCEAU.st),sg:await dec(SCEAU.sg)};if(view==='carte')page()
  }catch{recu={bad:1};if(view==='carte')page()}}
function save(){const [r,v]=document.querySelectorAll('canvas.kc'),c=document.createElement('canvas');c.width=r.width;c.height=r.height*2+60;const g=c.getContext('2d');g.fillStyle='#fff';g.fillRect(0,0,c.width,c.height);g.drawImage(r,0,0);g.drawImage(v,0,r.height+60);
  c.toBlob(b=>{const a=document.createElement('a');a.href=URL.createObjectURL(b);a.download=`Carte ADIB ${recu.i}.png`;document.body.append(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(a.href),6e4)})}
const liste=a=>`<ul class="rows ok">${a.map(v=>`<li>${x(v)}</li>`).join('')}</ul>`,etapes=a=>`<ol class="steps">${a.map(v=>`<li>${x(v)}</li>`).join('')}</ol>`;
const joindre=()=>`<ul class="cells big-c"><li><span>${t('k1')}</span><b>${tel()}</b></li><li><span>WhatsApp</span><b>${wa()}</b></li><li><span>${t('k3')}</span><b>${mail()}</b></li></ul>`;
// L'action du mois : celle du mois en cours à Dakar en 2027 ; janvier avant l'ouverture de l'année, rien après
const dumois=()=>{const [y,m]=new Date().toLocaleDateString('en-CA',{timeZone:'Africa/Dakar'}).split('-').map(Number);if(y>2027)return '';const i=y<2027?0:m-1,[d,id]=S.ams[i],p=prog(id);
  return `<a class="mois" href="#${id}" style="--c:${p.c}">${tile(id,p.c)}<span><small>${t('am')} · <span class="cap1">${MONTHS[L][i]} 2027</span></small><b>${x(d)}</b></span></a>`};
const ouvertes=()=>{const j=new Date().toLocaleDateString('en-CA',{timeZone:'Africa/Dakar'});return ANNONCES.filter(a=>a.fin>=j)};
const R={
accueil:()=>`<section class="hero"><div class="in"><div class="ht"><h1 tabindex="-1">${t('h1')}</h1><p>${t('full')}</p><div class="acts"><a class="btn" href="#engager">${t('w1')}</a><a class="btn soft" href="#mission">${x(V.mission[0])}</a></div></div>${tree()}</div></section>`
 +band(`${dumois()}<h2>${t('todo')}</h2><ul class="tuiles act">${[['#engager',t('w1'),'engager','#b23a4e'],['#international',t('w2'),'international','#1f6fa8'],['#carte',t('kb'),'carte','#6a4fa0'],[waurl(),t('w3'),'contact','#1a7a52',' target="_blank" rel="noopener"']].map(([h,n,i,c,o])=>big(h,i,c,n,'',o||'')).join('')}</ul><div class="duo">${planner()}<section class="pan"><h2>${t('fT')}</h2><ul class="fig">${[[350,'f1'],[P.length,'f2']].map(([n,k])=>`<li><b>${n}</b>${t(k)}</li>`).join('')}</ul><p class="note">${t('goal')}</p></section></div>`)+band(`<div class="two mid"><img class="rond" src="/photo-1.webp" alt="${x(S.ph[0])}" width="576" height="432" loading="lazy"><div><h2>${x(V.quartier[0])}</h2><p class="big">${t('qw')}</p><a class="btn soft" style="margin-top:18px" href="#quartier">${t('more')}</a></div></div>`,'sage')+band(`<h2>${MC.t[L]}</h2><p style="margin-top:8px">${t('mcp')}</p><div class="cards">${model()}</div><a class="btn" href="#carte">${t('kb')}</a>`)+band(rows(['protection','arnaques'].map((i,k)=>['#'+i,x(V[i][0]),i,['#1f6fa8','#b4511b'][k]])),'sage'),
mission:()=>ban('mission')+band(`<h2>${t('mis')}</h2><p class="big">${t('misd')}</p><p style="margin:12px 0 18px">${t('bef')}</p><a class="btn soft" href="#histoire">${x(V.histoire[0])}</a><h2 class="sp">${t('val')}</h2><ul class="rows">${S.vals.map(v=>`<li>${x(v)}</li>`).join('')}</ul><h2 class="sp">${t('also')}</h2>${rows(['quartier','gouvernance','horizon','transparence','protection','faq'].map(i=>['#'+i,x(V[i][0]),i,'#1a7a52']))}`),
histoire:()=>ban('histoire')+band(`<ol class="tl">${S.hs.map(h=>`<li><time>${x(h[0])}</time><h2>${x(h[1])}</h2><p>${x(h[2])}</p></li>`).join('')}</ol>`)+band(photos(),'sage')+call(),
gouvernance:()=>ban('gouvernance')+band(`<div class="chief"><img src="/photo-khalil-thiam.webp" alt="Ibrahima Khalil Thiam" width="120" height="120"><div><h2><bdi>Ibrahima Khalil Thiam</bdi></h2><p>${t('pres')}</p></div></div>`+cells(S.org)+`<p class="note" style="margin-top:36px">${t('orgn')}</p>`),
transparence:()=>ban('transparence')+band(`<ul class="cells">${[[t('r1'),'<bdi>00343/GRD/BAG</bdi>',x(S.dates[0])],[t('r2'),L===2?'<bdi>7880</bdi>':'N° 7880',x(S.dates[1])],[t('r3'),ADDR,'']].map(r=>`<li><span class="k">${r[0]}</span><h3>${r[1]}</h3><p>${r[2]}</p></li>`).join('')}</ul>`)+band(`<div class="two"><div><h2>${t('rul')}</h2><ul class="rows">${S.ruls.map(v=>`<li>${x(v)}</li>`).join('')}</ul></div><div><h2>${t('rep')}</h2><p style="margin:14px 0 22px">${t('repd')}</p><a class="btn" href="#engager" data-o="4">${t('rep')}</a></div></div>`,'sage'),
horizon:()=>ban('horizon')+band(`<h2>${t('byy')}</h2>${bars()}<p>${t('cond')}</p><p class="note" style="margin-top:12px">${t('goal')}</p>`)+band(`<h2>${t('big')}</h2>${cells(S.bigs.map(b=>[b[1],b[2],`<bdi>${b[0]}</bdi>`]))}`,'sage'),
programmes:()=>ban('programmes','#17703d')+band(grid(P)+`<p class="note" style="margin-top:28px">${t('goal')}</p>`)+call(),
quartier:()=>ban('quartier','#17703d')+band(`<p class="cite">${t('qw')}</p><h2 class="sp">${t('qv')}</h2>${cells(S.qvs)}`)+band(photos(),'sage')+band(`<h2>${t('qa')}</h2>${grid(P)}<p class="note">${t('goal')}</p><div class="two" style="margin-top:32px"><div class="pan"><h2>${t('qd')}</h2><p style="margin-top:8px">${t('qdd')}</p><p class="nb" style="margin-top:14px">${num(139376)}</p><p>${t('qp')}</p><p class="note">${t('qs')}</p></div><div class="pan"><h2>${t('qi')}</h2><p style="margin:8px 0 18px">${t('qid')}</p><a class="btn" href="#engager" data-o="2">${x(S.opt[2])}</a></div></div>`)+call(),
annonces:()=>{const l=ouvertes();return ban('annonces')+band((l.length?`<ul class="rows">${l.map(a=>`<li><h3>${x(a.t)}</h3><p>${x(a.d)}</p><span class="k">${t('and')} : <bdi>${a.fin.split('-').reverse().join('/')}</bdi></span></li>`).join('')}</ul>`:`<div class="pan vide">${svg('annonces')}<h2>${t('an0')}</h2><p>${t('an0d')}</p></div>`)+`<h2 class="sp">${t('anc')}</h2>${liste(S.ancs)}<p class="warnb">${t('anp')}</p><a class="btn" style="margin-top:22px" href="#engager" data-o="0">${x(S.opt[0])}</a>`)},
protection:()=>ban('protection','#1f6fa8')+band(`<p class="cite">${t('prr')}</p><div class="urg"><h2>${t('pru')}</h2><ul><li><a href="tel:17"><b>17</b>${t('pr1')}</a></li><li><a href="tel:116"><b>116</b>${t('pr2')}</a></li></ul></div><h2 class="sp">${t('prq')}</h2>${liste(S.prs)}`)+band(`<h2>${t('prh')}</h2>${etapes(S.prhs)}${joindre()}`,'sage'),
arnaques:()=>ban('arnaques','#b4511b')+band(`<div class="two"><div class="pan"><h2>${t('arn')}</h2><p class="nb"><bdi>${PAY}</bdi></p><p>${t('arn2')}</p></div><div><h2>${t('arq')}</h2><ul class="rows no">${S.ars.map(v=>`<li>${x(v)}</li>`).join('')}</ul></div></div>`)+band(`<h2>${t('ard')}</h2>${etapes(S.ards)}<h2 class="sp">${t('aro')}</h2>${joindre()}`,'sage'),
actualites:()=>ban('actualites')+band(news())+band(`<h2>${x(V.agenda[0])}</h2><p style="margin:10px 0 20px">${x(V.agenda[1])}</p><a class="btn" href="#agenda">${t('more')}</a>`,'sage'),
agenda:()=>ban('agenda')+band(`<p>${t('agn')}</p>${agenda()}<p class="note">${t('agm')}</p>`),
ressources:()=>ban('ressources')+band(`<div class="two"><div><h2>${t('docs')}</h2><ul class="rows">${S.docl.map(([d,s])=>`<li><h3>${x(d)}</h3><span class="k">${x(S.dst[s])}</span></li>`).join('')}</ul></div><div><h2>${t('med')}</h2><p style="margin-top:14px">${t('medd')}</p></div></div>`)+band(photos(),'sage'),
faq:()=>ban('faq')+band(`<div class="faq">${S.faq.map(([q,a],i)=>`<details${i?'':' open'}><summary>${x(q)}</summary><p>${x(a)}</p></details>`).join('')}</div>`)+call(),
engager:()=>ban('engager')+band(`<div class="two"><ul class="rows">${S.j.map(([h,p])=>`<li><h3>${x(h)}</h3><p>${x(p)}</p></li>`).join('')}</ul>${form()}</div>`)+band(`<h2>${MC.t[L]}</h2><p style="margin-top:10px">${t('mcd')}</p><div class="cards">${model()}</div><p class="note">${t('mcp')}</p><a class="btn" style="margin-top:18px" href="#carte">${t('kb')}</a>`,'sage'),
partenaires:()=>ban('partenaires')+band(cells(S.pw))+band(`<h2>${t('st')}</h2><ol class="steps">${S.sts.map(s=>`<li>${x(s)}</li>`).join('')}</ol><a class="btn" style="margin-top:28px" href="#engager" data-o="2">${x(S.opt[2])}</a>`,'sage'),
international:()=>ban('international','#1f5f8f')+band(`<h2>${t('iw')}</h2>${cells(S.iws)}<h2 class="sp">${t('io')}</h2>${cells(S.ios)}`)+band(`<h2>${t('ip')}</h2><ul class="cells big-c"><li><span>${t('it')}</span><b><bdi>${dakar()}</bdi> (GMT)</b></li><li><span>${t('im')}</span><b>${t('imd')}</b></li><li><span>${t('k3')}</span><b>${mail()}</b></li><li><span>WhatsApp</span><b>${wa()}</b></li></ul><p class="warnb">${t('id')}</p><div class="acts" style="margin-top:22px"><a class="btn" href="#engager" data-o="2">${x(S.opt[2])}</a><a class="btn soft" href="#partenaires">${t('st')}</a></div>`,'sage'),
carte:()=>ban('carte')+band(achat()),
contact:()=>ban('contact')+band(`<ul class="cells big-c"><li><span>${t('k1')}</span><b>${tel()}</b></li><li><span>WhatsApp</span><b>${wa()}</b></li><li><span>${t('k3')}</span><b>${mail()}</b></li><li><span>${t('r3')}</span><b>${ADDR}</b></li></ul><a class="btn" style="margin-top:36px" href="#engager" data-o="3">${t('q0')}</a>`),
mentions:()=>ban('mentions')+band(cells(S.leg)),
plan:()=>ban('plan')+band(`<div class="cells map">${GROUPS.map(g=>`<div><h2>${t(g[0])}</h2>${(g[0]==='g2'?['programmes']:[]).concat(g[2]).map(i=>`<a href="#${i}">${x(V[i][0])}</a>`).join('')}</div>`).join('')}</div>`)};
P.forEach(p=>R[p.id]=()=>ban(p.id)+band(`<div class="two"><div><h2>${t('act')}</h2><ul class="rows">${p.a.map(a=>`<li>${x(a)}</li>`).join('')}</ul></div><div><h2>${t('when')}</h2><p class="big cap">${!p.m?t('all'):p.m.length?p.m.map(i=>MONTHS[L][i]).join(' · ')+' 2027':t('tbw')}</p><h2 class="sp">${t('how')}</h2><p>${x(p.q)}</p></div></div>${p.th?`<h2 class="sp">${t('thm')}</h2>${cells(p.th)}<h2 class="sp">${t('aid')}</h2><ul class="cells big-c tels">${p.aide.map(([n,d])=>`<li><b><a href="tel:${(/^(800|\d{2,3}$)/.test(n)?'':'+221')+n.replace(/ /g,'')}"><bdi>${n}</bdi></a></b><p>${x(d)}</p></li>`).join('')}</ul><p class="note" style="margin-top:12px">${t('aidn')}</p>`:''}${p.m?.length?`<h2 class="sp">${t('mbm')}</h2><ul class="rows">${p.m.map(i=>`<li><time class="cap">${MONTHS[L][i]}</time>${x(MOIS[p.id][i])}</li>`).join('')}</ul>`:''}<div class="acts" style="margin-top:28px"><a class="btn" href="#engager" data-o="0">${t('part')}</a><a class="btn soft" href="#programmes">${t('back')}</a></div><p class="note" style="margin-top:20px">${t(p.n?'goal':'prep')}</p>`)+(p.id==='assainissement'?band(photos(),'sage'):''));

function shut(){ $('full').hidden=$('find').hidden=true;document.body.style.overflow='';$('bm').setAttribute('aria-expanded','false') }
function page(){ $('main').innerHTML=R[view]();document.title=(view==='accueil'?'':x(V[view][0])+' · ')+'ADIB';
  document.querySelectorAll('[data-d]').forEach(a=>a.dataset.d===view||(a.dataset.d==='programmes'&&prog(view))?a.setAttribute('aria-current','page'):a.removeAttribute('aria-current'));
  const ch=document.querySelector('.chips'),on=ch?.querySelector('[aria-pressed=true]');if(on)ch.scrollLeft=on.offsetLeft-ch.offsetLeft-16;
  draw();tour();
  if($('f')){$('fn').value=D.n;$('fs').value=D.s;$('fm').value=D.m}}
function shell(){const r=document.documentElement;r.lang=LANG[L];r.dir=L===2?'rtl':'ltr';
  document.querySelectorAll('[data-s]').forEach(e=>e.textContent=t(e.dataset.s));
  LANG.forEach((_,i)=>$('l-'+i).setAttribute('aria-pressed',i===L));$('bs').setAttribute('aria-label',t('search'));$('q').placeholder=t('sph');$('q').setAttribute('aria-label',t('search'));
  $('top').innerHTML=MAIN.map(([i])=>`<a href="#${i}" data-d="${i}">${i==='engager'?t('nE'):i==='programmes'?t('nP'):x(V[i][0])}</a>`).join('');
  $('full').innerHTML=`<div class="bar"><h2>${t('menu')}</h2><button class="btn soft" id="fc">${t('close')}</button></div><ul class="tuiles act">${MENU.map(([i,c])=>big('#'+i,i,c,x(V[i][0]))).join('')}</ul><h3>${t('also')}</h3><ul class="pil">${rest().filter(i=>!MENU.some(m=>m[0]===i)).map(i=>`<li><a href="#${i}">${x(V[i][0])}</a></li>`).join('')}</ul><a class="btn" style="width:100%;margin-top:22px" href="${waurl()}" target="_blank" rel="noopener">${t('w3')}</a>`;
  $('dock').innerHTML=[['accueil',x(V.accueil[0])],['programmes',t('nP')],['agenda',t('nA')],['engager',t('nE')]].map(([i,n])=>`<a href="#${i}" data-d="${i}">${svg(i)}<span>${n}</span></a>`).join('')+`<button id="bm" aria-expanded="false">${svg('menu')}<span>${t('menu')}</span></button>`;
  $('foot').innerHTML=`<div class="in"><img src="/logo.webp" alt="ADIB" width="72" height="72"><div><p class="mot" lang="wo" dir="ltr">Taxaw ngir soxali banlieue</p><p>${t('full')}</p><p>${MC.nob[L]}</p><p>${tel()} · ${mail()}</p><p class="low"><span>© 2026 ADIB</span><a href="#mentions">${x(V.mentions[0])}</a><a href="#protection">${x(V.protection[0])}</a><a href="#arnaques">${x(V.arnaques[0])}</a><a href="#plan">${x(V.plan[0])}</a><button class="shf" data-sh="accueil">${t('shs')}</button></p></div></div>`;net()}
function net(){if(!$('net'))return;$('net').hidden=navigator.onLine!==false;$('net').textContent=t('off')}
addEventListener('online',net);addEventListener('offline',net);
// Partage : menu du téléphone, sinon WhatsApp
async function share(id){const url='https://adibbanlieue.org/'+(L?LANG[L]+'/':'')+(id==='accueil'?'':'#'+id),title=id==='accueil'?'ADIB, '+t('h1'):'ADIB : '+x(V[id][0]);
  if(navigator.share)try{return await navigator.share({title,text:title,url})}catch(e){if(e.name==='AbortError')return}
  open('https://wa.me/?text='+encodeURIComponent(title+'\n'+url),'_blank','noopener')}
function go(){const h=location.hash.slice(1),k=h.startsWith('recu.');view=k?'carte':R[h]?h:'accueil';clearInterval(tic);recu=null;if(k)open1(h);shut();page();scrollTo(0,0);document.querySelector('h1').focus({preventScroll:true})}
const norm=s=>s.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/’/g,"'"),strip=h=>{const d=new DOMParser().parseFromString(h.replace(/<\/(p|h\d|li|b|a|summary|label|option|span)>/g,' $&'),'text/html');d.querySelectorAll('.crumb,.call').forEach(e=>e.remove());return d.body.textContent.replace(/\s+/g,' ')};
function seek(){const q=norm($('q').value.trim());if(q.length<2){$('res').textContent='';return}
  const hit=Object.keys(R).filter(i=>i!=='accueil'&&i!=='plan').map(i=>[i,norm(x(V[i][0])).includes(q)?2:norm(strip(R[i]())).includes(q)?1:0]).filter(a=>a[1]).sort((a,b)=>b[1]-a[1]);
  $('res').innerHTML=hit.map(([i])=>`<a href="#${i}"><b>${x(V[i][0])}</b>${x(V[i][1])}</a>`).join('')||`<p style="padding:20px 0">${t('none')}</p>`}
function lang(i){L=i;shell();page();try{localStorage.setItem('adib-lang',LANG[i])}catch{}}
const msg=()=>`ADIB : ${x(S.opt[D.s])}\n${D.n.trim()}\n\n${D.m.trim()}`;
document.addEventListener('click',e=>{const b=e.target.closest('button,a');
  if(!b)return;
  if(b.id.startsWith('l-'))return lang(+b.id.slice(2));
  if(b.className==='skip'){e.preventDefault();document.querySelector('h1').focus();return}
  if(b.dataset.y){month=+b.dataset.y;$('an').outerHTML=agenda();document.querySelector(`[data-y="${month}"]`).focus({preventScroll:true});return}
  if(b.dataset.sh)return void share(b.dataset.sh);
  if(b.dataset.m){const c=document.querySelector('.chips').scrollLeft;month=+b.dataset.m;$('pl').outerHTML=planner();document.querySelector('.chips').scrollLeft=c;document.querySelector(`[data-m="${month}"]`).focus({preventScroll:true});return}
  if(b.id==='bm'){shut();$('full').hidden=false;b.setAttribute('aria-expanded','true');document.body.style.overflow='hidden';$('fc').focus();return}
  if(b.id==='fc'){shut();$('bm').focus();return}
  if(b.id==='bs'){shut();$('find').hidden=false;document.body.style.overflow='hidden';$('q').focus();return}
  if(b.id==='fx'){shut();$('bs').focus();return}
  if(b.id==='fw'){if(!$('f').reportValidity())e.preventDefault();else b.href=`https://wa.me/${CONTACT.wa.replace(/\D/g,'')}?text=${encodeURIComponent(msg())}`;return}
  if(b.id==='fkw'){b.href=waurl()+'?text='+encodeURIComponent(`ADIB · Demande de carte de membre\nNom : ${C.n.trim()}\nCommune : ${C.z.trim()}\nPaiement : ${C.r.trim()||(PAY?'à vérifier':'je demande le numéro de paiement')}`);return}
  if(b.id==='ek'){C.s=1;keep();page();return}
  if(b.id==='xk'){C={s:1,n:'',z:'',p:'',r:'',o:'',q:null};try{localStorage.removeItem('adib-carte')}catch{}page();return}
  if(b.id==='gen'){recu.go=1;page();let q=5;tic=setInterval(()=>{if(--q)return $('cd')&&($('cd').textContent=q);clearInterval(tic);recu.ok=1;page()},1000);return}
  if(b.id==='dk'){save();return}
  if(b.dataset.o)D.s=+b.dataset.o;
  if(b.getAttribute('href')===location.hash&&location.hash)go()});
document.addEventListener('keydown',e=>{if(e.key==='Escape'){const a=!$('full').hidden?'bm':!$('find').hidden?'bs':0;shut();a&&$(a).focus()}
  const d=!$('full').hidden?$('full'):!$('find').hidden?$('find'):0;if(e.key==='Tab'&&d){const f=[...d.querySelectorAll('button,a,input,summary')].filter(n=>n.offsetParent),a=e.shiftKey?f[0]:f.at(-1);if(document.activeElement===a){e.preventDefault();(e.shiftKey?f.at(-1):f[0]).focus()}}});
document.addEventListener('input',e=>{if(e.target.id==='q')return seek();if($('f'))D={...D,n:$('fn').value,s:+$('fs').value,m:$('fm').value};if($('cn')&&e.target.closest('#fk')){C.n=$('cn').value;C.z=$('cz').value;keep()}if(e.target.dataset.r){C.q[+e.target.dataset.r]=+e.target.value;frame().then(()=>{$('ci').src=C.p;keep();if(recu?.ok)draw()});return}if(e.target.id==='cr'){C.r=e.target.value;keep()}});
document.addEventListener('change',e=>{if(e.target.id==='cf'&&e.target.files[0])photo(e.target.files[0])});
document.addEventListener('submit',async e=>{e.preventDefault();if(e.target.id==='fk'){if($('gk')){if(!C.p){$('cm').textContent=t('cf0');$('cf').focus();return}C.s=2;keep();page();scrollTo(0,0)}return}if(e.target.id!=='f')return;try{await navigator.clipboard.writeText(msg());$('st').textContent=t('ok')}catch{$('st').textContent=t('ko')}});
addEventListener('hashchange',go);
const start=d=>{if(d?.D)D=d.D;let s;try{s=localStorage.getItem('adib-lang')}catch{}// langue : adresse (/en/…), puis dernier choix, puis langue du téléphone, sinon français
  const nav=(navigator.languages||[]).map(l=>l.slice(0,2).toLowerCase()).find(l=>LANG.includes(l));L=Math.max(0,LANG.indexOf(document.documentElement.dataset.lang||s||nav));const h=location.hash.slice(1),k=h.startsWith('recu.');view=k?'carte':R[h]?h:'accueil';shell();if(k)open1(h);page()};
if('serviceWorker' in navigator&&document.querySelector('link[rel=manifest]'))navigator.serviceWorker.register('/sw.js').catch(()=>{});
const hot=window.claude?.hot;hot?.snapshot?.(()=>({D}));hot?.ready?hot.ready(start):start(hot?.data);
}
