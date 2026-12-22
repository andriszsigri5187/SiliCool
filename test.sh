#!/bin/bash
# Runs the engine tests on a fake sysfs tree. mksh (Android's shell) is recommended.
set -e; cd "$(dirname "$0")"; T=$(mktemp -d); S=app/src/main/java/hu/andris/silicool
J=/usr/share/java/com.android.json-android-10.0.0.jar  # apt: libandroid-json-java
javac -encoding UTF-8 -cp "$J" -d "$T" $S/{L,RootShell,Engine,Turbo,Charge,Stress,SelfCheck,Tweaks,Updater,Feedback,Pass,Trace,Presets,Cloud,Backup,Modules,AppTools}.java test/EngineTest.java
java -Dstdout.encoding=UTF-8 -cp "$T:$J" hu.andris.silicool.EngineTest "$(command -v mksh || echo /bin/sh)"
