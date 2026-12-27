# SiliCool Pro – szerver telepítés

Ez a mappa a Cloud Functions-kód, a Firestore-szabályok és a telepítési lépések. Nem fut az APK-ban.

## 0. Előkészítés
- A Firebase-projektben kell a **Blaze** csomag (a Cloud Functions-höz).
- `npm i -g firebase-tools`, majd `firebase login`, és `firebase use <projekt-azonosító>` a `server/` mappában.
- A `functions/index.js` 15. sorában a `BOT_USERNAME` legyen a bot felhasználóneve, @ nélkül.

## 1. Telegram-bot
- A Telegramban a `@BotFather`-nél: `/newbot`. A kapott tokent csak a következő lépésben add meg, nem másold sehova.

## 2. Secret-ek (nem kerülnek a kódba)
```
firebase functions:secrets:set TELEGRAM_BOT_TOKEN          # a BotFather-token
firebase functions:secrets:set TELEGRAM_WEBHOOK_SECRET     # véletlen: openssl rand -hex 24
```

## 3. Licenc-kulcspár (csak a szerveren)
```
openssl ecparam -name prime256v1 -genkey -noout -out license-private.pem
firebase functions:secrets:set LICENSE_PRIVATE_KEY < license-private.pem
openssl ec -in license-private.pem -pubout -outform DER | base64 -w0   # ez a publikus kulcs
rm license-private.pem
```
A publikus kulcs (a kimenet) bekerül az appba: `Entitlement.PUBLIC_KEY`. A privát kulcs csak a secret-ben van.

## 4. Deploy
```
firebase deploy --only functions,firestore:rules
```
A deploy után a kimenetben megjelenik a három függvény URL-je: `telegramWebhook`, `createLinkCode`, `getLicense`.

## 5. Webhook beállítása
A Telegram-hívást érdemes környezeti változóval futtatni, hogy a token ne kerüljön a shell-előzményekbe:
```
curl -F "url=<telegramWebhook URL>" -F "secret_token=<TELEGRAM_WEBHOOK_SECRET>" \
  "https://api.telegram.org/bot$BOT_TOKEN/setWebhook"
```

## 6. Ellenőrzés
- Nyisd meg a botot, küldj `/havi`-t: kötelező előbb az appból összekötni (`createLinkCode` → t.me link).
- Teszt-fizetés után a `licenses/<uid>` dokumentumnak létre kell jönnie.
- A `getLicense` hívásra az app által kapott token az `Entitlement` osztállyal ellenőrizhető.

## Még nincs kész (következő lépések)
- Coin-műveletek szerver-oldalon (napi bónusz, jóváírás) és a `users/{uid}` szabályai.
- Visszatérítés és lemondás kezelése (`refunded_payment` frissítések). Jelenleg a visszatérítés kézzel a bot-API-n keresztül történik.
- A Stars-ár és a Telegram fejlesztői feltételei: még ellenőrizendők (lásd `licencia-terv.md`).
