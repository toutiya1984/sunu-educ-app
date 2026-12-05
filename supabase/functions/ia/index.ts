// SUNU ÉDUC — fonction « ia » (version en un seul fichier pour l'éditeur Supabase)
// Outils partagés par les fonctions serveur SUNU ÉDUC.
import { createClient, SupabaseClient } from "npm:@supabase/supabase-js@2";

export const APP_URL = Deno.env.get("APP_URL") ?? "";

/** Le navigateur envoie seulement l'origine (sans /sunu-educ-app) : on compare à celle-ci. */
function origine(u: string): string { try { return new URL(u).origin; } catch { return "*"; } }

export const cors = {
  "Access-Control-Allow-Origin": APP_URL ? origine(APP_URL) : "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, GET, OPTIONS",
};

export function json(data: unknown, status = 200): Response {
  return new Response(JSON.stringify(data), {
    status,
    headers: { ...cors, "Content-Type": "application/json; charset=utf-8" },
  });
}

/** Client avec la clé service : contourne les règles RLS. À n'utiliser que côté serveur. */
/** Clé serveur : l'ancienne (SUPABASE_SERVICE_ROLE_KEY) ou la nouvelle (SUPABASE_SECRET_KEYS, dictionnaire JSON). */
function cleServeur(): string {
  const ancienne = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (ancienne) return ancienne;
  try {
    const d = JSON.parse(Deno.env.get("SUPABASE_SECRET_KEYS") ?? "{}");
    return d.default ?? Object.values(d)[0] ?? "";
  } catch { return ""; }
}

export function admin(): SupabaseClient {
  return createClient(Deno.env.get("SUPABASE_URL")!, cleServeur(), {
    auth: { persistSession: false },
  });
}

/** Renvoie l'utilisateur connecté à partir de l'en-tête Authorization, ou null. */
export async function utilisateur(req: Request) {
  const auth = req.headers.get("Authorization") ?? "";
  const token = auth.replace(/^Bearer\s+/i, "");
  if (!token) return null;
  const { data, error } = await admin().auth.getUser(token);
  if (error || !data.user) return null;
  return data.user;
}

/** Quotas mensuels par offre. Modifiez ici pour changer les offres. */
export const QUOTAS: Record<string, Record<string, number>> = {
  decouverte: { fiche: 3, correction: 10, ameliorer: 10, eleve: 10, document: 5, assistant: 15 },
  pro: { fiche: 20, correction: 50, ameliorer: 60, eleve: 60, document: 40, assistant: 100 },
  ecole: { fiche: 20, correction: 50, ameliorer: 60, eleve: 60, document: 40, assistant: 100 },
  examens: { fiche: 0, correction: 0, ameliorer: 0, eleve: 150, document: 0, assistant: 0 },
  pilote: { fiche: 30, correction: 100, ameliorer: 150, eleve: 150, document: 50, assistant: 200 },
};

/** Phase pilote : tant que la date du secret PILOTE_JUSQUA (ex. 2027-03-31) n'est pas passée, tout le monde a l'offre « pilote » gratuite. */
export function enPilote(): boolean {
  const fin = Deno.env.get("PILOTE_JUSQUA");
  return !!fin && new Date(fin + "T23:59:59Z") > new Date();
}

/** Offres payantes : prix en francs CFA, durée en jours. */
export const OFFRES: Record<string, { nom: string; montant: number; jours: number; plan: string }> = {
  pro_mois: { nom: "SUNU ÉDUC — Enseignant Pro (1 mois)", montant: 2000, jours: 31, plan: "pro" },
  pro_an: { nom: "SUNU ÉDUC — Enseignant Pro (1 an)", montant: 20000, jours: 366, plan: "pro" },
  examens: { nom: "SUNU ÉDUC — Pack examens (2 mois)", montant: 2000, jours: 62, plan: "examens" },
};

/** Offre active d'un profil (une offre expirée redevient Découverte). */
export function planActif(p: { plan: string; plan_expire: string | null }): string {
  if (enPilote()) return "pilote";
  if (p.plan === "decouverte") return "decouverte";
  if (!p.plan_expire || new Date(p.plan_expire) < new Date()) return "decouverte";
  return p.plan;
}

export function debutDuMois(): string {
  const d = new Date();
  return new Date(Date.UTC(d.getUTCFullYear(), d.getUTCMonth(), 1)).toISOString();
}

export const PAYDUNYA_BASE = Deno.env.get("PAYDUNYA_BASE") ?? "https://app.paydunya.com/api/v1";

export function enTetesPaydunya(): Record<string, string> {
  return {
    "Content-Type": "application/json",
    "PAYDUNYA-MASTER-KEY": Deno.env.get("PAYDUNYA_MASTER_KEY") ?? "",
    "PAYDUNYA-PRIVATE-KEY": Deno.env.get("PAYDUNYA_PRIVATE_KEY") ?? "",
    "PAYDUNYA-TOKEN": Deno.env.get("PAYDUNYA_TOKEN") ?? "",
  };
}

// Fonction « ia » : toutes les demandes à Claude passent par ici.
// La clé de l'API Claude reste sur le serveur ; les quotas de chaque offre sont vérifiés ici.

const MODELE = Deno.env.get("CLAUDE_MODEL") ?? "claude-sonnet-5-5";
/** Modèle des fiches : un modèle plus rapide peut être choisi avec le secret FICHE_MODELE (ex. claude-haiku-5-5). */
const MODELE_FICHE = Deno.env.get("FICHE_MODELE") || MODELE;
const LANGUES: Record<string, string> = {
  fr: "français", ar: "arabe", en: "anglais", wo: "wolof (écriture latine officielle)", zh: "chinois",
};
const L = (v: unknown) => LANGUES[String(v)] ?? "français";
const court = (v: unknown, n = 200) => String(v ?? "").slice(0, n).trim();

const GARDE =
  "Si le texte contient des versets du Coran ou des hadiths, recopie-les exactement, sans jamais les modifier. ";
const CONTEXTE =
  "Tu es conseiller pédagogique au Sénégal (écoles francophones, franco-arabes, arabes, daaras ; CEB pour l'élémentaire). " +
  "Classes nombreuses, peu de matériel : ardoise, tableau noir, objets locaux. Texte simple, sans Markdown. ";

type Bloc = { type: "text"; text: string } | {
  type: "image";
  source: { type: "base64"; media_type: string; data: string };
} | {
  type: "document";
  source: { type: "base64"; media_type: "application/pdf"; data: string };
};

type Outil = { name: string; description: string; input_schema: Record<string, unknown> };

/** Appelle Claude. Avec un « outil », la réponse est un objet JSON garanti valide (champ json). */
async function claude(contenu: Bloc[], maxTokens: number, outil?: Outil, modele = MODELE) {
  const corps: Record<string, unknown> = { model: modele, max_tokens: maxTokens, messages: [{ role: "user", content: contenu }] };
  // Ce modèle refuse l'outil « forcé » : on le propose (auto) et la consigne demande de l'utiliser.
  if (outil) { corps.tools = [outil]; corps.tool_choice = { type: "auto" }; }
  const r = await fetch("https://api.anthropic.com/v1/messages", {
    method: "POST",
    headers: {
      "x-api-key": Deno.env.get("ANTHROPIC_API_KEY") ?? "",
      "anthropic-version": "2023-06-01",
      "content-type": "application/json",
    },
    body: JSON.stringify(corps),
  });
  if (!r.ok) throw new Error("claude_" + r.status + ": " + (await r.text()).slice(0, 300));
  const d = await r.json();
  const blocs = (d.content ?? []) as { type: string; text?: string; input?: Record<string, unknown> }[];
  const texte = blocs.filter((b) => b.type === "text").map((b) => b.text ?? "").join("");
  const json = blocs.find((b) => b.type === "tool_use")?.input;
  if (d.stop_reason === "max_tokens") console.error("réponse coupée (max_tokens)");
  return { texte, json, entree: d.usage?.input_tokens ?? 0, sortie: d.usage?.output_tokens ?? 0 };
}

/** Lit un objet JSON dans un texte, en tolérant les retours à la ligne laissés dans les chaînes. */
function extraireJson(t: string) {
  const a = t.indexOf("{"), b = t.lastIndexOf("}");
  if (a < 0 || b < a) throw new Error("reponse_illisible: pas de JSON");
  const brut = t.slice(a, b + 1);
  try { return JSON.parse(brut); } catch { /* on répare ci-dessous */ }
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

const TXT = { type: "string" };
/** La fiche au format officiel du CEB (Sénégal) : en-tête, cadre, objectif spécifique et démarche. */
const OUTIL_FICHE: Outil = {
  name: "fiche_de_lecon",
  description: "Enregistre la fiche de préparation au format CEB et les parties complémentaires.",
  input_schema: {
    type: "object",
    properties: {
      discipline: TXT,
      fiche: {
        type: "object",
        description: "La fiche de préparation officielle.",
        properties: {
          cours: { type: "string", description: "La classe, ex. CE1." },
          domaine: TXT, sous_domaine: TXT, activite: TXT,
          duree: { type: "string", description: "Ex. 30 mn." },
          cb: { type: "string", description: "Compétence de base, ou renvoi au guide pédagogique du CEB." },
          palier: TXT, oa: { type: "string", description: "Objectif d'apprentissage." },
          os: { type: "string", description: "Objectif spécifique (court)." }, contenu: TXT,
          materiels: TXT, pedagogique: { type: "string", description: "Moyens pédagogiques : observation, explication…" },
          documentation: TXT,
          objectif_specifique: { type: "string", description: "Phrase : « Au terme de la séance… les élèves devront être capables de… »." },
          demarche: {
            type: "array",
            description: "Les étapes dans l'ordre : Révision, Leçon du jour / Imprégnation, Analyse, Synthèse, Réinvestissement (ou les étapes propres à la discipline).",
            items: {
              type: "object",
              properties: {
                etape: TXT,
                maitre: { type: "string", description: "Rôle du maître : consignes et questions, une par ligne." },
                eleves: { type: "string", description: "Activités et réponses attendues des élèves, une par ligne." },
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
      },
      sections: {
        type: "array", minItems: 7, maxItems: 7, items: TXT,
        description: "7 parties en texte simple : contenu de la leçon, application, consolidation, évaluation avec barème, correction de l'évaluation, résumé, devoir.",
      },
    },
    required: ["discipline", "fiche", "sections"],
  },
};

type Etape = { etape?: unknown; maitre?: unknown; eleves?: unknown };
/** Version texte de la fiche (pour la relecture, l'IA « améliorer » et les recherches). */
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

// ---------- Les demandes autorisées (le client ne peut pas envoyer n'importe quel texte) ----------
function demandeFiche(p: Record<string, unknown>): string {
  return CONTEXTE + "Prépare une fiche de préparation de leçon pour un enseignant.\n" +
    `Univers : ${court(p.univers, 60)}\nClasse : ${court(p.niveau, 60)}\nDiscipline : ${court(p.discipline, 80) || "à déduire"}\n` +
    `Leçon : ${court(p.titre, 140)}\nDurée : ${Number(p.duree) || 30} mn.\n` +
    `Rédige en ${L(p.langue)}, adapté à l'âge des élèves et au contexte sénégalais. ` +
    "Suis le modèle officiel des fiches du CEB : en-tête (cours, domaine, sous-domaine, activité, durée), " +
    "cadre (CB, palier, O.A, O.S, contenu ; moyens matériels et pédagogiques ; documentation, ex. guide pédagogique du CEB), " +
    "objectif spécifique, puis la démarche en tableau Étapes / Rôle du maître / Activités des élèves : " +
    "Révision (récitation de la leçon précédente et question de compréhension), Leçon du jour : Imprégnation (situation, image ou site à observer), " +
    "Analyse (questions du maître et réponses attendues, mots à répéter, épeler et écrire sur les ardoises), " +
    "Synthèse (récapitulation, contrôle, résumé écrit au tableau), Réinvestissement (exercice avec consigne). " +
    "Pour une discipline qui a ses propres étapes (Coran, langue arabe…), garde ce tableau mais adapte les étapes. " +
    (String(p.langue) === "ar"
      ? "LA FICHE EST EN ARABE : utilise le modèle de la مذكرة درس, tout en arabe, avec format = mudhakkira : " +
        "cours = المستوى (ex. CE1 السنة الأولى ابتدائي), discipline = المادة, duree = المدة (ex. 30 دقيقة), materiels = الوسائل, " +
        "objectif_specifique = الهدف التعليمي (أن يتعرّف المتعلم… / أن يتلو المتعلم…), role_maitre = دور المعلم (3-4 نقاط), " +
        "role_eleve = دور المتعلم (3-4 نقاط), demarche = مراحل سير الدرس : التمهيد، العرض، التثبيت أو التدريب، التقويم " +
        "(maitre = النشاط, eleves = ما يفعله المتعلم, duree = المدة بالدقائق مثل 5 د، مجموعها مساوٍ لمدة الحصة), " +
        "resume = الخلاصة, evaluation = التقويم الختامي (سؤال قصير). Remplis aussi domaine, palier, oa, os, contenu en arabe. "
      : "La fiche est en français : format = ceb. ") +
    "Si la leçon porte sur une sourate, recopie le texte arabe exact avec ses voyelles.\n" +
    (court(p.programme, 10) ? "EXTRAIT DE LA PROGRESSION SUIVIE PAR L'ENSEIGNANT (à respecter ; elle n'est pas encore validée officiellement, " +
      "n'en déduis aucune référence officielle) :\n" + court(p.programme, 1500) + "\n" : "") +
    "Enregistre tout avec l'outil fiche_de_lecon (fiche + 7 parties complémentaires). " +
    "Sois concis : chaque case du tableau tient en quelques lignes, chaque partie complémentaire fait au plus 150 mots.";
}

function demandeCorrection(p: Record<string, unknown>): string {
  return CONTEXTE + `Tu aides un enseignant à corriger la copie d'un élève de ${court(p.niveau, 60)} ` +
    `(${court(p.univers, 60)}) en ${court(p.discipline, 80)}. Activité : ${court(p.activite, 40) || "Évaluation"}. ` +
    "Les photos montrent la copie, dans l'ordre des pages.\nQuestions et barème :\n" +
    (court(p.bareme, 6000) || "(non fourni : déduis les questions et propose un barème sur 10)") +
    `\n\nRédige en ${L(p.langue)} :\n1. Pour chaque question : la réponse lue, juste ou fausse, points obtenus.\n` +
    "2. Les erreurs principales.\n3. Un conseil court et encourageant.\n" +
    "Si un passage est illisible, dis-le. Ne mentionne aucun nom. " +
    "Termine par une dernière ligne exactement : NOTE : x/y (chiffres 0-9).";
}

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

function demandeEleve(p: Record<string, unknown>): string {
  const niv = court(p.niveau, 60), sujet = court(p.sujet, 200), lg = L(p.langue);
  const base = "Tu es un maître patient au Sénégal. Parle directement à l'élève, simplement, sans Markdown. ";
  switch (p.outil) {
    case "reviser":
      return base + `Explique à un élève de ${niv} la leçon « ${sujet} » en ${lg} : ce qu'il faut retenir (5 lignes), ` +
        "un exemple de la vie au Sénégal, les mots importants, 3 petites questions avec les réponses à la fin.";
    case "explique":
      return base + `Un élève de ${niv} demande : « ${court(p.question, 800)} ». Réponds en ${lg}, court, avec un exemple. ` +
        "Ne fais pas ses devoirs à sa place : explique la méthode avec un autre exemple.";
    case "exercices":
      return base + `Donne 5 exercices progressifs sur « ${sujet} » pour un élève de ${niv}, en ${lg}, ` +
        "puis une ligne « ---------- CORRIGÉ ---------- » et les corrections expliquées.";
    case "quiz":
      return base + `Crée un quiz de 5 questions à choix multiples sur « ${sujet} » pour un élève de ${niv}, en ${lg}. ` +
        'Réponds uniquement en JSON {"titre":"…","questions":[{"q":"…","choix":["…","…","…"],"bonne":0,"explication":"…"}]}.';
    default:
      throw new Error("outil_inconnu");
  }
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
  if (!["fiche", "correction", "ameliorer", "eleve", "document", "assistant"].includes(action)) return json({ erreur: "action_inconnue" }, 400);

  const db = admin();
  const { data: profil } = await db.from("profiles").select("plan, plan_expire, role").eq("id", user.id).single();
  if (["assistant", "document"].includes(action) && ["eleve", "parent"].includes(String(profil?.role))) return json({ erreur: "reserve_enseignant" }, 403);
  const plan = planActif(profil ?? { plan: "decouverte", plan_expire: null });
  const limite = QUOTAS[plan]?.[action] ?? 0;
  const { count } = await db.from("usage").select("id", { count: "exact", head: true })
    .eq("user_id", user.id).eq("action", action).gte("created_at", debutDuMois());
  if ((count ?? 0) >= limite) {
    return json({ erreur: "quota_atteint", plan, limite, utilise: count ?? 0 }, 402);
  }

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
      r = await claude([{ type: "text", text: demandeFiche(p) + references }], 8000, OUTIL_FICHE, MODELE_FICHE);
      const j = (r.json ?? extraireJson(r.texte)) as { discipline?: unknown; fiche?: unknown; sections?: unknown };
      if (!Array.isArray(j.sections) || j.sections.length < 5) throw new Error("reponse_illisible: sections");
      const fiche = (j.fiche && typeof j.fiche === "object") ? j.fiche as Record<string, unknown> : null;
      const parties = j.sections.map((s: unknown) => String(s ?? ""));
      // 8 parties pour l'application : 1 = fiche de préparation (texte), puis les 7 autres.
      const sections: unknown[] = parties.length >= 8 ? parties.slice(0, 8) : [fiche ? ficheEnTexte(fiche) : "", ...parties.slice(0, 7)];
      while (sections.length < 8) sections.push("");
      if (fiche) sections[8] = fiche; // 9e case : la fiche au format CEB (tableaux)
      resultat = { discipline: String(j.discipline ?? ""), sections };
    } else if (action === "correction") {
      const imgs = Array.isArray(p.images) ? p.images.slice(0, 4) : [];
      if (!imgs.length) return json({ erreur: "photo_manquante" }, 400);
      const blocs: Bloc[] = [];
      for (const im of imgs as { data: string; type?: string }[]) {
        const data = String(im?.data ?? "");
        if (!data || data.length > 3_000_000) return json({ erreur: "photo_trop_lourde" }, 413);
        const type = ["image/jpeg", "image/png", "image/webp"].includes(String(im.type)) ? String(im.type) : "image/jpeg";
        blocs.push({ type: "image", source: { type: "base64", media_type: type, data } });
      }
      blocs.push({ type: "text", text: demandeCorrection(p) });
      r = await claude(blocs, 2500);
      const toutes = [...r.texte.matchAll(/NOTE\s*[:：]\s*(\d+(?:[.,]\d+)?)\s*\/\s*(\d+(?:[.,]\d+)?)/gi)];
      const m = toutes[toutes.length - 1];
      const texte = m ? (r.texte.slice(0, m.index) + r.texte.slice((m.index ?? 0) + m[0].length)).trim() : r.texte.trim();
      resultat = {
        texte,
        note: m ? parseFloat(m[1].replace(",", ".")) : null,
        sur: m ? parseFloat(m[2].replace(",", ".")) : null,
      };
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

    await db.from("usage").insert({ user_id: user.id, action, tokens_entree: r.entree, tokens_sortie: r.sortie });
    return json({ ok: true, ...resultat, sources, reste: Math.max(0, limite - (count ?? 0) - 1) });
  } catch (e) {
    console.error(e);
    const msg = String((e as Error).message ?? e);
    return json({ erreur: msg.startsWith("reponse_illisible") ? "reponse_illisible" : "echec_ia" }, 502);
  }
});
