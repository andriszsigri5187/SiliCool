#!/bin/bash
# Runs the engine tests on a fake sysfs tree. mksh (Android's shell) is recommended.
set -e; cd "$(dirname "$0")"; T=$(mktemp -d); S=app/src/main/java/hu/andris/silicool
J=/usr/share/java/com.android.json-android-10.0.0.jar  # apt: libandroid-json-java
javac -encoding UTF-8 -cp "$J" -d "$T" $S/{L,RootShell,Engine,Turbo,Charge,Stress,SelfCheck,Tweaks,Updater,Feedback,Pass,Trace,Presets,Cloud,Backup,Modules,AppTools,Monitor,Slots,ChargeSpeed,Coins,Es,EsA,EsB,EsC}.java test/EngineTest.java test/MonitorTest.java test/SlotsTest.java test/ChargeSpeedTest.java test/CoinsTest.java test/CleanTest.java test/EsTest.java $S/Sig.java test/SigTest.java $S/Entitlement.java test/EntitlementTest.java $S/UpdatePolicy.java test/UpdateTest.java test/TraceCsvTest.java test/FeatureTest.java test/SystemModuleTest.java test/TempLogTest.java test/ApkCheckTest.java test/UpdateLogTest.java $S/ModuleZip.java $S/TempLog.java $S/UpdateLog.java $S/Owner.java $S/AutoLoad.java app/src/main/java/hu/andris/silicool/Fps.java app/src/main/java/hu/andris/silicool/Conflicts.java app/src/main/java/hu/andris/silicool/ApkCheck.java app/src/main/java/hu/andris/silicool/LocalBackup.java
java -Dstdout.encoding=UTF-8 -cp "$T" hu.andris.silicool.SigTest
java -Dstdout.encoding=UTF-8 -cp "$T:$J" hu.andris.silicool.EntitlementTest
java -Dstdout.encoding=UTF-8 -cp "$T" hu.andris.silicool.TraceCsvTest
java -Dstdout.encoding=UTF-8 -cp "$T:$J" hu.andris.silicool.FeatureTest
java -Dstdout.encoding=UTF-8 -cp "$T:$J" hu.andris.silicool.UpdateTest
java -Dstdout.encoding=UTF-8 -cp "$T:$J" hu.andris.silicool.EngineTest "$(command -v mksh || echo /bin/sh)"
java -Dstdout.encoding=UTF-8 -cp "$T" hu.andris.silicool.MonitorTest
java -Dstdout.encoding=UTF-8 -cp "$T:$J" hu.andris.silicool.SlotsTest
java -Dstdout.encoding=UTF-8 -cp "$T:$J" hu.andris.silicool.ChargeSpeedTest
java -Dstdout.encoding=UTF-8 -cp "$T" hu.andris.silicool.CoinsTest
java -Dstdout.encoding=UTF-8 -cp "$T" hu.andris.silicool.CleanTest
java -Dstdout.encoding=UTF-8 -cp "$T" hu.andris.silicool.EsTest
java -Dstdout.encoding=UTF-8 -cp "$T:$J" hu.andris.silicool.SystemModuleTest
java -Dstdout.encoding=UTF-8 -cp "$T" hu.andris.silicool.TempLogTest
java -Dstdout.encoding=UTF-8 -cp "$T:$J" hu.andris.silicool.UpdateLogTest
java -Dstdout.encoding=UTF-8 -cp "$T:$J" hu.andris.silicool.ApkCheckTest
sh test/dsu_install_test.sh
