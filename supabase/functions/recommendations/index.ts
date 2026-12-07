// "Recommended for you" on Home.
//
// POST {} (signed-in user) → { occasion: {key, title_ar, title_en} | null,
//                              items: [{ product_id, reason_ar, reason_en }],
//                              source: "ai" | "rules" }
//
// Looks at the user's past orders (via RLS: only their own) and the current
// occasion in Cairo (Ramadan / Eid from the Hijri calendar, plus Valentine's,
// Mother's Day, New Year, summer, winter). Gemini picks from the real menu;
// if it is unavailable, a simple scoring picks instead, so Home always has
// something. Only ids that exist on the menu ever come back.

import { createClient } from "npm:@supabase/supabase-js@2";

const GEMINI_URL = "https://generativelanguage.googleapis.com/v1beta/models";
const MODELS = [
  Deno.env.get("GEMINI_RECS_MODEL") ?? "gemini-3.5-flash-lite",
  Deno.env.get("GEMINI_MODEL") ?? "gemini-4-hydrogen",
];
const COUNT = 6;

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { ...cors, "Content-Type": "application/json" } });

type Product = {
  id: string;
  name_ar: string;
  name_en: string;
  price: number;
  tags: string[];
  category: string;
};

type Occasion = { key: string; title_ar: string; title_en: string; tags: string[]; categories: string[] };
type Item = { product_id: string; reason_ar: string; reason_en: string };

// ---------------------------------------------------------------------------
// Occasion (Cairo time)
// ---------------------------------------------------------------------------

function cairoParts(date: Date, calendar?: string) {
  const parts = new Intl.DateTimeFormat("en-u-ca-" + (calendar ?? "gregory") + "-nu-latn", {
    timeZone: "Africa/Cairo",
    year: "numeric",
    month: "numeric",
    day: "numeric",
  }).formatToParts(date);
  const get = (t: string) => Number(parts.find((p) => p.type === t)?.value);
  return { month: get("month"), day: get("day") };
}

function currentOccasion(now = new Date()): Occasion | null {
  const hijri = cairoParts(now, "islamic-umalqura");
  const g = cairoParts(now);
  // Hijri: Ramadan is month 9 (and the last week of Sha'ban), Eid al-Fitr 1–3
  // Shawwal, Eid al-Adha 9–13 Dhu al-Hijjah.
  // Eid first: its run-up overlaps the last days of Ramadan.
  if ((hijri.month === 9 && hijri.day >= 27) || (hijri.month === 10 && hijri.day <= 4)) {
    return { key: "eid_fitr", title_ar: "عيد الفطر", title_en: "Eid al-Fitr", tags: ["eid"], categories: ["bakery", "oriental"] };
  }
  if (hijri.month === 9 || (hijri.month === 8 && hijri.day >= 24)) {
    return { key: "ramadan", title_ar: "رمضان كريم", title_en: "Ramadan Kareem", tags: ["ramadan"], categories: ["oriental"] };
  }
  if (hijri.month === 12 && hijri.day >= 5 && hijri.day <= 13) {
    return { key: "eid_adha", title_ar: "عيد الأضحى", title_en: "Eid al-Adha", tags: ["eid"], categories: ["oriental", "bakery"] };
  }
  if (g.month === 2 && g.day >= 5 && g.day <= 14) {
    return { key: "valentine", title_ar: "عيد الحب", title_en: "Valentine's Day", tags: ["valentine", "strawberry", "chocolate"], categories: ["cakes", "gateaux"] };
  }
  if (g.month === 3 && g.day >= 12 && g.day <= 21) {
    return { key: "mothers_day", title_ar: "عيد الأم", title_en: "Mother's Day", tags: ["birthday", "cream_cheese"], categories: ["cakes"] };
  }
  if ((g.month === 12 && g.day >= 20) || (g.month === 1 && g.day <= 2)) {
    return { key: "new_year", title_ar: "رأس السنة", title_en: "New Year", tags: ["chocolate", "birthday"], categories: ["cakes", "gateaux"] };
  }
  if (g.month >= 6 && g.month <= 9) {
    return { key: "summer", title_ar: "حر الصيف", title_en: "Summer", tags: ["mango", "fruit", "scoops"], categories: ["ice_cream"] };
  }
  if (g.month >= 11 || g.month <= 2) {
    return { key: "winter", title_ar: "دفا الشتا", title_en: "Winter", tags: ["chocolate", "nuts"], categories: ["oriental", "gateaux"] };
  }
  return null;
}

// ---------------------------------------------------------------------------
// Rule-based picks (fallback, and the safety net for the AI picks)
// ---------------------------------------------------------------------------

const categoryAr: Record<string, string> = {
  gateaux: "الجاتوه",
  oriental: "الحلويات الشرقي",
  cakes: "التورت",
  ice_cream: "الآيس كريم",
  bakery: "المخبوزات",
};
const categoryEn: Record<string, string> = {
  gateaux: "gateaux",
  oriental: "oriental sweets",
  cakes: "cakes",
  ice_cream: "ice cream",
  bakery: "baked goods",
};

function rulePicks(menu: Product[], history: Map<string, number>, occasion: Occasion | null): Item[] {
  const byCategory = new Map<string, number>();
  for (const p of menu) {
    const n = history.get(p.id) ?? 0;
    if (n) byCategory.set(p.category, (byCategory.get(p.category) ?? 0) + n);
  }
  const favourite = [...byCategory.entries()].sort((a, b) => b[1] - a[1])[0]?.[0];

  const scored = menu.map((p) => {
    let score = 0;
    let reason: [string, string] = ["من الأكتر طلباً عندنا", "One of our most loved"];
    if (p.tags.includes("featured")) score += 1;
    if (favourite && p.category === favourite) {
      score += 2;
      reason = [`عشان بتحب ${categoryAr[p.category]}`, `Because you love ${categoryEn[p.category]}`];
    }
    if (occasion && (p.tags.some((t) => occasion.tags.includes(t)) || occasion.categories.includes(p.category))) {
      score += p.tags.some((t) => occasion.tags.includes(t)) ? 3 : 1.5;
      reason = [`مناسبة لـ ${occasion.title_ar}`, `Perfect for ${occasion.title_en}`];
    }
    if ((history.get(p.id) ?? 0) >= 2) score += 0.5; // a favourite worth repeating
    return { p, score, reason };
  });
  scored.sort((a, b) => b.score - a.score || a.p.price - b.p.price);

  // Keep some variety: at most two from the same category.
  const picked: Item[] = [];
  const perCategory = new Map<string, number>();
  for (const s of scored) {
    if ((perCategory.get(s.p.category) ?? 0) >= 2) continue;
    perCategory.set(s.p.category, (perCategory.get(s.p.category) ?? 0) + 1);
    picked.push({ product_id: s.p.id, reason_ar: s.reason[0], reason_en: s.reason[1] });
    if (picked.length === COUNT) break;
  }
  return picked;
}

// ---------------------------------------------------------------------------
// AI picks
// ---------------------------------------------------------------------------

async function aiPicks(
  apiKey: string,
  menu: Product[],
  history: Map<string, number>,
  occasion: Occasion | null,
): Promise<Item[] | null> {
  const ordered = menu
    .filter((p) => history.has(p.id))
    .map((p) => `${p.name_ar} (${categoryEn[p.category]}) × ${history.get(p.id)}`);
  const prompt = `You pick ${COUNT} products for the "Recommended for you" row of a patisserie app (Sukkar, Egypt).

Occasion now: ${occasion ? `${occasion.title_en} (${occasion.key})` : "none in particular"}.
What this customer ordered before: ${ordered.length ? ordered.join("; ") : "nothing yet (new customer)"}.

Menu (id | Arabic name | category | tags | price EGP):
${menu.map((p) => `${p.id} | ${p.name_ar} | ${p.category} | ${p.tags.join(",")} | ${p.price}`).join("\n")}

Rules:
- Use only ids from the menu above. Exactly ${COUNT} different products.
- Mix: things that fit the occasion, things close to what they like, and one or two new things to try. Avoid more than two from one category.
- Each reason is short (max 6 words) and specific, in Egyptian Arabic (reason_ar) and English (reason_en), e.g. "عشان بتحب الكنافة", "مناسبة لدفا الشتا".
- Answer with JSON only: {"items":[{"product_id":"...","reason_ar":"...","reason_en":"..."}]}`;

  for (const model of MODELS) {
    try {
      const res = await fetch(`${GEMINI_URL}/${model}:generateContent`, {
        method: "POST",
        headers: { "Content-Type": "application/json", "x-goog-api-key": apiKey },
        body: JSON.stringify({
          contents: [{ role: "user", parts: [{ text: prompt }] }],
          generationConfig: { responseMimeType: "application/json" },
        }),
      });
      if (!res.ok) {
        console.error(`gemini ${model} ${res.status}: ${(await res.text()).slice(0, 300)}`);
        continue;
      }
      const data = await res.json();
      const text = (data?.candidates?.[0]?.content?.parts ?? [])
        .filter((p: Record<string, unknown>) => typeof p.text === "string" && !p.thought)
        .map((p: Record<string, unknown>) => p.text)
        .join("")
        .replace(/^```(?:json)?|```$/g, "")
        .trim();
      const parsed = JSON.parse(text);
      return Array.isArray(parsed?.items) ? parsed.items : null;
    } catch (e) {
      console.error(`gemini ${model}`, e);
    }
  }
  return null;
}

// ---------------------------------------------------------------------------
// Handler
// ---------------------------------------------------------------------------

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "method_not_allowed" }, 405);

  const db = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_ANON_KEY")!, {
    global: { headers: { Authorization: req.headers.get("Authorization") ?? "" } },
  });

  try {
    const [{ data: products, error: menuError }, { data: lines, error: historyError }] = await Promise.all([
      db.from("products").select("id, name_ar, name_en, price, tags, categories(slug)").eq("is_available", true),
      // RLS returns only this user's own order lines.
      db.from("order_items").select("product_id, qty").limit(500),
    ]);
    if (menuError) throw menuError;
    if (historyError) throw historyError;

    const menu: Product[] = (products ?? []).map((p) => ({
      id: p.id,
      name_ar: p.name_ar,
      name_en: p.name_en,
      price: Number(p.price),
      tags: p.tags ?? [],
      category: (p.categories as { slug?: string } | null)?.slug ?? "",
    }));
    const history = new Map<string, number>();
    for (const l of lines ?? []) history.set(l.product_id, (history.get(l.product_id) ?? 0) + Number(l.qty));

    const occasion = currentOccasion();
    const known = new Set(menu.map((p) => p.id));
    const fallback = rulePicks(menu, history, occasion);

    let source: "ai" | "rules" = "rules";
    let items = fallback;
    const apiKey = Deno.env.get("GEMINI_API_KEY");
    if (apiKey) {
      const ai = await aiPicks(apiKey, menu, history, occasion);
      const valid: Item[] = [];
      const seen = new Set<string>();
      for (const it of ai ?? []) {
        const id = String(it?.product_id ?? "");
        if (!known.has(id) || seen.has(id)) continue;
        seen.add(id);
        valid.push({
          product_id: id,
          reason_ar: String(it.reason_ar ?? "").slice(0, 60),
          reason_en: String(it.reason_en ?? "").slice(0, 60),
        });
        if (valid.length === COUNT) break;
      }
      if (valid.length >= 4) {
        // Top up from the rules if the model returned fewer than asked.
        for (const f of fallback) {
          if (valid.length === COUNT) break;
          if (!seen.has(f.product_id)) valid.push(f);
        }
        items = valid;
        source = "ai";
      }
    }

    return json({
      occasion: occasion && { key: occasion.key, title_ar: occasion.title_ar, title_en: occasion.title_en },
      items,
      source,
    });
  } catch (e) {
    console.error(e);
    return json({ error: "internal" }, 500);
  }
});
