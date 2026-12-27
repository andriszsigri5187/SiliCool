// SiliCool Pro: Telegram Stars fizetés és licenc-kiadás. Csak a szerveren fut.
// A bot-token, a webhook-titok és a privát kulcs Firebase secret, nem kerül az APK-ba.
const { onRequest } = require("firebase-functions/v2/https");
const { defineSecret } = require("firebase-functions/params");
const admin = require("firebase-admin");
const crypto = require("crypto");

admin.initializeApp();
const db = admin.firestore();

const BOT_TOKEN = defineSecret("TELEGRAM_BOT_TOKEN");
const WEBHOOK_SECRET = defineSecret("TELEGRAM_WEBHOOK_SECRET");
const LICENSE_KEY = defineSecret("LICENSE_PRIVATE_KEY");

const BOT_USERNAME = "SILICOOL_BOT_NAME"; // a BotFather-ben adott felhasználónév, @ nélkül
const DAY = 86400;
const GRACE_DAYS = 3;     // havi előfizetésnél türelmi idő a megújítás után
const TOKEN_DAYS = 7;     // egyszeri csomagnál a token rövid, a kliens újrakéri
const LINK_MINUTES = 10;  // az összekötő kód élettartama
const CODE_ALPHABET = "ABCDEFGHJKMNPQRSTUVWXYZ23456789"; // zavaró karakterek (0, O, 1, I, L) nélkül

// Csomagok. A Stars-összeg az aktuális árfolyamtól függetlenül fix Stars-szám.
const PACKS = {
  monthly: { title: "SiliCool Pro – havi", description: "30 napos Pro-hozzáférés", stars: 160, subscription: true },
  lifetime: { title: "SiliCool Pro – egyszeri", description: "Örök Pro-hozzáférés", stars: 1300, subscription: false },
};
const COMMANDS = { "/havi": "monthly", "/egyszeri": "lifetime" };

function httpErr(status) {
  const e = new Error("auth");
  e.status = status;
  return e;
}

async function tg(method, body) {
  const r = await fetch(`https://api.telegram.org/bot${BOT_TOKEN.value()}/${method}`, {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify(body),
  });
  const j = await r.json();
  if (!j.ok) throw new Error(`${method}: ${j.description}`);
  return j.result;
}

const say = (chatId, text) => tg("sendMessage", { chat_id: chatId, text });

async function sendInvoice(chatId, pkg) {
  const p = PACKS[pkg];
  const body = {
    chat_id: chatId,
    title: p.title,
    description: p.description,
    payload: pkg,
    provider_token: "", // Stars-nál üres
    currency: "XTR",
    prices: [{ label: p.title, amount: p.stars }],
  };
  if (p.subscription) body.subscription_period = 30 * DAY; // a Bot API 30 napos periódust vár XTR-nél
  await tg("sendInvoice", body);
}

// Telegram webhook: fizetés-jóváhagyás, sikeres fizetés, parancsok.
exports.telegramWebhook = onRequest({ secrets: [BOT_TOKEN, WEBHOOK_SECRET] }, async (req, res) => {
  if (req.get("x-telegram-bot-api-secret-token") !== WEBHOOK_SECRET.value()) return res.status(403).end();
  const u = req.body || {};
  try {
    if (u.pre_checkout_query) {
      const q = u.pre_checkout_query;
      const p = PACKS[q.invoice_payload];
      const ok = !!p && q.currency === "XTR" && q.total_amount === p.stars;
      await tg("answerPreCheckoutQuery", ok
        ? { pre_checkout_query_id: q.id, ok: true }
        : { pre_checkout_query_id: q.id, ok: false, error_message: "Ez a csomag most nem elérhető." });
    } else if (u.message && u.message.successful_payment) {
      await onPaid(u.message);
    } else if (u.message && typeof u.message.text === "string") {
      await onText(u.message);
    }
    res.status(200).end();
  } catch (e) {
    console.error(e);
    res.status(500).end(); // a Telegram újrapróbálja
  }
});

async function onText(m) {
  const text = m.text.trim();
  if (text.startsWith("/start ")) return onStartLink(m, text.slice(7).trim());
  if (COMMANDS[text]) {
    const link = await db.doc(`telegram_links/${m.from.id}`).get();
    if (!link.exists) return say(m.chat.id, "Előbb kösd össze az appot: az appban nyisd meg a Pro összekötést.");
    return sendInvoice(m.chat.id, COMMANDS[text]);
  }
  return say(m.chat.id, "Parancsok: /havi (30 napos előfizetés), /egyszeri (örök Pro).");
}

async function onStartLink(m, code) {
  const ref = db.doc(`link_codes/${code}`);
  const snap = await ref.get();
  const now = Math.floor(Date.now() / 1000);
  if (!snap.exists || snap.get("expires") < now) {
    return say(m.chat.id, "A kód lejárt vagy érvénytelen. Kérj újat az appban.");
  }
  await db.doc(`telegram_links/${m.from.id}`).set({ uid: snap.get("uid"), linkedAt: now });
  await ref.delete();
  return say(m.chat.id, "Összekötve. Válassz csomagot: /havi vagy /egyszeri");
}

async function onPaid(m) {
  const sp = m.successful_payment;
  const pkg = sp.invoice_payload;
  const link = await db.doc(`telegram_links/${m.from.id}`).get();
  if (!link.exists || !PACKS[pkg]) {
    // Nincs összekötött fiók: a Stars-ot vissza kell téríteni, különben a vásárló pénzt veszítene.
    await tg("refundStarPayment", { user_id: m.from.id, telegram_payment_charge_id: sp.telegram_payment_charge_id });
    return say(m.chat.id, "Nincs összekötött fiókod, a Stars-ot visszatérítettük. Kösd össze az appot, aztán vásárolj újra.");
  }
  const now = Math.floor(Date.now() / 1000);
  const expires = PACKS[pkg].subscription ? now + 30 * DAY + GRACE_DAYS * DAY : null;
  await db.doc(`licenses/${link.get("uid")}`).set({
    package: pkg,
    expires,
    telegram_id: m.from.id,
    charge_id: sp.telegram_payment_charge_id,
    updated: now,
  }, { merge: true });
  return say(m.chat.id, pkg === "monthly" ? "Köszönjük! A havi Pro aktív." : "Köszönjük! Az örök Pro aktív.");
}

function b64url(buf) {
  return Buffer.from(buf).toString("base64url");
}

// Token: base64url(JSON {pkg, exp}) + "." + base64url(ECDSA P-256 DER aláírás). Az app ezt a formátumot ellenőrzi.
function signLicense(pkg, expSec) {
  const payload = Buffer.from(JSON.stringify({ pkg, exp: expSec }));
  const sig = crypto.sign("sha256", payload, LICENSE_KEY.value());
  return `${b64url(payload)}.${b64url(sig)}`;
}

async function uidFrom(req) {
  const h = req.get("authorization") || "";
  if (!h.startsWith("Bearer ")) throw httpErr(401);
  const t = await admin.auth().verifyIdToken(h.slice(7));
  return t.uid;
}

// Az app ezzel kér összekötő kódot, majd a t.me linkkel megnyitja a botot.
exports.createLinkCode = onRequest(async (req, res) => {
  try {
    const uid = await uidFrom(req);
    const bytes = crypto.randomBytes(8);
    const code = Array.from(bytes).map((b) => CODE_ALPHABET[b % CODE_ALPHABET.length]).join("");
    const expires = Math.floor(Date.now() / 1000) + LINK_MINUTES * 60;
    await db.doc(`link_codes/${code}`).set({ uid, expires });
    res.json({ code, url: `https://t.me/${BOT_USERNAME}?start=${code}` });
  } catch (e) {
    res.status(e.status || 401).json({ error: "auth" });
  }
});

// Az app ezzel kéri a tokent. Havi csomagnál a token lejárata az előfizetés vége (+ türelmi idő).
exports.getLicense = onRequest({ secrets: [LICENSE_KEY] }, async (req, res) => {
  try {
    const uid = await uidFrom(req);
    const now = Math.floor(Date.now() / 1000);
    const snap = await db.doc(`licenses/${uid}`).get();
    if (!snap.exists) return res.json({ token: null });
    const { package: pkg, expires } = snap.data();
    if (pkg === "lifetime") return res.json({ token: signLicense("lifetime", now + TOKEN_DAYS * DAY) });
    if (pkg === "monthly" && expires > now) return res.json({ token: signLicense("monthly", expires) });
    return res.json({ token: null });
  } catch (e) {
    res.status(e.status || 401).json({ error: "auth" });
  }
});
