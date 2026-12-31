// Faux Supabase pour les tests : base en mémoire, échec réseau quand navigator.onLine est faux.
const DB = window.__DB = {
  profiles: [{ id: "u1", nom: "Awa", role: "enseignant", plan: "decouverte" }, { id: "d1", nom: "M. Sarr", role: "directeur", plan: "decouverte" }],
  ecoles: [], cahier_journal: [],
  classes: [{ id: "c1", nom: "CE2 A", niveau: "CE2", eleves: ["Moussa", "Fatou", "Ibrahima"], effectif: 3, auteur: "u1" }],
  appel: [], devoirs: [{ id: "d1", classe_id: "c1", titre: "Dictée 1", sur: 10, jour: "2026-12-01" }], notes: [],
  fiches: [{ id: "f1", titre: "Les fractions", niveau: "CE2", discipline: "Mathématiques", auteur: "u1", statut: "RELU", sections: ["a","b"], updated_at: "2026-12-03" }],
  usage: [], documents: [],
};
const STORE = window.__STORE = {};
const DEFAUTS = { documents: () => ({ owner: "u1", statut: "COMMUNAUTAIRE", created_at: new Date().toISOString() }) };
const CLES = { appel: ["classe_id", "jour"], notes: ["devoir_id", "eleve"] };
const panne = () => ({ data: null, error: { message: "TypeError: Failed to fetch" } });
function builder(t) {
  let op = "select", vals = null, f = [], one = null;
  const b = {
    select() { return b; }, order() { return b; }, limit() { return b; },
    eq(c, v) { f.push((r) => r[c] === v); return b; }, in(c, l) { f.push((r) => l.includes(r[c])); return b; },
    ilike(c, p) { const x = p.replace(/%/g, "").toLowerCase(); f.push((r) => String(r[c]).toLowerCase().includes(x)); return b; },
    gte() { return b; },
    or(expr) { const conds = expr.split(",").map((c) => { const [col, , pat] = c.split("."); return [col, pat.replace(/%/g, "").toLowerCase()]; });
      f.push((r) => conds.some(([col, x]) => String(r[col] ?? "").toLowerCase().includes(x))); return b; }, single() { one = "single"; return b; }, maybeSingle() { one = "maybe"; return b; },
    insert(v) { op = "insert"; vals = v; return b; }, update(v) { op = "update"; vals = v; return b; },
    upsert(v) { op = "upsert"; vals = v; return b; }, delete() { op = "delete"; return b; },
    then(ok, ko) { return Promise.resolve(run()).then(ok, ko); },
  };
  function run() {
    window.__appels = (window.__appels || 0) + 1;
    if (!navigator.onLine) return panne();
    const T = DB[t] ||= [];
    const m = (r) => f.every((g) => g(r));
    if (op === "insert") { const rs = (Array.isArray(vals) ? vals : [vals]).map((v, i) => ({ id: t + Date.now() + "-" + i, ...(DEFAUTS[t]?.() || {}), ...v })); T.push(...rs); return { data: one ? rs[0] : rs, error: null }; }
    if (op === "update") { T.filter(m).forEach((r) => Object.assign(r, vals)); return { data: null, error: null }; }
    if (op === "delete") { DB[t] = T.filter((r) => !m(r)); return { data: null, error: null }; }
    if (op === "upsert") { const k = CLES[t] || ["id"]; const i = T.findIndex((r) => k.every((c) => r[c] === vals[c])); if (i >= 0) Object.assign(T[i], vals); else T.push({ ...vals }); return { data: null, error: null }; }
    const res = T.filter(m);
    if (one === "single") return res[0] ? { data: res[0], error: null } : { data: null, error: { message: "not found" } };
    if (one === "maybe") return { data: res[0] || null, error: null };
    return { data: res, error: null };
  }
  return b;
}
// Fonctions SQL de la Vue Directeur (mêmes règles que supabase/migrations/20261206_directeur.sql, en plus simple).
const UID = () => localStorage.getItem("mock-uid") || "u1";
const refus = (m) => ({ data: null, error: { message: m, code: "P0001" } });
const moi = () => DB.profiles.find((p) => p.id === UID());
const ecoleDirigee = () => moi()?.role === "directeur" ? DB.ecoles.find((e) => e.directeur === UID()) : null;
const classesEcole = (e) => DB.classes.filter((c) => DB.profiles.some((p) => p.id === (c.owner || c.auteur) && p.ecole_id === e.id));
const RPC = {
  creer_ecole({ p_nom, p_ief }) { if (moi()?.role !== "directeur") return refus("reserve_directeur"); let e = DB.ecoles.find((x) => x.directeur === UID());
    if (!e) DB.ecoles.push(e = { id: "e" + Date.now(), code: "K7PX3M", directeur: UID() }); Object.assign(e, { nom: p_nom, ief: p_ief || "" }); return { data: { id: e.id, nom: e.nom, ief: e.ief, code: e.code }, error: null }; },
  nouveau_code_ecole() { const e = ecoleDirigee(); if (!e) return refus("reserve_directeur"); e.code = "Q4RT8W"; return { data: e.code, error: null }; },
  rejoindre_ecole({ p_code }) { if (moi()?.role !== "enseignant") return refus("reserve_enseignant"); const e = DB.ecoles.find((x) => x.code === String(p_code).replace(/\s/g, "").toUpperCase());
    if (!e) return refus("code_inconnu"); Object.assign(moi(), { ecole_id: e.id, ecole: e.nom }); return { data: { id: e.id, nom: e.nom }, error: null }; },
  quitter_ecole() { moi().ecole_id = null; return { data: null, error: null }; },
  retirer_enseignant({ p_id }) { const e = ecoleDirigee(); if (!e) return refus("reserve_directeur"); DB.profiles.filter((p) => p.id === p_id && p.ecole_id === e.id).forEach((p) => { p.ecole_id = null; }); return { data: null, error: null }; },
  tableau_ecole({ p_debut, p_fin }) {
    const e = ecoleDirigee(); if (!e) return refus("reserve_directeur");
    const dans = (j) => j >= p_debut && j <= p_fin;
    const enseignants = DB.profiles.filter((p) => p.ecole_id === e.id).map((p) => ({ id: p.id, nom: p.nom, classes: DB.classes.filter((c) => (c.owner || c.auteur) === p.id).map((c) => {
      const ap = DB.appel.filter((a) => a.classe_id === c.id && dans(a.jour)), cj = DB.cahier_journal.filter((x) => x.classe_id === c.id && dans(x.jour));
      const dv = DB.devoirs.filter((d) => d.classe_id === c.id && dans(d.jour)), ns = DB.notes.filter((n) => dv.some((d) => d.id === n.devoir_id));
      const moy = ns.length ? Math.round(10 * ns.reduce((s, n) => s + n.valeur / dv.find((d) => d.id === n.devoir_id).sur * 20, 0) / ns.length) / 10 : null;
      return { id: c.id, nom: c.nom, niveau: c.niveau, effectif: c.eleves.length, appels: ap.length, absences: ap.reduce((s, a) => s + a.absents.length, 0), retards: ap.reduce((s, a) => s + (a.retards || []).length, 0),
        seances: cj.length, seances_faites: cj.filter((x) => x.fait).length, seances_visees: cj.filter((x) => x.vise_le).length, derniere_seance: cj.map((x) => x.jour).sort().pop() || null,
        disciplines: [...new Set(cj.map((x) => x.discipline).filter(Boolean))], devoirs: dv.filter((d) => (d.type || "devoir") === "devoir").length, compositions: dv.filter((d) => d.type === "composition").length, moyenne: moy };
    }) }));
    return { data: { ecole: { id: e.id, nom: e.nom, ief: e.ief, code: e.code }, debut: p_debut, fin: p_fin, enseignants }, error: null };
  },
  cahier_ecole({ p_classe, p_debut, p_fin }) { const e = ecoleDirigee(); if (!e) return refus("reserve_directeur"); if (!classesEcole(e).some((c) => c.id === p_classe)) return refus("hors_ecole");
    return { data: DB.cahier_journal.filter((x) => x.classe_id === p_classe && x.jour >= p_debut && x.jour <= p_fin).map(({ id, jour, heure, discipline, titre, contenu, fait, vise_le, observation }) => ({ id, jour, heure, discipline, titre, contenu, fait, vise_le: vise_le || null, observation: observation || "" })), error: null }; },
  viser_cahier({ p_ids, p_observation }) { const e = ecoleDirigee(); if (!e) return refus("reserve_directeur"); const ids = classesEcole(e).map((c) => c.id);
    const l = DB.cahier_journal.filter((x) => p_ids.includes(x.id) && ids.includes(x.classe_id)); l.forEach((x) => Object.assign(x, { vise_le: new Date().toISOString(), observation: p_observation || "" })); return { data: l.length, error: null }; },
};
export function createClient() {
  const session = { user: { id: UID() } };
  return {
    auth: { onAuthStateChange(cb) { setTimeout(() => cb("INITIAL_SESSION", session), 0); return { data: {} }; }, signOut: async () => ({}) },
    from: builder,
    rpc: async (nom, args) => { window.__appels = (window.__appels || 0) + 1; if (!navigator.onLine) return panne(); return RPC[nom] ? RPC[nom](args || {}) : refus("fonction inconnue"); },
    functions: { invoke: async (nom, { body }) => {
      window.__ia = [...(window.__ia || []), body];
      if (nom === "ia" && body.action === "document") { const d = DB.documents.find((x) => x.id === body.id); d.texte = "Texte lu : les fractions et les décimaux"; return { data: { ok: true, texte: d.texte }, error: null }; }
      if (nom === "ia" && body.action === "assistant") {
        const docs = (body.documents?.length ? DB.documents.filter((d) => body.documents.includes(d.id)) : DB.documents.filter((d) => (d.texte || "").includes("fractions"))).slice(0, 4);
        return { data: { ok: true, texte: "Voici une séance sur les fractions, d’après votre guide [1].", sources: docs.map((d, i) => ({ n: i + 1, id: d.id, titre: d.titre, statut: d.statut })), reste: 10 }, error: null };
      }
      return { data: null, error: { context: { json: async () => ({ erreur: "echec_ia" }) } } };
    } },
    storage: { from: () => ({
      upload: async (p, blob, o) => { if (!navigator.onLine) return { error: { message: "Failed to fetch" } }; STORE[p] = { type: o.contentType, taille: blob.size }; return { data: { path: p }, error: null }; },
      createSignedUrls: async (ps) => ({ data: ps.map((p) => ({ path: p, signedUrl: "https://sunu.test/icon-192.png?f=" + encodeURIComponent(p) })), error: null }),
      remove: async (ps) => { ps.forEach((p) => delete STORE[p]); return { data: null, error: null }; },
    }) },
  };
}
