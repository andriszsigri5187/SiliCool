# SiliCool: fordítás

Nincs Gradle: a `build.sh` aapt-tal, javac-cal, dalvik-exchange-del, smali-val és apksigner-rel épít.

## Követelmények

- Android SDK platform 23 (`android.jar`), build-tools (aapt, dx-kompatibilis dalvik-exchange, zipalign, apksigner)
- JDK 17 vagy újabb
- Tesztekhez a `com.android.json` jar (`/usr/share/java/com.android.json-android-10.0.0.jar`)

## Tesztek

```
bash test.sh
```

A tesztek a tiszta Java-logikát fedik le (frissítés, csatornák, mentés, aláírás, naplók). A felületet nem tesztelik: azt telefonon kell kipróbálni.

## Próbabuild (nem kerül aláírásra)

```
rm -rf /tmp/scratch && mkdir /tmp/scratch && cp -r . /tmp/scratch/s && cd /tmp/scratch/s && ./build.sh
```

## Aláírt kiadás

A kulcs nincs a repóban. Add meg a keystore-t és a jelszót környezeti változóban:

```
KEYSTORE=/path/to/silicool-release.keystore KS_ALIAS=silicool KS_PASS="..." ./build.sh
```

A `build.sh` a `VER` változóból és a `--version-code` értékéből készíti az APK-t (`out/SiliCool-<verzió>.apk`), és frissíti a `latest.txt`-t.

A verziószámot és a versionCode-ot mindig együtt növeld: a versionCode minden kiadásnál nagyobb legyen.
