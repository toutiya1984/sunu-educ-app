// Lecture sans connexion : le réseau d'abord, la copie enregistrée ensuite. Rien n'est envoyé ailleurs.
const C='adib-10',A=['/','/en/','/ar/','/wo/','/content.js','/carte.js','/dessin.js','/sceau.js','/logo-carte.webp','/carte-recto.webp','/carte-verso.webp','/app.js','/carte.css','/logo.webp','/favicon.png','/icone-180.png','/manifest.json'];
self.addEventListener('install',e=>e.waitUntil(caches.open(C).then(c=>c.addAll(A.map(u=>new Request(u,{cache:'reload'})))).then(()=>self.skipWaiting())));
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(n=>n!==C).map(n=>caches.delete(n)))).then(()=>self.clients.claim())));
self.addEventListener('fetch',e=>{const u=new URL(e.request.url);if(e.request.method!=='GET'||u.origin!==location.origin||!(A.includes(u.pathname)||u.pathname.startsWith('/photo-')))return;
  e.respondWith((async()=>{const c=await caches.open(C),old=await c.match(u.pathname);
    const net=fetch(e.request).then(r=>{if(r.ok&&!r.redirected)e.waitUntil(c.put(u.pathname,r.clone()));return r});
    if(!old)return net;
    try{const r=await Promise.race([net,new Promise((_,n)=>setTimeout(n,5000))]);return r&&r.ok?r:old}catch{return old}})())});
