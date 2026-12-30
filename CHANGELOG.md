# Changelog

## 4.200.1.0.BETA

- **Rendszeralkalmazás-modul:** root mellett a Bemutató root-ellenőrzés lépésén felajánlja a SiliCool Magisk-modulját (systemless). Eszközön még nincs tesztelve.
- **Egyéb:** a 4.200.0.10.BETA változásai érvényben maradnak, a teljes lista a kiadási jegyzetben van.

## 4.200.0.10.BETA

- **DSU Váltó:** GSI betöltésekor automatikus adatterület a szabad helyhez igazítva; ha nem sikerül, a figyelmeztetés leírja, miért.
- **Egyéb:** a 4.200.0.9.BETA változásai érvényben maradnak, a teljes lista a kiadási jegyzetben van.

## 4.200.0.9.BETA

- **Pro-kód:** a Beállítások Pro kártyáján beírható a PRO- kód, helyben ellenőrzi a kódlistával; sikeres kódnál a Pro aktív.
- **Egyéb:** a 4.200.0.8 változásai érvényben maradnak, a teljes lista a kiadási jegyzetben van.

## 4.200.0.8

- **Bemutató:** új kinézet (fejléc, lépéssáv, ikonok, kártya- és gombstílus), a szövegek változatlanok.
- **Egyéb:** a 4.200.0.7 változásai érvényben maradnak, a teljes lista a kiadási jegyzetben van.

## 4.200.0.7

- **Profil:** a készítő neve javítva: andriszsigri5187.
- **Egyéb:** az 4.200.0.6 leírása változatlan, a teljes lista a kiadási jegyzetben van.

## 4.200.0.6

- **Profil:** új Készülék sor (telefon, chip, Android), a részletek a Rendszerinformáció oldalon.
- **Egyéb:** a 4.200.0.5 leírása változatlan, lásd alább.

## 4.200.0.5

- **Kezdőlap:** új fejléc, eszközkártya, gyűrűs órajel-kijelző, CPU / GPU / RAM / hőmérséklet kártyák, akkumulátor-sor, gyorscsempék.
- **Gaming:** játékfejléc, statisztika-rács, Játék mód, Játékok kártya, FPS-monitor.
- **Chip:** Chip Center fejléc, CPU / GPU / NPU / Rendszer szegmensek, Teljesítményvezérlés, CPU-profilok.
- **Profil és Beállítások:** új elrendezés, Pro-licenc állapot, Beállítások fejléc a logóval és a verzióval.
- **Alsó sáv:** Kezdőlap, Chip, Gaming, Eszközök, Profil.
- **Témák:** minden téma ideiglenesen ingyenes.
- **Torch Level és Töltés Hő:** új színpaletta, a működés változatlan.
- **Javítások:** indítási összeomlás, levágott CPU/RAM-értékek, a frissítési sáv takarása.
- **Még nincs kész:**
  - A Frissítés ablak fejléce és az Újdonságok kártya még a régi elrendezés.
  - A Chip CPU-beállítások (governor, frekvenciakorlát, magkezelés) hiányoznak, mert nincs hozzájuk adat.
  - Az FPS-monitor „–” értéket mutat, mert nincs élő FPS-adat.
  - A DSU Váltó és a Pro változatlan. A Pro-licenc még nincs összekötve a Pro résszel.

## 4.100.2.0

- **Indítás:** boot animáció (GIF), egyszer lejátszódik indításkor.
- **Ikon:** új SiliCool app-ikon.
- **Indítás:** a boot animáció mp4-ből fut teljes képernyőn.
- **Stílus (részleges):** sötét üveges kártyák, piros kiemelés, Kezdőlap csempék 4 oszlopban.

## 4.100.1.3

- **Alsó sáv:** Kezdőlap, Chip, Gaming, Frissítés, Profil. Az Eszközök a Profil oldalon van.
- **Indítás:** rövid bemutató a logóval és a verzióval.
- **Profil oldal:** Profilok, Eszközök (Modulkezelő, DSU, Monitor, Naplók stb.) és a készítő neve.

## 4.100.0.2

Új: automatikus terhelés-profil a Profilok oldalon.

- **Automatikus profil:** alapból Hűvös. Ha a legterheltebb CPU-mag 15 mp-ig 70% fölött van, Közepesre vált; 40% alatt 60 mp után visszaáll Hűvösre. Forró chipnél nem lép feljebb, a hőkorlát a felső határ.
- **Kézi választás:** egy kézzel választott profil után az automatika szünetel, amíg a kapcsolót újra be nem kapcsolod.
- **Shizuku:** csak a terhelést és a hőmérsékletet olvassa; a magokat root nélkül nem állítja.

## 4.100.0.0.BETA (BETA)

Új: chipközpont NPU / AI oldallal, három megjelenési stílus, új alsó sáv, Profil oldal, bővített Update Center.

- **Alsó sáv:** Kezdőlap, Chip, Gaming, Profilok, Frissítés, Profil. Az Eszközök a Kezdőlap kártyájáról érhető el.
- **Chip:** CPU, GPU, Hőmérséklet és új NPU / AI szegmens. Az NPU-oldal csak azt mutatja, amit a készüléken ténylegesen talál; ha nincs adat, ezt írja ki.
- **Megjelenés:** SiliCool 2.x Classic (sima háttér), 4.0 Classic (a jelenlegi), 4.1 Neon (erős neon-keret). A stílus újraindítás után is megmarad.
- **Update Center:** csatorna, kiadás dátuma, APK-méret, külön újdonság- és hibajavítás-szakasz. A frissítésről szóló felugró ablak megszűnt; a csengő jelzi, és az Update Center-ben lehet frissíteni.
- **Csatornák:** STABLE, BETA és PRE-BETA egymástól függetlenek. A STABLE nem kap bétát, a BETA nem kap PRE-BETA-t.
- **Profil oldal:** fiók, aktív csatorna, alkalmazásverzió, tesztelői státusz, beállítások.

Javítás: a frissítési ablak „Vissza” gombja nem takarja el a címet; a tesztelői próba a felugró ablak helyett értesítést küld.

## 4.0.8.6

- Titkos színséma: a Rendszerinformáció „Verzió” sorát hétszer megkoppintva (újraindítás után látszik).

## 4.0.8.5

- Az Eszközök fül egyetlen kategória; az oldalsáv megszűnt.

## 4.0.8.4

- Teljes Backup és Restore (egyéb appok, gyorsgomb, csatorna, frissítés-beállítások).
- Rendszerinfó: élő CPU/GPU órajelek, root és SELinux adatok.
- Naplóexport a Letöltések/SiliCool mappába.

## 4.0.8.3 és korábbi

A 4.0 felület, a biztonsági és diagnosztikai központ, az FPS-monitor, a frissítési csatornák és a mentés. A részletek a korábbi kiadási jegyzetekben vannak.
