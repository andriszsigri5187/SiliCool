#!/bin/bash
# Build without Gradle. Ubuntu packages: aapt apksigner zipalign dalvik-exchange libandroid-23-java smali
# Usage: KEYSTORE=/path/key.keystore KS_ALIAS=silicool KS_PASS=... ./build.sh   (without KEYSTORE a local debug key is created)
set -e; cd "$(dirname "$0")"
JAR=/usr/lib/android-sdk/platforms/android-23/android.jar; S=app/src/main; VER=1.0.5.1.PRE.BETA
echo "${VER%%.[A-Z]*}" > latest.txt  # the app polls this small file
mkdir -p out/gen out/cls; find out -name '*.class' -delete
if [ -z "$KEYSTORE" ]; then
  KEYSTORE=debug.keystore KS_ALIAS=debug KS_PASS=android
  [ -f "$KEYSTORE" ] || keytool -genkeypair -keystore "$KEYSTORE" -storepass android -keypass android -alias debug -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Debug"
fi
export KS_PASS
aapt package -f -m -J out/gen -M $S/AndroidManifest.xml -S $S/res -A $S/assets -I $JAR --min-sdk-version 29 --target-sdk-version 33 --version-code 25 --version-name $VER -F out/u.apk
mkdir -p out/stubs; javac -Xlint:-options -source 8 -target 8 -bootclasspath $JAR -d out/stubs $(find stubs -name '*.java')  # compile-only, not packaged
javac -Xlint:-options -encoding UTF-8 -source 8 -target 8 -bootclasspath $JAR:out/stubs -d out/cls $(find $S/java out/gen -name '*.java')
dalvik-exchange --dex --min-sdk-version=26 --output=out/classes.dex out/cls
smali a --api 29 builtin-apps -o out/classes2.dex  # the author's three apps, kept as original bytecode
cp pro/classes.dex out/classes3.dex  # the paid Pro part, closed source
(cd out && aapt add u.apk classes.dex classes2.dex classes3.dex >/dev/null)
zipalign -f -p 4 out/u.apk out/a.apk
apksigner sign --ks "$KEYSTORE" --ks-key-alias "$KS_ALIAS" --ks-pass env:KS_PASS --min-sdk-version 29 --v4-signing-enabled false --out out/SiliCool-$VER.apk out/a.apk
