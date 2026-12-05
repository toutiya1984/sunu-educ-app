"""Extrait la distribution annuelle (franco-arabe, CI à CM2) du document Word converti en HTML.
Gère les cellules fusionnées (colspan et rowspan)."""
import json, re, sys
from html.parser import HTMLParser

class Tables(HTMLParser):
    def __init__(self):
        super().__init__(); self.tables = []; self.row = None; self.cell = None
    def handle_starttag(self, tag, a):
        a = dict(a)
        if tag == "table": self.tables.append([])
        elif tag == "tr": self.row = []
        elif tag in ("td", "th"): self.cell = []; self.span = (int(a.get("colspan") or 1), int(a.get("rowspan") or 1))
        elif tag == "br" and self.cell is not None: self.cell.append(" ")
    def handle_endtag(self, tag):
        if tag in ("td", "th") and self.cell is not None:
            self.row.append((re.sub(r"\s+", " ", "".join(self.cell)).strip(), *self.span)); self.cell = None
        elif tag == "tr" and self.row is not None:
            if self.tables: self.tables[-1].append(self.row)
            self.row = None
    def handle_data(self, d):
        if self.cell is not None: self.cell.append(d)

def grille(lignes):
    """Reconstitue la grille complète en recopiant les cellules fusionnées."""
    g, attente = [], {}  # attente[(ligne, colonne)] = texte venant d'un rowspan
    for i, ligne in enumerate(lignes):
        r, c, cellules = [], 0, list(ligne)
        while cellules or (i, c) in attente:
            if (i, c) in attente: r.append(attente.pop((i, c))); c += 1; continue
            texte, cs, rs = cellules.pop(0)
            for k in range(cs):
                r.append(texte)
                for j in range(1, rs): attente[(i + j, c + k)] = texte
            c += cs
        g.append(r)
    return g

p = Tables(); p.feed(open(sys.argv[1], encoding="utf-8", errors="replace").read())
tables = [grille(t) for t in p.tables if t and t[0] and "الشّهور" in t[0][0][0]]
# Le document ne nomme pas les classes : chaque tableau est reconnu par la première sourate étudiée
# (progression du Juz' 'Amma), ce que confirment la Sîra (CM1 : Hégire à la prise de La Mecque ; CM2 : Hunayn au décès du Prophète)
# et les distributions mensuelles de l'IA de Dakar (mai 2018 : CI sourate An-Nasr, CP Al-Fil puis Al-Humaza).
REPERES = {"الفاتحة": "CI", "الكافرون": "CP", "العصر": "CE1", "القدر": "CE2", "الشّمس": "CM1", "الطّارق": "CM2"}
def niveau_de(t):
    coran = " ".join(next(l for l in t if l[0].startswith("القرءان"))[1:])
    trouves = [n for s, n in REPERES.items() if s in coran]
    assert len(trouves) == 1, (trouves, coran[:80]); return trouves[0]
NIVEAUX = [niveau_de(t) for t in tables]
assert sorted(NIVEAUX) == sorted(REPERES.values()), NIVEAUX
MOIS = {"أكتوبر": 10, "نوفمبر": 11, "ديسمبر": 12, "يناير": 1, "فبراير": 2, "مارس": 3, "أبريل": 4, "مايو": 5, "يونيو": 6}
NOMS = {"القرءان الكريم": "القرآن الكريم", "الأناشيد": "الأناشيد والمحفوظات", "الخطّ": "الخط", "القراءة والتّعبير": "القراءة والتعبير"}
sortie = []
for niv, t in zip(NIVEAUX, tables):
    entete = t[0][1:]
    for ligne in t[1:]:
        matiere = NOMS.get(ligne[0].strip(), ligne[0].strip())
        if not matiere: continue
        for k, (m, contenu) in enumerate(zip(entete, ligne[1:])):
            contenu = re.sub(r"\s+", " ", contenu.replace("\\-", "-")).strip(" -")
            contenu = re.sub(r"[ـ]+", "", contenu)  # tatweel décoratif
            if not contenu: continue
            sortie.append({"cycle": "elementaire", "univers": "franco-arabe", "niveau": niv, "discipline": matiere,
                           "mois": MOIS[m.strip()], "ordre": k + 1, "axe": "", "contenu": contenu, "objectif": ""})
json.dump(sortie, open(sys.argv[2], "w", encoding="utf-8"), ensure_ascii=False, indent=0)
print(len(sortie), "entrées ;", {n: sum(1 for x in sortie if x["niveau"] == n) for n in NIVEAUX})
print(sorted({x["discipline"] for x in sortie}))
