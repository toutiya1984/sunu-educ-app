// SUNU ÉDUC — fonction « paiement-retour » (version en un seul fichier pour l'éditeur Supabase)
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
  pilote: { fiche: 100, correction: 200, ameliorer: 300, eleve: 300, document: 50, assistant: 200 },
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

// Fonction « paiement-retour » : appelée par PayDunya après un paiement (notification),
// et par le navigateur de l'utilisateur au retour de la page de paiement.
// On ne fait jamais confiance au message reçu : on redemande toujours le statut à PayDunya.
// À déployer avec --no-verify-jwt (PayDunya n'envoie pas de jeton Supabase).

/** Cherche le jeton de facture dans l'adresse ou dans le corps (JSON ou formulaire). */
async function trouverJeton(req: Request): Promise<string | null> {
  const url = new URL(req.url);
  const q = url.searchParams.get("token");
  if (q) return q;
  if (req.method !== "POST") return null;
  const brut = await req.text();
  try {
    const j = JSON.parse(brut);
    return j?.data?.invoice?.token ?? j?.invoice?.token ?? j?.invoice_token ?? j?.token ?? null;
  } catch {
    const f = new URLSearchParams(brut);
    return f.get("data[invoice][token]") ?? f.get("invoice_token") ?? f.get("token");
  }
}

async function confirmer(token: string): Promise<boolean> {
  const r = await fetch(`${PAYDUNYA_BASE}/checkout-invoice/confirm/${encodeURIComponent(token)}`, {
    headers: enTetesPaydunya(),
  });
  const d = await r.json().catch(() => ({}));
  if (d.status !== "completed") return false;

  const db = admin();
  const { data: p } = await db.from("paiements").select("*").eq("token", token).single();
  if (!p) return false;
  if (p.statut === "paye") return true; // déjà traité
  const offre = OFFRES[p.offre];
  const montantPaye = Number(d.invoice?.total_amount ?? d.invoice?.amount ?? p.montant);
  if (!offre || montantPaye < p.montant) return false;

  // Prolonge l'offre à partir de la date la plus tardive : aujourd'hui ou la fin de l'offre en cours.
  const { data: prof } = await db.from("profiles").select("plan, plan_expire").eq("id", p.user_id).single();
  const maintenant = Date.now();
  const fin = prof?.plan === offre.plan && prof?.plan_expire ? Math.max(maintenant, Date.parse(prof.plan_expire)) : maintenant;
  const nouvelleFin = new Date(fin + offre.jours * 86400000).toISOString();

  const { data: maj } = await db.from("paiements").update({ statut: "paye", paid_at: new Date().toISOString() })
    .eq("id", p.id).eq("statut", "en_attente").select("id");
  if (maj?.length) {
    await db.from("profiles").update({ plan: offre.plan, plan_expire: nouvelleFin }).eq("id", p.user_id);
  }
  return true;
}

Deno.serve(async (req) => {
  // GET = le navigateur de l'utilisateur revient de PayDunya ; POST = notification de PayDunya.
  const retourNavigateur = req.method === "GET";
  const token = await trouverJeton(req);
  let ok = false;
  if (token) {
    try { ok = await confirmer(token); } catch (e) { console.error(e); }
  }
  if (retourNavigateur) {
    return Response.redirect(`${APP_URL}/#/offres?${ok ? "paye=1" : "attente=1"}`, 303);
  }
  return new Response(ok ? "ok" : "en attente", { status: 200 });
});
