// Carte de membre ADIB, dessinée d'après le modèle du président (recto et verso, 984 × 622, doublé pour l'impression)
const CW=984,CH=622,NAVY='#12324d',VERT='#1c5f3b',CLAIR='#82ab3c',GRIS='#5f7a6c',TRAIT='#b1c9b8';
function carte(cv,face,d={},im={}){cv.width=CW*2;cv.height=CH*2;const g=cv.getContext('2d');g.scale(2,2);
  const F=(p,w=600)=>g.font=`${w} ${p}px Inter,Cairo,Arial,sans-serif`,T=(s,x,y,p,c,w,a='left',max)=>{g.textAlign=a;g.fillStyle=c;let z=p;F(z,w);while(max&&z>11&&g.measureText(s).width>max)F(--z,w);g.fillText(s,x,y)};
  const R=(x,y,w,h,c)=>{g.fillStyle=c;g.fillRect(x,y,w,h)},L=(x,y,X)=>R(x,y,X-x,2.5,TRAIT),B=(x,y,w,h,r,c)=>{g.beginPath();g.roundRect(x,y,w,h,r);if(c){g.fillStyle=c;g.fill()}g.strokeStyle=TRAIT;g.lineWidth=2;g.stroke()},Q=(p,c)=>{g.fillStyle=c;g.beginPath();p.forEach(([a,b],i)=>i?g.lineTo(a,b):g.moveTo(a,b));g.fill()};
  g.direction='ltr';R(0,0,CW,CH,'#fff');
  if(face==='r'){
    if(im.logo)g.drawImage(im.logo,40,37,166,166);
    ['ASSOCIATION POUR LE','DÉVELOPPEMENT INTÉGRAL','DE LA BANLIEUE'].forEach((s,i)=>T(s,234,75+i*42,27,NAVY));T('CARTE DE MEMBRE',233,219,50,VERT,700);
    [CLAIR,VERT,NAVY].forEach((c,i)=>R(910,46+i*23.5,43,11,c));L(44,242,943);
    if(im.photo){g.save();g.beginPath();g.roundRect(45,267,203,238,12);g.clip();g.drawImage(im.photo,45,267,203,238);g.restore();B(45,267,203,238,12)}
    else{B(45,267,203,238,12,'#f6f9f6');g.lineWidth=3;g.beginPath();g.arc(146,343,25,0,7);g.stroke();g.beginPath();g.moveTo(101,415);g.bezierCurveTo(101,374,192,374,192,415);g.stroke();T('PHOTO',146,462,24,GRIS,600,'center')}
    [['PRÉNOM(S) ET NOM',292,286,940,d.n],['N° DE MEMBRE',292,375,595,d.i],['SECTION / COMMUNE',623,375,940,d.z],['FONCTION / QUALITÉ',292,461,940,d.f]].forEach(([l,x,y,X,v],i)=>{T(l,x,y,21,GRIS);const b=i?y+(i===3?57:61):349;L(x,b,X);v&&T(v,x,b-9,i?27:33,NAVY,700,'left',X-x)});
    R(0,548,CW,74,VERT);Q([[772,548],[CW,548],[CW,622],[710,622]],NAVY);Q([[772,548],[795,548],[733,622],[709,622]],CLAIR);T('TAXAW NGIR SOXALI BANLIEUE',46,598,28,'#fff');
  }else{
    R(0,0,CW,140,NAVY);Q([[716,0],[CW,0],[CW,140],[623,140]],VERT);Q([[716,0],[738,0],[646,140],[623,140]],CLAIR);T('ADIB',47,62,52,'#fff');T('CARTE DE MEMBRE',47,110,27,'#fff');
    T('Carte associative délivrée après',47,176,25,NAVY,400);T('validation de l’adhésion.',47,208,25,NAVY,400);T('Récépissé n° 00343/GRD/BAG',47,249,25,NAVY,700);T('du 09/12/2025',47,281,25,NAVY,400);
    T('DATE D’ADHÉSION',47,325,21,GRIS);T('VALABLE JUSQU’AU',337,325,21,GRIS);L(47,380,300);L(337,380,585);d.d&&T(d.d,47,370,26,NAVY,700);d.v&&T(d.v,337,370,26,NAVY,700);
    T('SIGNATURE DU PRÉSIDENT',47,418,21,GRIS);B(47,434,539,88,10);T('CACHET ADIB',777,175,21,GRIS,600,'center');B(614,189,326,333,10);
    if(im.sg)g.drawImage(im.sg,240,437,152,81);if(im.st)g.drawImage(im.st,624,202,306,306);
    R(0,537,CW,85,'#f1f5ef');L(0,536,CW);T('Diamaguène Sicap Mbao · Pikine · Dakar',47,573,25,VERT,700);T('Ne constitue pas une pièce d’identité officielle.',47,604,21,GRIS,400);T('Carte associative',939,573,25,NAVY,700,'right');
  }
  if(d.w){g.save();g.translate(CW/2,CH/2);g.rotate(-.3);g.globalAlpha=.2;T(d.w,0,30,d.w.length>10?92:120,'#b23a2e',800,'center');g.restore()}}
const b64u=s=>Uint8Array.from(atob(s.replace(/-/g,'+').replace(/_/g,'/')),c=>c.charCodeAt(0));
