"""Local text extraction; no network, no persistent storage."""
import io, zipfile
from pathlib import PurePath

def extract(filename, raw):
    if not isinstance(raw,bytes) or not 0<len(raw)<=5*1024*1024:
        raise ValueError("Fichier vide ou supérieur à 5 Mo")
    ext=PurePath(filename).suffix.lower()
    if ext==".txt":
        text=raw.decode("utf-8-sig")
    elif ext==".pdf":
        if not raw.startswith(b"%PDF-"): raise ValueError("PDF invalide")
        from pypdf import PdfReader
        reader=PdfReader(io.BytesIO(raw))
        if reader.is_encrypted or len(reader.pages)>100: raise ValueError("PDF chiffré ou trop long")
        parts=[]
        size=0
        for page in reader.pages:
            part=page.extract_text() or ""
            size+=len(part)
            if size>200000: raise ValueError("Texte trop long")
            parts.append(part)
        text="\n".join(parts)
    elif ext==".docx":
        with zipfile.ZipFile(io.BytesIO(raw)) as z:
            entries=z.infolist()
            if len(entries)>1000 or sum(x.file_size for x in entries)>20*1024*1024 or "word/document.xml" not in z.namelist():
                raise ValueError("Archive Word invalide ou trop volumineuse")
        from docx import Document
        doc=Document(io.BytesIO(raw))
        text="\n".join(p.text for p in doc.paragraphs)
    else: raise ValueError("Formats acceptés : TXT, PDF, DOCX")
    if not text.strip(): raise ValueError("Aucun texte extractible ; OCR non disponible")
    if len(text)>200000: raise ValueError("Texte trop long")
    return text
