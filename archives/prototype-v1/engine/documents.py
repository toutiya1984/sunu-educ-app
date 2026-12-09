"""Recherche documentaire locale, sans dépendance ni appel payant."""
import re, unicodedata
from pathlib import Path
import json

def tokens(text):
    text = unicodedata.normalize("NFKD", text.casefold())
    text = "".join(c for c in text if not unicodedata.combining(c))
    return set(re.findall(r"[^\W_]+", text, re.UNICODE))

def search(query, records, limit=5):
    words = tokens(query)
    if not words:
        return []
    ranked = []
    for record in records:
        if not isinstance(record, dict):
            continue
        fields = ("title", "source", "text")
        if not all(isinstance(record.get(k), str) and record[k].strip() for k in fields):
            continue
        title = tokens(record["title"])
        for offset in range(0, min(len(record["text"]), 100000), 1000):
            passage = record["text"][offset:offset+1200]
            matches = words & tokens(passage)
            if matches:
                score = len(matches)*2 + len(words & title)
                ranked.append((score, {"title":record["title"],"source":record["source"],"excerpt":passage,"offset":offset,"status":"unverified"}))
    ranked.sort(key=lambda pair: pair[0], reverse=True)
    return [item for _,item in ranked[:max(0,min(limit,10))]]

def load_catalog(path=None):
    path = Path(path) if path else Path(__file__).with_name("catalog.json")
    if not path.exists():
        return []
    if path.stat().st_size > 2000000:
        raise ValueError("Catalogue trop volumineux")
    records = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(records,list) or len(records)>500:
        raise ValueError("Catalogue invalide")
    return records

def search_curriculum(query, records, universe, level, discipline, limit=5):
    """Exact scope only; catalog declarations are not proof of official status."""
    if not all(isinstance(x,str) and x.strip() for x in (query,universe,level,discipline)):
        raise ValueError("Périmètre pédagogique obligatoire")
    def norm(x):
        return unicodedata.normalize("NFC",x.strip()).casefold()
    scope = {"universe":universe,"level":level,"discipline":discipline}
    eligible = []
    for record in records:
        if not isinstance(record,dict):
            continue
        if not all(isinstance(record.get(k),str) and norm(record[k])==norm(v) for k,v in scope.items()):
            continue
        if not all(isinstance(record.get(k),str) and record[k].strip() for k in ("authority","version","rights","source")):
            continue
        if record["rights"] not in ("public_domain","licensed_for_reuse","permission_granted"):
            continue
        eligible.append(record)
    return search(query,eligible,limit)
