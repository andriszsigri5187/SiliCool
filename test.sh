#!/bin/bash
# Runs the engine tests on a fake sysfs tree. mksh (Android's shell) is recommended.
set -e; cd "$(dirname "$0")"; T=$(mktemp -d); S=app/src/main/java/hu/andris/silicool
javac -encoding UTF-8 -d "$T" $S/{L,RootShell,Engine,Turbo,Charge,Stress,SelfCheck,Tweaks}.java test/EngineTest.java
java -Dstdout.encoding=UTF-8 -cp "$T" hu.andris.silicool.EngineTest "$(command -v mksh || echo /bin/sh)"
