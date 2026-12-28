<p align="center"><img src="icon.png" width="128" alt="SiliCool icon"></p>

# SiliCool

Keeps your Android phone's chip cool: per-game CPU/GPU limits, automatic profiles and a built-in stress test.
*Magyar leírás lentebb.*

> **Beta.** Tested on one phone so far: Xiaomi 17T (Dimensity 8500 Ultra, HyperOS 4, Android 17) with Magisk root.
> Other phones may work only partly. Use at your own risk.


## Build

See [BUILD.md](BUILD.md) for building and signing, and [CHANGELOG.md](CHANGELOG.md) for what changed.

## Features

| | Root | Shizuku |
|---|---|---|
| CPU/GPU clock limits, profiles, Auto mode | ✓ | – |
| Per-game strength: Cool, Medium, Strong | ✓ | – |
| Background cleanup | ✓ | ✓ |
| Refresh rate, battery saver | ✓ | if the phone allows it |
| Temperatures, battery, stress test | ✓ | what is readable |

- **Auto mode:** Daily profile, switches for selected games, and drops to low clocks while charging with the screen off.
- **Honest readings:** every value is read back, and a check mark appears only when a limit is proven.
- **Update notice** in the app, with the list of changes. It asks GitHub when you open the app and about every 5 minutes in the background (less often while the phone sleeps), shows a notification, sends no data from the phone and can be turned off.
- **Side panel** with three built-in apps by the same author, hidden until you open it:
  - *Torch Level:* flashlight brightness, separate LEDs, timer (root, Hungarian only).
  - *Töltés Hő:* a Magisk module that **raises** the charging heat limits by up to 4 °C, never above 45 °C (root, Hungarian only). Read the warning below.
  - *DSU Váltó / Switcher:* loads a GSI system image through Android's own DSU feature and asks before installing.
  - You can also add shortcuts to other apps.
- **Tester program:** Beta (early version notices, temperature chart, quick bug report) and Developer (editable and shareable profiles, experimental features, detailed log, raw sensors). Places are limited. Apply through [@silicool_test_bot](https://t.me/silicool_test_bot), and if you are accepted you get a code. `testers.txt` holds only hashes of the codes. Both levels need an account (email and password, Google Firebase) that backs up profiles and settings. See [PRIVACY.md](PRIVACY.md).
- **App control** (Beta, Root or Shizuku): disable apps or limit their background use, and restore them later. Core system apps are locked.
- **Module manager** (Developer, root only): list, toggle, remove and install Magisk/KernelSU modules. It shows what a module does before installing, but it cannot prove that a module is safe.
- **Status bar** (optional): works with the separate SiliCool Status module for LSPosed, which shows the CPU temperature and the active profile next to the clock.
- **Game statistics (Pro)**: play time, temperature and battery use for each game, unlocked with a paid code. It takes one measurement every 30 seconds while a listed game runs, and keeps it on the phone. Everything else stays free.
- **Quick Settings tile** with a selectable action: Auto mode, next profile, cleanup, 60 Hz or opening the app.
- **Feedback form** in the app: nothing is sent by itself, you review it and send it on Telegram, as a GitHub issue or elsewhere.
- **Six accent colors** with a black or gray background.
- **English and Hungarian** interface.

## Safety

- Never goes above the factory maximum clocks.
- SiliCool's own performance controls never touch the chip's built-in heat protection.
- **The built-in Töltés Hő app is the exception.** Its module lets the phone get warmer while charging than the factory setting allows, which can wear the battery faster. Nothing is changed until you install the module there, and it can be removed there too.
- "Restore stock" or a reboot clears the clock limits (Auto mode resumes after a reboot if it was on).
- Use only one performance app or module at a time.

## One measurement

60 s CPU + GPU load on the Xiaomi 17T, one run each. The runs started at different temperatures, so treat it as an indication, not a benchmark.

| Profile | GPU score | Start → peak |
|---|---|---|
| Stock | 475 | 59.4 → 70.6 °C |
| Daily | 413 | 47.6 → 55.7 °C |

## Install

1. Download the APK from **Releases** (Android 10 or newer).
2. Pick a language, then Root or Shizuku.
3. Run the check and tap the recommended setup.

On Xiaomi phones, allow **Autostart** if you want Auto mode to resume after a reboot.

## Community

[Telegram group](https://t.me/+5bXJJwuYVQM3YjJk) for questions, feedback and news. English and Hungarian are both welcome.

## Build

- `./build.sh` builds without Gradle on Ubuntu (required packages are listed in the script).
- `./test.sh` runs the engine tests on a fake sysfs tree.
- `builtin-apps` holds the three built-in apps as bytecode, taken from the author's own APKs. The DSU app includes [XZ for Java](https://tukaani.org/xz/java.html).
- `pro/classes.dex` is the paid Pro part. It is closed source, all rights reserved.
- The Gradle project does not include the built-in apps or the Pro part and has not been tested in Android Studio. Use `./build.sh`.

## Magyarul

A SiliCool hűvösen tartja a telefonod chipjét: játékonként állítható CPU/GPU-korlát, magától váltó profilok és terhelésteszt. **Béta**, eddig csak Xiaomi 17T-n próbáltuk, saját felelősségre használd.

- **Root:** minden funkció megy.
- **Shizuku:** root nélkül is használható, de órajelet nem tud állítani.
- A gyári maximális órajel fölé nem megy, és a chip gyári hővédelméhez nem nyúl.
- **Oldalsáv:** beépített Torch Level, Töltés Hő és DSU Váltó. A Töltés Hő modulja a gyárinál melegebb töltést enged (legfeljebb +4 °C, 45 °C-os plafonnal), ez gyorsabban öregítheti az akkut. Amíg nem telepíted, nem változtat semmit.
- Xiaomi telefonon engedélyezd az **Automatikus indítást**, ha újraindítás után is kell az Automata.

## Credits

The Shizuku client follows the protocol of [Shizuku-API](https://github.com/RikkaApps/Shizuku-API) by RikkaW (MIT, see `LICENSE-Shizuku-API.txt`).
SiliCool is not affiliated with Xiaomi, MediaTek, Roblox or Shizuku.
