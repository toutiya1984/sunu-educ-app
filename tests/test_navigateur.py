import sys, pathlib
from playwright.sync_api import sync_playwright
ICI = pathlib.Path(__file__).resolve().parent
APP = ICI.parent; MOCK = (ICI / "mock-supabase.js").read_text()
types = {".html": "text/html", ".js": "text/javascript", ".png": "image/png", ".svg": "image/svg+xml", ".webmanifest": "application/manifest+json"}
def route(r):
    u = r.request.url
    if "cdn.jsdelivr.net" in u: return r.fulfill(body=MOCK, content_type="text/javascript", headers={"access-control-allow-origin": "*"})
    if u.startswith("https://sunu.test/"):
        p = APP / (u.split("sunu.test/")[1].split("#")[0].split("?")[0] or "index.html")
        return r.fulfill(body=p.read_bytes(), content_type=types.get(p.suffix, "text/plain")) if p.exists() else r.fulfill(status=404)
    r.abort()
ok = True
def check(c, msg):
    global ok; print(("OK   " if c else "ÉCHEC ") + msg); ok &= bool(c)
with sync_playwright() as p:
    b = p.chromium.launch(); ctx = b.new_context(viewport={"width": 390, "height": 844}, service_workers="block")
    ctx.route("**/*", route); pg = ctx.new_page()
    errs = []; pg.on("pageerror", lambda e: errs.append(str(e)))
    pg.goto("https://sunu.test/#/accueil"); pg.wait_for_selector("text=Aujourd’hui"); pg.wait_for_selector("a.ligne >> text=CE2 A")
    check(pg.locator("text=Les fractions").count() == 1, "Accueil : dernières fiches affichées")
    pg.screenshot(path="/tmp/accueil.png", full_page=True)
    pg.click("text=Préparer une leçon"); pg.wait_for_selector("h1:has-text('Préparer une leçon')"); check(True, "Créer : formulaire en 1 touche")
    pg.goto("https://sunu.test/#/accueil"); pg.fill("#qa", "fract"); pg.press("#qa", "Enter"); pg.wait_for_selector("h1:has-text('Fiches')")
    pg.wait_for_selector("a.panel >> text=Les fractions"); check(pg.input_value("#q") == "fract", "Recherche depuis l’accueil")
    pg.goto("https://sunu.test/#/classe/c1"); pg.wait_for_selector("text=Appel du jour")
    ctx.set_offline(True); pg.wait_for_timeout(200)
    check(pg.is_visible("#hors") and "Hors ligne" in pg.inner_text("#hors"), "Badge hors connexion")
    pg.click(".absents button:has-text('Moussa')"); pg.wait_for_timeout(200)
    pg.fill("input[aria-label='Dictée 1 — Fatou']", "7"); pg.press("input[aria-label='Dictée 1 — Fatou']", "Tab"); pg.wait_for_timeout(300)
    check("2 en attente" in pg.inner_text("#hors"), "2 modifications en attente : " + pg.inner_text("#hors"))
    pg.evaluate("location.hash='#/accueil'"); pg.wait_for_selector("text=Aujourd’hui"); pg.wait_for_selector("a.ligne >> text=CE2 A")
    check(True, "Accueil hors connexion depuis la copie locale")
    pg.evaluate("location.hash='#/classe/c1'"); pg.wait_for_selector("text=Appel du jour")
    check(pg.get_attribute(".absents button:has-text('Moussa')", "aria-pressed") == "true", "Absence gardée hors connexion")
    check(pg.input_value("input[aria-label='Dictée 1 — Fatou']") == "7", "Note gardée hors connexion")
    pg.screenshot(path="/tmp/hors-connexion.png", full_page=True)
    check(pg.evaluate("__DB.appel.length") == 0, "Rien envoyé tant qu’on est hors connexion")
    ctx.set_offline(False); pg.wait_for_timeout(800)
    check(pg.evaluate("JSON.stringify(__DB.appel.map(a=>a.absents))") == '[["Moussa"]]', "Appel synchronisé au retour du réseau")
    check(pg.evaluate("__DB.notes.length===1 && __DB.notes[0].valeur===7"), "Note synchronisée au retour du réseau")
    check(pg.is_hidden("#hors"), "Badge disparu après envoi")
    pg.evaluate("location.hash='#/fiche/f1'"); pg.wait_for_selector("text=J’ai relu"); check(True, "Fiche s’ouvre")
    check(not errs, "Aucune erreur JavaScript " + str(errs))
    b.close()
print("TOUT EST BON" if ok else "DES TESTS ÉCHOUENT"); sys.exit(0 if ok else 1)
