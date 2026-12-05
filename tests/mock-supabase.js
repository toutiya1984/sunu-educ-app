// Faux Supabase pour les tests : base en mémoire, échec réseau quand navigator.onLine est faux.
const DB = window.__DB = {
  profiles: [{ id: "u1", nom: "Awa", role: "enseignant", plan: "decouverte" }],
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
export function createClient() {
  const session = { user: { id: "u1" } };
  return {
    auth: { onAuthStateChange(cb) { setTimeout(() => cb("INITIAL_SESSION", session), 0); return { data: {} }; }, signOut: async () => ({}) },
    from: builder,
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
