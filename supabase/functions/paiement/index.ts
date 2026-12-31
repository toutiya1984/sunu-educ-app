// SUNU ÉDUC — fonction « paiement » (version en un seul fichier pour l'éditeur Supabase)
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

// Fonction « paiement » : crée une facture PayDunya (Wave, Orange Money, Free Money, carte)
// et renvoie l'adresse de la page de paiement.

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ erreur: "methode" }, 405);

  const user = await utilisateur(req);
  if (!user) return json({ erreur: "non_connecte" }, 401);

  let corps: { offre?: string };
  try { corps = await req.json(); } catch { return json({ erreur: "requete_invalide" }, 400); }
  const code = String(corps.offre ?? "");
  const offre = OFFRES[code];
  if (!offre) return json({ erreur: "offre_inconnue" }, 400);

  const db = admin();
  const { data: p, error } = await db.from("paiements")
    .insert({ user_id: user.id, offre: code, montant: offre.montant }).select("id").single();
  if (error || !p) return json({ erreur: "base" }, 500);

  const retour = `${Deno.env.get("SUPABASE_URL")}/functions/v1/paiement-retour`;
  const r = await fetch(`${PAYDUNYA_BASE}/checkout-invoice/create`, {
    method: "POST",
    headers: enTetesPaydunya(),
    body: JSON.stringify({
      invoice: {
        total_amount: offre.montant,
        description: offre.nom,
        items: { item_0: { name: offre.nom, quantity: 1, unit_price: String(offre.montant), total_price: String(offre.montant) } },
      },
      store: { name: "SUNU ÉDUC" },
      custom_data: { paiement_id: p.id },
      actions: {
        callback_url: retour,
        return_url: retour, // le navigateur revient en GET, avec ?token=… ajouté par PayDunya
        cancel_url: `${APP_URL}/#/offres?annule=1`,
      },
    }),
  });
  const d = await r.json().catch(() => ({}));
  if (d.response_code !== "00" || !d.token) {
    console.error("PayDunya", d);
    await db.from("paiements").update({ statut: "annule" }).eq("id", p.id);
    return json({ erreur: "paydunya" }, 502);
  }
  await db.from("paiements").update({ token: d.token }).eq("id", p.id);
  return json({ ok: true, url: d.response_text });
});
