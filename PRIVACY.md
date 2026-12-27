# Adatkezelés / Privacy

## Magyar

A SiliCool fiók nélkül is használható. **Fiók nélkül az app semmilyen adatot nem küld el rólad.** A frissítést és a tesztelői kódok listáját a GitHubról tölti le, ilyenkor a GitHub, mint minden weboldal, látja az IP-címedet.

Fiók csak a tesztelői szintekhez (Béta, Fejlesztői) kell. Ekkor ez kerül a Google Firebase szerverére:

- az email címed és egy véletlen azonosító; a jelszavadat a Google kezeli, a készítő nem látja
- a saját és átírt profiljaid, a játéklistád és a leállítandó appok listája, az erősségek, a hőküszöb, a téma, a nyelv és a tesztelői kódod lenyomata és szintje

Ha a Telegram-botnál (@silicool_test_bot) jelentkezel, a bot a Telegram-azonosítódat, nevedet, a válaszaidat és a kapott kódot a készítő saját eszközén tárolja, a jelentkezések kezeléséhez. Törlés a botnak írt `/torles` paranccsal. A Telegram a saját szabályai szerint kezeli az üzeneteket.

A játékstatisztika (Pro) játék közben félpercenként feljegyzi a játék nevét, a hőfokot, a profilt és az akku töltöttségét, csak feloldás után. Ez csak a telefonodon van, 90 nap után törlődik, és az appkal együtt is eltűnik. A Pro feloldásához fiók kell: a Firebase-ben tárolódik az emailed, a fiók azonosítód, a kódod lenyomata és a telefonod véletlen azonosítója, hogy egy kód egyszerre csak egy telefonon működjön. Ha a boton keresztül kódot veszel, a bot a fizetés azonosítóját is megőrzi, hogy vissza lehessen téríteni; a kártyaadatokat csak a Telegram és a fizetési szolgáltató látja.

**Mire kell a fiók:** csak arra, hogy telefonváltáskor visszakapd ezeket. Nincs reklám, követés vagy eladás.
**Ki látja:** más felhasználó nem. A készítő a Firebase kezelőfelületén hozzáfér, a Google pedig szolgáltatóként tárolja.
**Meddig:** amíg nem törlöd. Az appban: Beállítások → Tesztelői fiók → Fiók törlése. Ez a fiókot és a mentést is azonnal törli.
**Kérdés, kérés:** Telegramon: https://t.me/andriszsigri5187

## English

SiliCool works without an account. **Without one the app sends no data about you.** It downloads update information and the tester code list from GitHub, which sees your IP address like any website does.

Only the tester levels (Beta, Developer) need an account. In that case these are stored on Google Firebase:

- your email address and a random ID; Google handles your password, the developer cannot see it
- your own and edited profiles, game list, list of apps to stop, strengths, heat limit, theme, language and a hash and the level of your tester code

If you apply through the Telegram bot (@silicool_test_bot), it stores your Telegram ID, name, answers and the code you got on the developer's own device, to handle applications. Send `/delete` to the bot to remove them. Telegram handles messages under its own policy.

The game statistics (Pro) record the game's name, the temperature, the profile and the battery level every 30 seconds while you play, only after it is unlocked. This is only on your phone, is deleted after 90 days, and disappears when you uninstall the app. Unlocking Pro needs an account: Firebase stores your email, account ID, a hash of your Pro code and a random ID of your phone, so that one code works on one phone at a time. If you buy a code through the bot, it also keeps the payment ID so the payment can be refunded; only Telegram and the payment provider see your card details.

**Purpose of the account:** only to give these back to you on a new phone. No ads, tracking or selling.
**Who can see it:** no other user. The developer has access through the Firebase console, and Google stores it as the provider.
**How long:** until you delete it. In the app: Settings → Tester account → Delete account. This removes the account and the backup right away.
**Questions or requests:** on Telegram: https://t.me/andriszsigri5187
