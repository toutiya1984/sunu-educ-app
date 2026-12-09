"""Local document retrieval, no external calls. Text resources only."""
import re
import unicodedata
from collections import Counter

def tokens(text):
    text = unicodedata.normalize("NFKD", text.casefold())
    text = "".join(c for c in text if not unicodedata.combining(c) and c != "ـ")
    return re.findall(r"[^\W_]+", text, flags=re.UNICODE)

def search(query, documents, limit=5):
    """Rank supplied, authorized text records; never certify their provenance."""
    if not isinstance(query, str) or not 1 <= len(query.strip()) <= 2000:
        raise ValueError("Recherche invalide")
    if not isinstance(documents, list) or len(documents)>500:
        raise ValueError("Corpus invalide")
    if not isinstance(limit,int) or not 1<=limit<=20:
        raise ValueError("Limite invalide")
    terms=set(tokens(query))
    results=[]
    for doc in documents:
        if not isinstance(doc,dict):
            continue
        fields=[doc.get(k) for k in ("title","text","source")]
        if not all(isinstance(x,str) and x.strip() for x in fields):
            continue
        title,body,source=fields
        if len(body)>200000 or len(title)>500 or len(source)>2000:
            continue
        words=Counter(tokens(title+" "+body))
        matched=terms.intersection(words)
        if not matched:
            continue
        score=sum(min(words[t],5) for t in matched)+3*len(terms.intersection(tokens(title)))
        passages=[p.strip() for p in re.split(r"\n+|(?<=[.!?؟])\s+",body) if p.strip()]
        best=max(passages,key=lambda p:len(terms.intersection(tokens(p))),default="")
        results.append({"title":title,"source":source,"excerpt":best[:1500],"score":score,"status":"source déclarée, non vérifiée"})
    return sorted(results,key=lambda x:-x["score"])[:limit]
