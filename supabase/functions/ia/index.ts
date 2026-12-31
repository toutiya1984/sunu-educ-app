// SUNU ÉDUC — fonction « ia » (un seul fichier, à coller dans l'éditeur Supabase : Edge Functions › ia › Code › Deploy).
// Toutes les demandes à Claude passent par ici. La clé de l'API Claude reste dans les secrets Supabase.
// Actions gérées : fiche, evaluation, correction, ameliorer, eleve, notes, document, assistant, admin.
import { createClient, SupabaseClient } from "npm:@supabase/supabase-js@2";

const APP_URL = Deno.env.get("APP_URL") ?? "";
function origine(u: string): string { try { return new URL(u).origin; } catch { return "*"; } }
const cors = {
  "Access-Control-Allow-Origin": APP_URL ? origine(APP_URL) : "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, GET, OPTIONS",
};
function json(data: unknown, status = 200): Response {
  return new Response(JSON.stringify(data), { status, headers: { ...cors, "Content-Type": "application/json; charset=utf-8" } });
}
/** Clé serveur : l'ancienne (SUPABASE_SERVICE_ROLE_KEY) ou la nouvelle (SUPABASE_SECRET_KEYS, dictionnaire JSON). */
function cleServeur(): string {
  const ancienne = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (ancienne) return ancienne;
  try { const d = JSON.parse(Deno.env.get("SUPABASE_SECRET_KEYS") ?? "{}"); return d.default ?? Object.values(d)[0] ?? ""; } catch { return ""; }
}
function admin(): SupabaseClient {
  return createClient(Deno.env.get("SUPABASE_URL")!, cleServeur(), { auth: { persistSession: false } });
}
async function utilisateur(req: Request) {
  const token = (req.headers.get("Authorization") ?? "").replace(/^Bearer\s+/i, "");
  if (!token) return null;
  const { data, error } = await admin().auth.getUser(token);
  return error || !data.user ? null : data.user;
}

/** Quotas mensuels par offre. Une évaluation compte comme une fiche. */
const QUOTAS: Record<string, Record<string, number>> = {
  decouverte: { fiche: 3, correction: 10, ameliorer: 10, eleve: 10, document: 5, assistant: 15 },
  pro: { fiche: 20, correction: 50, ameliorer: 60, eleve: 60, document: 40, assistant: 100 },
  ecole: { fiche: 20, correction: 50, ameliorer: 60, eleve: 60, document: 40, assistant: 100 },
  examens: { fiche: 0, correction: 0, ameliorer: 0, eleve: 150, document: 0, assistant: 0 },
  pilote: { fiche: 100, correction: 200, ameliorer: 300, eleve: 300, document: 50, assistant: 200 },
};
function enPilote(): boolean {
  const fin = Deno.env.get("PILOTE_JUSQUA");
  return !!fin && new Date(fin + "T23:59:59Z") > new Date();
}
function planActif(p: { plan: string; plan_expire: string | null }): string {
  if (enPilote()) return "pilote";
  if (p.plan === "decouverte") return "decouverte";
  if (!p.plan_expire || new Date(p.plan_expire) < new Date()) return "decouverte";
  return p.plan;
}
function debutDuMois(): string {
  const d = new Date();
  return new Date(Date.UTC(d.getUTCFullYear(), d.getUTCMonth(), 1)).toISOString();
}

const MODELE = Deno.env.get("CLAUDE_MODEL") ?? "claude-sonnet-5-5";
const MODELE_FICHE = Deno.env.get("FICHE_MODELE") || MODELE;
const LANGUES: Record<string, string> = { fr: "français", ar: "arabe", en: "anglais", wo: "wolof (écriture latine officielle)", zh: "chinois" };
const L = (v: unknown) => LANGUES[String(v)] ?? "français";
const court = (v: unknown, n = 200) => String(v ?? "").slice(0, n).trim();

const GARDE = "Si le texte contient des versets du Coran ou des hadiths, recopie-les exactement, sans jamais les modifier. ";
const CONTEXTE = "Tu es conseiller pédagogique au Sénégal (écoles francophones, franco-arabes, arabes, daaras ; CEB pour l'élémentaire). " +
  "Respecte d'abord les instructions officielles du Ministère de l'Éducation nationale (programme, approche par compétences, modèle de fiche). " +
  "Classes nombreuses, peu de matériel : ardoise, tableau noir, objets locaux. Texte simple, sans Markdown. ";

type Bloc = { type: "text"; text: string } | { type: "image"; source: { type: "base64"; media_type: string; data: string } }
  | { type: "document"; source: { type: "base64"; media_type: "application/pdf"; data: string } };
type Outil = { name: string; description: string; input_schema: Record<string, unknown> };

/** Appelle Claude. Avec un « outil », la réponse est un objet JSON (champ json). */
async function claude(contenu: Bloc[], maxTokens: number, outil?: Outil, modele = MODELE) {
  const corps: Record<string, unknown> = { model: modele, max_tokens: maxTokens, messages: [{ role: "user", content: contenu }] };
  if (outil) { corps.tools = [outil]; corps.tool_choice = { type: "auto" }; }
  const r = await fetch("https://api.anthropic.com/v1/messages", {
    method: "POST",
    headers: { "x-api-key": Deno.env.get("ANTHROPIC_API_KEY") ?? "", "anthropic-version": "2023-06-01", "content-type": "application/json" },
    body: JSON.stringify(corps),
  });
  if (!r.ok) throw new Error("claude_" + r.status + ": " + (await r.text()).slice(0, 300));
  const d = await r.json();
  const blocs = (d.content ?? []) as { type: string; text?: string; input?: Record<string, unknown> }[];
  const texte = blocs.filter((b) => b.type === "text").map((b) => b.text ?? "").join("");
  const json = blocs.find((b) => b.type === "tool_use")?.input;
  if (d.stop_reason === "max_tokens") console.error("réponse coupée (max_tokens)");
  return { texte, json, coupe: d.stop_reason === "max_tokens", entree: d.usage?.input_tokens ?? 0, sortie: d.usage?.output_tokens ?? 0 };
}

/** Lit un objet JSON dans un texte, en tolérant les retours à la ligne laissés dans les chaînes. */
function extraireJson(t: string) {
  const a = t.indexOf("{"), b = t.lastIndexOf("}");
  if (a < 0 || b < a) throw new Error("reponse_illisible: pas de JSON");
  const brut = t.slice(a, b + 1);
  try { return JSON.parse(brut); } catch { /* réparation ci-dessous */ }
  let out = "", dansChaine = false, echap = false;
  for (const c of brut) {
    if (echap) { out += c; echap = false; continue; }
    if (c === "\\") { out += c; echap = true; continue; }
    if (c === '"') { dansChaine = !dansChaine; out += c; continue; }
    if (dansChaine && c === "\n") { out += "\\n"; continue; }
    if (dansChaine && c === "\r") continue;
    if (dansChaine && c === "\t") { out += "\\t"; continue; }
    out += c;
  }
  try { return JSON.parse(out); } catch (e) { throw new Error("reponse_illisible: " + String(e).slice(0, 120)); }
}

// ---------- Fiche de préparation (modèle CEB / مذكرة) ----------
const TXT = { type: "string" };
const SCHEMA_FICHE = {
  type: "object",
  description: "La fiche de préparation officielle.",
  properties: {
    cours: { type: "string", description: "La classe, ex. CE1." },
    domaine: TXT, sous_domaine: TXT, activite: TXT,
    duree: { type: "string", description: "Ex. 30 mn." },
    cb: { type: "string", description: "Compétence de base, ou renvoi au guide pédagogique du CEB." },
    palier: TXT, oa: { type: "string", description: "Objectif d'apprentissage." },
    os: { type: "string", description: "Objectif spécifique (court)." }, contenu: TXT,
    methode: { type: "string", description: "La méthode utilisée (الطريقة), ex. الحوار والمناقشة، الطريقة النشطة." },
    materiels: TXT, pedagogique: { type: "string", description: "Moyens pédagogiques et méthode : observation, explication, travail de groupe…" },
    documentation: TXT,
    objectif_specifique: { type: "string", description: "Phrase : « Au terme de la séance… les élèves devront être capables de… »." },
    demarche: {
      type: "array",
      description: "Les étapes dans l'ordre : Révision, Leçon du jour / Imprégnation, Analyse, Synthèse, Réinvestissement (ou les étapes propres à la discipline).",
      items: {
        type: "object",
        properties: {
          etape: TXT,
          maitre: { type: "string", description: "Rôle du maître : ce qu'il dit, montre, écrit au tableau ; consignes et questions exactes, une par ligne." },
          eleves: { type: "string", description: "Ce que font, disent ou écrivent les élèves ; réponses attendues, une par ligne." },
          duree: { type: "string", description: "Durée de l'étape, ex. 5 د ou 5 mn." },
        },
        required: ["etape", "maitre", "eleves"],
      },
    },
    resume: { type: "string", description: "Le résumé écrit au tableau pendant la synthèse." },
    role_maitre: { type: "array", items: TXT, description: "Rôle de l'enseignant en 3 ou 4 points courts (دور المعلم)." },
    role_eleve: { type: "array", items: TXT, description: "Rôle de l'élève en 3 ou 4 points courts (دور المتعلم)." },
    evaluation: { type: "string", description: "La question ou l'exercice d'évaluation finale (التقويم)." },
    format: { type: "string", description: "« ceb » pour la fiche en français, « mudhakkira » pour la مذكرة en arabe." },
  },
  required: ["cours", "domaine", "activite", "duree", "palier", "oa", "os", "contenu", "objectif_specifique", "demarche", "resume"],
};
const OUTIL_TABLEAU: Outil = {
  name: "fiche_tableau", description: "Enregistre la fiche de préparation (en-tête, cadre, objectif, démarche).",
  input_schema: { type: "object", properties: { discipline: TXT, fiche: SCHEMA_FICHE }, required: ["discipline", "fiche"] },
};
const OUTIL_PARTIES: Outil = {
  name: "fiche_parties", description: "Enregistre les 7 parties complémentaires de la leçon.",
  input_schema: { type: "object", properties: { sections: { type: "array", minItems: 7, maxItems: 7, items: TXT,
    description: "7 parties en texte simple : contenu de la leçon, application, consolidation, évaluation avec barème, correction de l'évaluation, résumé, devoir." } }, required: ["sections"] },
};
const SECONDAIRE = /^(6e|5e|4e|3e|2nde|1re|terminale)/i;

type Etape = { etape?: unknown; maitre?: unknown; eleves?: unknown };
function ficheEnTexte(f: Record<string, unknown>): string {
  const v = (k: string) => String(f[k] ?? "").trim();
  const lignes = [
    `Cours : ${v("cours")}    Durée : ${v("duree")}`,
    `Domaine : ${v("domaine")}`, `Sous-domaine : ${v("sous_domaine")}`, `Activité : ${v("activite")}`,
    `CB : ${v("cb")}`, `Palier : ${v("palier")}`, `O.A : ${v("oa")}`, `O.S : ${v("os")}`, `Contenu : ${v("contenu")}`,
    `Matériels : ${v("materiels")}`, `Pédagogique : ${v("pedagogique")}`, `Documentation : ${v("documentation")}`,
    `Objectif spécifique : ${v("objectif_specifique")}`, "", "DÉMARCHE",
  ];
  for (const e of (Array.isArray(f.demarche) ? f.demarche : []) as Etape[]) {
    lignes.push("", String(e.etape ?? "").toUpperCase(), "Rôle du maître : " + String(e.maitre ?? ""), "Activités des élèves : " + String(e.eleves ?? ""));
  }
  if (v("resume")) lignes.push("", "Résumé : " + v("resume"));
  return lignes.join("\n");
}

function demandeFicheBase(p: Record<string, unknown>): string {
  const sec = SECONDAIRE.test(String(p.niveau ?? ""));
  return CONTEXTE + "Prépare une fiche de préparation de leçon pour un enseignant.\n" +
    `Univers : ${court(p.univers, 60)}\nClasse : ${court(p.niveau, 60)}\nDiscipline : ${court(p.discipline, 80) || "à déduire"}\n` +
    `Leçon : ${court(p.titre, 140)}\nDurée : ${Number(p.duree) || 30} mn.\n` +
    `Rédige en ${L(p.langue)}, adapté à l'âge des élèves et au contexte sénégalais. ` +
    (sec ? "C'est une classe du moyen ou du secondaire : suis le modèle de fiche du secondaire au Sénégal, au niveau du programme officiel de la classe " +
      "(cb = compétence du programme, palier = chapitre, oa = objectif général, os = 2 ou 3 objectifs spécifiques avec des verbes d'action observables, contenu = notions, prérequis dans pedagogique ; " +
      "démarche : Rappel des prérequis, Motivation / situation-problème, Activités et découverte (une par objectif spécifique), Synthèse / trace écrite, Exercices d'application, Évaluation). "
    : "") +
    "Pour l'élémentaire, suis le modèle officiel des fiches du CEB : en-tête (cours, domaine, sous-domaine, activité, durée), " +
    "cadre (CB, palier, O.A, O.S, contenu ; moyens matériels et pédagogiques ; documentation, ex. guide pédagogique du CEB), " +
    "objectif spécifique, puis la démarche en tableau Étapes / Rôle du maître / Activités des élèves : " +
    "Révision (récitation de la leçon précédente et question de compréhension), Leçon du jour : Imprégnation (situation tirée de la vie au Sénégal, image ou site à observer), " +
    "Analyse (questions du maître et réponses attendues, manipulation, mots à répéter, épeler et écrire sur les ardoises), " +
    "Synthèse (récapitulation, contrôle, résumé écrit au tableau), Réinvestissement (exercice avec consigne). " +
    "Dans chaque case, écris des actions précises et concrètes : ce que le maître dit exactement, montre ou écrit au tableau, et ce que les élèves font, disent ou écrivent ; jamais de phrases générales comme « le maître explique ». " +
    "Donne une durée à chaque étape ; leur somme est égale à la durée de la séance. " +
    "Pour une discipline qui a ses propres étapes (Coran, langue arabe…), garde ce tableau mais adapte les étapes. " +
    (String(p.langue) === "ar"
      ? "LA FICHE EST EN ARABE : utilise le modèle de la مذكرة درس, tout en arabe, avec format = mudhakkira : " +
        "cours = المستوى (ex. CE1 السنة الأولى ابتدائي), discipline = المادة, duree = المدة (ex. 30 دقيقة), materiels = الوسائل, methode = الطريقة, " +
        "objectif_specifique = الهدف التعليمي (أن يتعرّف المتعلم… / أن يتلو المتعلم…), role_maitre = دور المعلم (3-4 نقاط), " +
        "role_eleve = دور المتعلم (3-4 نقاط), demarche = مراحل سير الدرس : التمهيد، العرض، التثبيت أو التدريب، التقويم " +
        "(maitre = النشاط, eleves = ما يفعله المتعلم, duree = المدة بالدقائق مثل 5 د، مجموعها مساوٍ لمدة الحصة), " +
        "resume = الخلاصة, evaluation = التقويم الختامي (سؤال قصير). Remplis aussi domaine, palier, oa, os, contenu en arabe. "
      : "La fiche est en français : format = ceb. ") +
    "Si la leçon porte sur une sourate, recopie le texte arabe exact avec ses voyelles.\n" +
    (court(p.programme, 10) ? "EXTRAIT DE LA PROGRESSION SUIVIE PAR L'ENSEIGNANT (à respecter ; elle n'est pas encore validée officiellement, " +
      "n'en déduis aucune référence officielle) :\n" + court(p.programme, 1500) + "\n" : "");
}
const demandeTableau = (p: Record<string, unknown>) => demandeFicheBase(p) +
  "Enregistre UNIQUEMENT la fiche de préparation avec l'outil fiche_tableau. Chaque case du tableau tient en 3 à 6 lignes courtes et précises.";
const demandeParties = (p: Record<string, unknown>) => demandeFicheBase(p) +
  "Ne fais PAS le tableau. Enregistre seulement, avec l'outil fiche_parties, les 7 parties : contenu de la leçon, application, consolidation, " +
  "évaluation avec barème, correction de l'évaluation (expliquée comme un enseignant : réponse attendue, démarche, barème détaillé), résumé, devoir. Chaque partie fait au plus 150 mots.";

/** Une demande avec un nouvel essai plus court si la réponse est coupée ou incomplète. */
async function essai<T>(texte: string, outil: Outil, max: number, lire: (j: Record<string, unknown>) => T | null, modele = MODELE_FICHE) {
  let total = { entree: 0, sortie: 0 };
  for (const consigne of ["", "\nIMPORTANT : ta réponse précédente était trop longue. Fais deux fois plus court."]) {
    try {
      const r = await claude([{ type: "text", text: texte + consigne }], max, outil, modele);
      total = { entree: total.entree + r.entree, sortie: total.sortie + r.sortie };
      const v = r.coupe ? null : lire((r.json ?? extraireJson(r.texte)) as Record<string, unknown>);
      if (v) return { v, ...total };
    } catch (e) {
      const m = String((e as Error).message ?? e); console.error("essai " + outil.name + " : " + m.slice(0, 200));
      if (m.includes("claude_429") || m.includes("claude_529")) await new Promise((ok) => setTimeout(ok, 5000));
      else if (m.includes("claude_4")) throw e;
    }
  }
  return { v: null as T | null, ...total };
}

// ---------- Évaluation (sujet au format officiel + corrigé) ----------
const OUTIL_EVAL: Outil = {
  name: "evaluation", description: "Enregistre le sujet d'évaluation et son corrigé.",
  input_schema: { type: "object", properties: {
    titre: TXT, discipline: TXT, duree: TXT, total: { type: "number" },
    texte: { type: "string", description: "Texte support si l'épreuve en a un (sinon vide). Versets et hadiths recopiés exactement." },
    parties: { type: "array", items: { type: "object", properties: {
      titre: { type: "string", description: "Ex. Partie 1 : Ressources / السند الأول." }, points: { type: "number" },
      contexte: { type: "string", description: "Situation (السياق) pour une situation d'intégration, sinon vide." },
      items: { type: "array", items: { type: "object", properties: {
        enonce: { type: "string", description: "La question ou la consigne (التعليمة)." }, points: { type: "number" },
        choix: { type: "array", items: TXT, description: "Choix proposés pour un QCM, sinon vide." },
        lignes: { type: "number", description: "Nombre de lignes de réponse à laisser (0 à 6)." },
        corrige: { type: "string", description: "Corrigé expliqué comme un enseignant : réponse attendue, démarche, barème détaillé (ex. 1 pt la méthode, 1 pt le résultat), réponses acceptées." },
      }, required: ["enonce", "points", "corrige"] } },
    }, required: ["titre", "items"] } },
  }, required: ["titre", "parties"] },
};
function demandeEvaluation(p: Record<string, unknown>): string {
  return CONTEXTE + "Prépare un sujet d'évaluation au format officiel sénégalais, avec son corrigé.\n" +
    `Univers : ${court(p.univers, 60)}\nClasse : ${court(p.niveau, 60)}\nMatière : ${court(p.matiere, 80)}\nType : ${court(p.periode, 60)}\n` +
    `Durée : ${Number(p.duree) || 60} mn. Noté sur ${Number(p.total) || 20}.\n` +
    (court(p.notions, 1500) ? `Leçons étudiées : ${court(p.notions, 1500)}\n` : "Choisis des leçons du programme officiel de la classe pour cette période.\n") +
    `Rédige en ${L(p.langue)}. ` +
    "Structure habituelle : une partie Ressources (questions de connaissances, progressives) puis une ou deux situations d'intégration (السياق puis التعليمات). " +
    "La somme des points des questions est égale au total. Questions adaptées à l'âge, sans matériel spécial. " + GARDE +
    "Enregistre le résultat avec l'outil evaluation.";
}

// ---------- Correction des copies : raisonner comme un enseignant ----------
function demandeCorrection(p: Record<string, unknown>): string {
  return CONTEXTE + `Tu aides un enseignant à corriger la copie d'un élève de ${court(p.niveau, 60)} ` +
    `(${court(p.univers, 60)}) en ${court(p.discipline, 80)}. Activité : ${court(p.activite, 40) || "Évaluation"}. ` +
    "Les photos montrent la copie, dans l'ordre des pages.\nQuestions et barème :\n" +
    (court(p.bareme, 6000) || "(non fourni : déduis les questions et propose un barème sur 10)") +
    "\n\nCorrige comme un enseignant sénégalais expérimenté, juste et bienveillant, qui raisonne avant de noter :\n" +
    "A. Lis d'abord toute la copie. Pour chaque question, établis toi-même la réponse attendue et la démarche attendue AVANT de juger la réponse de l'élève.\n" +
    "B. Une réponse juste mais formulée autrement est juste. Cherche ce que l'élève a compris, pas seulement ce qui est faux.\n" +
    "C. Donne des points de démarche : une méthode juste avec une erreur de calcul garde une partie des points ; une erreur reportée n'est pas pénalisée deux fois ; " +
    "une réponse sans la justification demandée n'a pas tous les points. Hors des épreuves de langue, l'orthographe ne fait pas perdre de points sauf si le barème le dit. " +
    "En langue, distingue le fond (idées, compréhension) et la forme (orthographe, grammaire, présentation). Pour un verset ou un hadith, vérifie l'exactitude mot à mot.\n" +
    "D. Pour chaque erreur, dis sa cause probable : inattention, consigne mal lue, erreur de calcul, méthode non maîtrisée, notion non comprise, ou langue.\n" +
    `Rédige en ${L(p.langue)}, en texte simple, ainsi :\n` +
    "Pour chaque question : « Question n (points) », « Réponse attendue : … », « Réponse de l'élève : … » (telle que tu la lis), « Analyse : juste / partiellement juste / fausse, ce qui est bien et où est l'erreur », « Points : a/b, et pourquoi ».\n" +
    "Puis « BILAN » : ce que l'élève maîtrise, ce qui n'est pas encore acquis.\n" +
    "Puis « APPRÉCIATION À ÉCRIRE SUR LA COPIE » : une phrase courte, encourageante et précise.\n" +
    "Puis « REMÉDIATION » : 1 ou 2 petits exercices concrets pour la difficulté principale.\n" +
    "Puis « À VÉRIFIER PAR L'ENSEIGNANT » : passages illisibles ou douteux (écris « Rien » sinon).\n" +
    "Si un passage est illisible, dis-le au lieu de deviner. Ne mentionne aucun nom. Pour la récitation orale, laisse la note à l'enseignant.\n" +
    "Termine par une dernière ligne exactement : NOTE : x/y (chiffres 0-9).";
}

// ---------- Améliorer une partie ----------
const CONSIGNES: Record<string, string> = {
  simple: "Réécris ce texte plus simplement, avec des phrases courtes. Garde la même langue.",
  exos: "Garde ce texte et ajoute à la fin 3 exercices progressifs, dans la même langue.",
  niveau: "Adapte ce texte au niveau indiqué : difficulté, durée, exemples. Garde la même langue.",
  traduire: "Traduis ce texte dans la langue demandée.",
  remediation: "À partir des erreurs relevées, réécris cette partie avec des exercices de remédiation ciblés.",
};
function demandeAmeliorer(p: Record<string, unknown>): string {
  const c = CONSIGNES[String(p.consigne)];
  if (!c) throw new Error("consigne_inconnue");
  return CONTEXTE + `Partie « ${court(p.partie, 60)} » de la leçon « ${court(p.titre, 140)} », niveau ${court(p.niveau, 60)}, ` +
    `langue demandée : ${L(p.langue)}.\n${c}\n` + GARDE +
    (p.erreurs ? `\nERREURS RELEVÉES DANS LES COPIES :\n${court(p.erreurs, 4000)}\n` : "") +
    "Réponds uniquement avec le nouveau texte.\n\nTEXTE :\n" + court(p.texte, 6000);
}

// ---------- Espace élève ----------
function demandeEleve(p: Record<string, unknown>): string {
  const niv = court(p.niveau, 60), sujet = court(p.sujet, 200), lg = L(p.langue);
  const base = "Tu es un maître patient au Sénégal. Parle directement à l'élève, simplement, sans Markdown. " + GARDE;
  switch (p.outil) {
    case "reviser":
      return base + `Explique à un élève de ${niv} la leçon « ${sujet} » en ${lg} : ce qu'il faut retenir (5 lignes), ` +
        "un exemple de la vie au Sénégal, les mots importants, 3 petites questions avec les réponses à la fin.";
    case "explique":
      return base + `Un élève de ${niv} demande : « ${court(p.question, 800)} ». Réponds en ${lg}, court, avec un exemple. ` +
        "Ne fais pas ses devoirs à sa place : explique la méthode avec un autre exemple.";
    case "exercices":
      return base + `Donne 5 exercices progressifs sur « ${sujet} » pour un élève de ${niv}, en ${lg}, ` +
        "puis une ligne « ---------- CORRIGÉ ---------- » et les corrections expliquées pas à pas.";
    case "quiz":
      return base + `Crée un quiz de 5 questions à choix multiples sur « ${sujet} » pour un élève de ${niv}, en ${lg}. ` +
        'Réponds uniquement en JSON {"titre":"…","questions":[{"q":"…","choix":["…","…","…"],"bonne":0,"explication":"…"}]}.';
    default:
      throw new Error("outil_inconnu");
  }
}

// ---------- Saisie des notes (photo d'une liste, dictée, texte collé) ----------
const OUTIL_NOTES: Outil = {
  name: "liste_de_notes", description: "Enregistre la liste des élèves et de leurs notes lue dans le document.",
  input_schema: { type: "object", properties: {
    sur: { type: "number", description: "Note maximale si elle est indiquée (ex. 10, 20), sinon 0." },
    lignes: { type: "array", items: { type: "object", properties: {
      nom: { type: "string", description: "Le nom de l'élève tel qu'il est écrit (ou le nom de la liste fournie qui lui correspond)." },
      note: { type: "number", description: "La note en chiffres, ou -1 si l'élève est absent ou si la note est illisible." },
      doute: { type: "boolean", description: "true si le nom ou la note est difficile à lire." },
    }, required: ["nom", "note"] } },
  }, required: ["lignes"] },
};
function demandeNotes(p: Record<string, unknown>): string {
  const eleves = Array.isArray(p.eleves) ? (p.eleves as unknown[]).map(String).slice(0, 200) : [];
  return "Tu aides un enseignant au Sénégal à saisir les notes de sa classe. " +
    (Array.isArray(p.images) && p.images.length ? "Les photos montrent une liste de noms d'élèves avec leurs notes (cahier, registre ou feuille). " : "Voici une dictée ou un texte avec des noms d'élèves et leurs notes :\n" + court(p.texte, 6000) + "\n") +
    (eleves.length ? "Liste officielle des élèves de la classe (utilise exactement ces noms quand ils correspondent, même si l'orthographe diffère un peu) :\n" + eleves.join(" ; ") + "\n" : "") +
    (p.sur ? `La note est sur ${Number(p.sur)}. ` : "") +
    "Relève chaque élève et sa note, dans l'ordre. N'invente aucune note. Enregistre le résultat avec l'outil liste_de_notes.";
}

// ---------- Administration (réservée aux numéros du secret ADMIN_TELEPHONES) ----------
const ADMINS = (Deno.env.get("ADMIN_TELEPHONES") ?? "221707192428").split(/[,; ]+/).map((x) => x.replace(/\D/g, "")).filter(Boolean);
async function tousLesComptes(db: SupabaseClient) {
  const liste: { id: string; phone?: string; created_at?: string; last_sign_in_at?: string }[] = [];
  for (let page = 1; page <= 20; page++) {
    const { data, error } = await db.auth.admin.listUsers({ page, perPage: 500 });
    if (error || !data?.users?.length) break;
    liste.push(...data.users);
    if (data.users.length < 500) break;
  }
  return liste;
}
async function admin_(user: { phone?: string }, p: Record<string, unknown>) {
  if (!ADMINS.includes(String(user.phone ?? "").replace(/\D/g, ""))) return json({ erreur: "interdit" }, 403);
  const db = admin();
  if (p.op === "mdp") {
    const tel = String(p.telephone ?? "").replace(/\D/g, "").replace(/^(?!221)/, "221");
    const mdp = String(p.mot_de_passe ?? "");
    if (tel.length !== 12 || mdp.length < 6) return json({ erreur: "requete_invalide" }, 400);
    const u = (await tousLesComptes(db)).find((x) => x.phone === tel);
    if (!u) return json({ erreur: "introuvable" }, 404);
    const { error } = await db.auth.admin.updateUserById(u.id, { password: mdp, phone_confirm: true });
    return error ? json({ erreur: "echec" }, 500) : json({ ok: true });
  }
  const comptes = await tousLesComptes(db);
  const depuis = new Date(Date.now() - 7 * 864e5).toISOString();
  const debut = debutDuMois();
  const [{ data: profils }, { count: fiches }, { data: u7 }, { data: um }] = await Promise.all([
    db.from("profiles").select("id, nom, ecole, role"),
    db.from("fiches").select("id", { count: "exact", head: true }),
    db.from("usage").select("action, user_id, tokens_entree, tokens_sortie").gte("created_at", depuis),
    db.from("usage").select("action, user_id, tokens_entree, tokens_sortie").gte("created_at", debut),
  ]);
  const compter = (l: { action: string }[] | null) => (l ?? []).reduce((a: Record<string, number>, x) => { a[x.action] = (a[x.action] ?? 0) + 1; return a; }, {});
  const jetons = (l: { tokens_entree: number; tokens_sortie: number }[] | null) => (l ?? []).reduce((a, x) => ({ entree: a.entree + (x.tokens_entree ?? 0), sortie: a.sortie + (x.tokens_sortie ?? 0) }), { entree: 0, sortie: 0 });
  const parUser = (um ?? []).reduce((a: Record<string, number>, x: { user_id: string }) => { a[x.user_id] = (a[x.user_id] ?? 0) + 1; return a; }, {});
  const pm = new Map((profils ?? []).map((x: { id: string }) => [x.id, x]));
  const utilisateurs = comptes.map((c) => ({ telephone: c.phone ?? "", inscrit: c.created_at, vu: c.last_sign_in_at, ...(pm.get(c.id) ?? {}), appels_mois: parUser[c.id] ?? 0 }))
    .sort((a, b) => String(b.inscrit).localeCompare(String(a.inscrit)));
  return json({ ok: true, comptes: comptes.length, actifs_7j: new Set((u7 ?? []).map((x: { user_id: string }) => x.user_id)).size,
    fiches, semaine: compter(u7), mois: compter(um), jetons_mois: jetons(um), utilisateurs });
}

function lireImages(p: Record<string, unknown>, types = ["image/jpeg", "image/png", "image/webp"]): Bloc[] | Response {
  const blocs: Bloc[] = [];
  for (const im of (Array.isArray(p.images) ? p.images.slice(0, 4) : []) as { data: string; type?: string }[]) {
    const data = String(im?.data ?? "");
    if (!data || data.length > 3_000_000) return json({ erreur: "photo_trop_lourde" }, 413);
    blocs.push({ type: "image", source: { type: "base64", media_type: types.includes(String(im.type)) ? String(im.type) : "image/jpeg", data } });
  }
  return blocs;
}

// ---------- Lecture d'un document de la bibliothèque (photos ou PDF) ----------
const DEMANDE_DOCUMENT =
  "Recopie fidèlement tout le texte lisible de ce document scolaire (photos dans l'ordre des pages, ou PDF). " +
  "Garde la langue d'origine ; pour l'arabe, garde les voyelles. " + GARDE +
  "Garde les titres, les listes et les numéros de questions. Pour un tableau, une ligne par rangée avec « | » entre les cases. " +
  "N'ajoute aucun commentaire. Si un passage est illisible, écris [illisible]. Texte simple, sans Markdown.";

/** Encode en base64 sans dépasser la pile (fichiers de plusieurs Mo). */
function enBase64(octets: Uint8Array): string {
  let s = "";
  for (let i = 0; i < octets.length; i += 0x8000) s += String.fromCharCode(...octets.subarray(i, i + 0x8000));
  return btoa(s);
}

/** Prépare les pages d'un document : seulement s'il appartient à l'utilisateur. */
async function pagesDocument(db: SupabaseClient, userId: string, id: string): Promise<Bloc[] | string> {
  const { data: d } = await db.from("documents").select("owner, fichiers, types").eq("id", id).single();
  if (!d || d.owner !== userId) return "document_inconnu";
  const blocs: Bloc[] = [];
  let total = 0;
  for (const [i, chemin] of (d.fichiers as string[]).entries()) {
    const type = String((d.types as string[])[i] ?? "");
    const lisible = type === "application/pdf" || ["image/jpeg", "image/png", "image/webp"].includes(type);
    if (!lisible) continue;
    const { data: f, error } = await db.storage.from("documents").download(chemin);
    if (error || !f) return "fichier_introuvable";
    const octets = new Uint8Array(await f.arrayBuffer());
    total += octets.length;
    if (total > 15_000_000) return "document_trop_lourd";
    const data = enBase64(octets);
    blocs.push(type === "application/pdf"
      ? { type: "document", source: { type: "base64", media_type: "application/pdf", data } }
      : { type: "image", source: { type: "base64", media_type: type, data } });
  }
  return blocs.length ? blocs : "format_non_lisible";
}

// ---------- SUNU ASSISTANT : l'IA s'appuie sur les documents du serveur ----------
type Source = { n: number; id: string; titre: string; categorie: string; statut: string; niveau: string; discipline: string; lien?: string };
const MOTS_VIDES = new Set(("les des une pour dans avec sur par est sont qui que quoi comment pourquoi faire fais donne donner " +
  "mon mes ton tes son ses leur leurs cette ces cet aux du de la le un et ou en au ne pas plus moins tres très bien " +
  "prepare préparer prépare aide aider moi nous vous fiche lecon leçon classe").split(" "));

/** Mots utiles d'une question (pour chercher dans les documents). */
function motsCles(t: string): string[] {
  return [...new Set(String(t).toLowerCase().normalize("NFC").replace(/[\u064B-\u0652\u0670\u0640]/g, "").split(/[^\p{L}\p{N}]+/u)
    .filter((m) => m.length >= 3 && !MOTS_VIDES.has(m)))].slice(0, 12);
}

/** Garde les passages d'un texte qui contiennent le plus de mots de la question. */
function passages(texte: string, mots: string[], max: number): string {
  if (texte.length <= max) return texte;
  const blocs = texte.split(/\n\s*\n/).flatMap((b) => b.length > 900 ? b.match(/[\s\S]{1,900}/g) ?? [] : [b]);
  const score = (b: string) => { const x = b.toLowerCase().replace(/[\u064B-\u0652\u0670\u0640]/g, ""); return mots.reduce((a, m) => a + (x.includes(m) ? 1 : 0), 0); };
  const choisis = blocs.map((b, i) => ({ b, i, s: score(b) })).sort((a, b) => b.s - a.s || a.i - b.i);
  const garde: { b: string; i: number }[] = []; let total = 0;
  for (const c of choisis) { if (total + c.b.length > max) continue; garde.push(c); total += c.b.length; }
  return garde.sort((a, b) => a.i - b.i).map((c) => c.b).join("\n[…]\n");
}

/**
 * Trouve les documents utiles : ceux choisis par l'enseignant (ids), sinon une recherche dans le texte
 * de SES documents et des documents PARTAGÉS. Renvoie les extraits numérotés et la liste des sources.
 */
async function documentsUtiles(db: SupabaseClient, userId: string, question: string, ids: string[], budget = 14000, ressourcesIds: string[] = []) {
  const champs = "id, titre, categorie, statut, niveau, discipline, texte, owner, partage";
  let docs: Record<string, unknown>[] = [];
  const mots = motsCles(question);
  if (ids.length) {
    const { data } = await db.from("documents").select(champs).in("id", ids.slice(0, 5));
    docs = (data ?? []).filter((d) => d.owner === userId || d.partage);
  } else if (mots.length) {
    const { data } = await db.from("documents").select(champs)
      .or(`owner.eq.${userId},partage.eq.true`).not("texte", "is", null)
      .textSearch("texte_recherche", mots.join(" or "), { type: "websearch", config: "simple" }).limit(12);
    const pertinence = (d: Record<string, unknown>) => {
      const x = (String(d.titre) + " " + String(d.discipline) + " " + String(d.texte)).toLowerCase().replace(/[\u064B-\u0652\u0670\u0640]/g, "");
      return mots.reduce((a, m) => a + (x.includes(m) ? 1 : 0), 0) + (d.statut === "OFFICIEL" ? 2 : d.statut === "VALIDE" ? 1 : 0);
    };
    docs = (data ?? []).sort((a, b) => pertinence(b) - pertinence(a)).slice(0, 4);
  }
  // Bibliothèque commune de SUNU ÉDUC (manuels, fiches modèles, évaluations) : les pages qui parlent du sujet.
  const champsPages = "ressource_id, page, texte, ressources(titre, type, statut, niveau, discipline)";
  let pagesBib: Record<string, unknown>[] = [];
  const pertinencePage = (x: Record<string, unknown>) => { const t = String(x.texte).toLowerCase().replace(/[\u064B-\u0652\u0670\u0640]/g, ""); return mots.reduce((a, m) => a + (t.includes(m) ? 1 : 0), 0); };
  if (ressourcesIds.length) {
    let q = db.from("ressources_pages").select(champsPages).in("ressource_id", ressourcesIds.slice(0, 3));
    if (mots.length) q = q.textSearch("texte_recherche", mots.join(" or "), { type: "websearch", config: "simple" });
    const { data } = await q.limit(20);
    pagesBib = (data ?? []).sort((a, b) => pertinencePage(b) - pertinencePage(a)).slice(0, 4);
    if (!pagesBib.length) {
      const { data: debut } = await db.from("ressources_pages").select(champsPages).in("ressource_id", ressourcesIds.slice(0, 3)).order("page").limit(3);
      pagesBib = debut ?? [];
    }
  } else if (!ids.length && mots.length) {
    const { data } = await db.from("ressources_pages").select(champsPages)
      .textSearch("texte_recherche", mots.join(" or "), { type: "websearch", config: "simple" }).limit(15);
    pagesBib = (data ?? []).sort((a, b) => pertinencePage(b) - pertinencePage(a)).slice(0, 3);
  }
  const sources: Source[] = [];
  const blocs: string[] = [];
  const parDoc = Math.floor(budget / Math.max(1, docs.length + pagesBib.length));
  pagesBib.forEach((x) => {
    const r = (x.ressources ?? {}) as Record<string, unknown>;
    const s: Source = { n: sources.length + 1, id: String(x.ressource_id), titre: String(r.titre ?? "") + " — p. " + x.page, categorie: String(r.type ?? ""),
      statut: String(r.statut ?? ""), niveau: String(r.niveau ?? ""), discipline: String(r.discipline ?? ""), lien: `#/ressource/${x.ressource_id}?page=${x.page}` };
    sources.push(s);
    blocs.push(`[${s.n}] « ${s.titre} » (bibliothèque SUNU ÉDUC, ${[s.categorie, s.niveau, s.discipline, "statut " + s.statut].filter(Boolean).join(", ")})\n` + passages(String(x.texte ?? ""), mots, parDoc));
  });
  docs.forEach((d) => {
    const i = sources.length;
    const s: Source = { n: i + 1, id: String(d.id), titre: String(d.titre), categorie: String(d.categorie ?? ""), statut: String(d.statut ?? ""),
      niveau: String(d.niveau ?? ""), discipline: String(d.discipline ?? "") };
    sources.push(s);
    const texte = String(d.texte ?? "");
    blocs.push(`[${s.n}] « ${s.titre} » (${[s.categorie, s.niveau, s.discipline, "statut " + s.statut].filter(Boolean).join(", ")})\n` +
      (texte ? passages(texte, mots, parDoc) : "(texte non lu : seul le titre est connu)"));
  });
  return { sources, extraits: blocs.join("\n\n") };
}

const REGLES_SOURCES =
  "RÈGLES : appuie-toi d'abord sur les DOCUMENTS ci-dessous et cite-les avec leur numéro entre crochets, ex. [1]. " +
  "Si les documents ne contiennent pas la réponse, dis-le en une phrase, puis réponds avec tes connaissances pédagogiques générales " +
  "en l'indiquant clairement (« sans source dans vos documents »). N'invente jamais un programme officiel, un horaire officiel, " +
  "une référence de manuel ou une citation : seuls les documents au statut OFFICIEL ou VALIDE font foi, les autres sont des documents " +
  "de collègues à vérifier. ";

function demandeAssistant(p: Record<string, unknown>, extraits: string, langue: string): string {
  const hist = (Array.isArray(p.historique) ? p.historique : []).slice(-6)
    .map((h: { role?: unknown; texte?: unknown }) => (h.role === "assistant" ? "ASSISTANT : " : "ENSEIGNANT : ") + court(h.texte, 1500)).join("\n");
  return CONTEXTE + "Tu es SUNU ASSISTANT, l'assistant pédagogique de l'enseignant : préparation de leçons, exercices, évaluations, " +
    "remédiation, explications, résumés, organisation de la classe, rapports. " + REGLES_SOURCES + GARDE +
    `Profil : ${court(p.niveau, 60) || "classe non précisée"}, ${court(p.univers, 60) || "univers non précisé"}. Rédige en ${langue}. ` +
    "Sois concret et directement utilisable en classe ; texte simple, sans Markdown.\n\n" +
    (hist ? "ÉCHANGES PRÉCÉDENTS :\n" + hist + "\n\n" : "") +
    "DOCUMENTS :\n" + (extraits || "(aucun document trouvé sur ce sujet)") +
    "\n\nDEMANDE DE L'ENSEIGNANT :\n" + court(p.question, 3000);
}

// ---------- Point d'entrée ----------
Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ erreur: "methode" }, 405);
  const user = await utilisateur(req);
  if (!user) return json({ erreur: "non_connecte" }, 401);
  let p: Record<string, unknown>;
  try { p = await req.json(); } catch { return json({ erreur: "requete_invalide" }, 400); }
  const action = String(p.action);
  if (action === "admin") return await admin_(user, p);
  if (!["fiche", "evaluation", "correction", "ameliorer", "eleve", "notes", "document", "assistant"].includes(action)) return json({ erreur: "action_inconnue" }, 400);
  const compteur = action === "notes" ? "ameliorer" : action === "evaluation" ? "fiche" : action;

  const db = admin();
  const { data: profil } = await db.from("profiles").select("plan, plan_expire, role").eq("id", user.id).single();
  if (["assistant", "document"].includes(action) && ["eleve", "parent"].includes(String(profil?.role))) return json({ erreur: "reserve_enseignant" }, 403);
  const plan = planActif(profil ?? { plan: "decouverte", plan_expire: null });
  const limite = QUOTAS[plan]?.[compteur] ?? 0;
  const { count } = await db.from("usage").select("id", { count: "exact", head: true })
    .eq("user_id", user.id).eq("action", compteur).gte("created_at", debutDuMois());
  if ((count ?? 0) >= limite) return json({ erreur: "quota_atteint", plan, limite, utilise: count ?? 0 }, 402);

  try {
    let resultat: Record<string, unknown>;
    let r: { texte: string; json?: Record<string, unknown>; entree: number; sortie: number };
    let sources: Source[] = [];

    if (action === "fiche") {
      // La fiche s'appuie sur les documents choisis, ou sur ceux qui parlent de la leçon.
      const ids = Array.isArray(p.documents) ? p.documents.map(String) : [];
      const ress = Array.isArray(p.ressources) ? p.ressources.map(String) : [];
      const doc = p.avec_documents === false && !ids.length && !ress.length ? { sources: [], extraits: "" }
        : await documentsUtiles(db, user.id, `${court(p.titre, 140)} ${court(p.discipline, 80)} ${court(p.niveau, 60)}`, ids, 10000, ress);
      sources = doc.sources;
      const references = doc.extraits ? "\n\nDOCUMENTS DE RÉFÉRENCE (bibliothèque de l'enseignant) :\n" + doc.extraits +
        "\n\nUtilise ces documents quand ils concernent la leçon (contenus, objectifs, exercices) et indique-les dans « documentation » avec leur titre. " + REGLES_SOURCES : "";
      const [t, q] = await Promise.all([
        essai(demandeTableau(p) + references, OUTIL_TABLEAU, 5000, (j) => j.fiche && typeof j.fiche === "object" && Array.isArray((j.fiche as Record<string, unknown>).demarche)
          ? { fiche: j.fiche as Record<string, unknown>, discipline: String(j.discipline ?? "") } : null),
        essai(demandeParties(p) + references, OUTIL_PARTIES, 4000, (j) => Array.isArray(j.sections) && j.sections.length >= 5 ? (j.sections as unknown[]).map((x) => String(x ?? "")) : null),
      ]);
      if (!t.v && !q.v) throw new Error("reponse_illisible: fiche");
      const fiche = t.v?.fiche ?? null;
      const sections: unknown[] = [fiche ? ficheEnTexte(fiche) : "", ...(q.v ?? []).slice(0, 7)];
      while (sections.length < 8) sections.push("");
      if (fiche) sections[8] = fiche;
      r = { texte: "", entree: t.entree + q.entree, sortie: t.sortie + q.sortie };
      resultat = { discipline: t.v?.discipline ?? "", sections, incomplete: !t.v || !q.v };
    } else if (action === "evaluation") {
      const e = await essai(demandeEvaluation(p), OUTIL_EVAL, 6000, (j) => Array.isArray(j.parties) && j.parties.length ? j : null, MODELE);
      if (!e.v) throw new Error("reponse_illisible: evaluation");
      r = { texte: "", entree: e.entree, sortie: e.sortie };
      resultat = { evaluation: { ...e.v, langue: String(p.langue ?? "fr"), total: Number(e.v.total) || Number(p.total) || 20, duree: e.v.duree || (Number(p.duree) || 60) + " mn" } };
    } else if (action === "notes") {
      const blocs = lireImages(p, ["image/jpeg", "image/png"]); if (blocs instanceof Response) return blocs;
      if (!blocs.length && !court(p.texte, 10)) return json({ erreur: "requete_invalide" }, 400);
      blocs.push({ type: "text", text: demandeNotes(p) });
      r = await claude(blocs, 4000, OUTIL_NOTES, blocs.length > 1 ? MODELE : MODELE_FICHE);
      const j = (r.json ?? extraireJson(r.texte)) as { sur?: unknown; lignes?: unknown };
      if (!Array.isArray(j.lignes)) throw new Error("reponse_illisible: notes");
      const num = (v: unknown) => Number(String(v).replace(",", "."));
      resultat = { sur: Number(j.sur) || 0, lignes: (j.lignes as { nom?: unknown; note?: unknown; doute?: unknown }[]).slice(0, 200)
        .map((l) => ({ nom: String(l.nom ?? "").trim().slice(0, 80), note: l.note == null || l.note === "" || num(l.note) < 0 ? null : num(l.note), doute: !!l.doute }))
        .filter((l) => l.nom) };
    } else if (action === "correction") {
      const blocs = lireImages(p); if (blocs instanceof Response) return blocs;
      if (!blocs.length) return json({ erreur: "photo_manquante" }, 400);
      blocs.push({ type: "text", text: demandeCorrection(p) });
      r = await claude(blocs, 5000);
      const toutes = [...r.texte.matchAll(/NOTE\s*[:：]\s*(\d+(?:[.,]\d+)?)\s*\/\s*(\d+(?:[.,]\d+)?)/gi)];
      const m = toutes[toutes.length - 1];
      const texte = m ? (r.texte.slice(0, m.index) + r.texte.slice((m.index ?? 0) + m[0].length)).trim() : r.texte.trim();
      resultat = { texte, note: m ? parseFloat(m[1].replace(",", ".")) : null, sur: m ? parseFloat(m[2].replace(",", ".")) : null };
    } else if (action === "assistant") {
      if (!court(p.question, 10)) return json({ erreur: "requete_invalide" }, 400);
      const ids = Array.isArray(p.documents) ? p.documents.map(String) : [];
      const ress = Array.isArray(p.ressources) ? p.ressources.map(String) : [];
      const doc = await documentsUtiles(db, user.id, court(p.question, 3000) + " " + court(p.discipline, 80), ids, 14000, ress);
      sources = doc.sources;
      r = await claude([{ type: "text", text: demandeAssistant(p, doc.extraits, L(p.langue)) }], 4000);
      resultat = { texte: r.texte.trim() };
    } else if (action === "document") {
      const pages = await pagesDocument(db, user.id, court(p.id, 60));
      if (typeof pages === "string") return json({ erreur: pages }, 400);
      r = await claude([...pages, { type: "text", text: DEMANDE_DOCUMENT }], 8000);
      const texte = r.texte.trim().slice(0, 60000);
      const { error } = await db.from("documents").update({ texte }).eq("id", court(p.id, 60)).eq("owner", user.id);
      if (error) throw new Error("base: " + error.message);
      resultat = { texte };
    } else if (action === "ameliorer") {
      r = await claude([{ type: "text", text: demandeAmeliorer(p) }], 3000);
      resultat = { texte: r.texte.trim() };
    } else {
      r = await claude([{ type: "text", text: demandeEleve(p) }], 2500);
      resultat = p.outil === "quiz" ? { quiz: extraireJson(r.texte) } : { texte: r.texte.trim() };
    }

    await db.from("usage").insert({ user_id: user.id, action: compteur, tokens_entree: r.entree, tokens_sortie: r.sortie });
    return json({ ok: true, ...resultat, sources, reste: Math.max(0, limite - (count ?? 0) - 1) });
  } catch (e) {
    console.error(e);
    const msg = String((e as Error).message ?? e);
    return json({ erreur: msg.startsWith("reponse_illisible") ? "reponse_illisible" : "echec_ia" }, 502);
  }
});
