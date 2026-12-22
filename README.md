<p align="center"><img src="icon.png" width="128" alt="SiliCool icon"></p>

# SiliCool

Keeps your Android phone's chip cool: per-game CPU/GPU limits, automatic profiles and a built-in stress test.
*Magyar leírás lentebb.*

> **Beta.** Tested on one phone so far: Xiaomi 17T (Dimensity 8500 Ultra, HyperOS 4, Android 17) with Magisk root.
> Other phones may work only partly. Use at your own risk.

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
- **Update notice** in the app, with the list of changes. It asks GitHub at most once a day, sends no data from the phone and can be turned off.
- **Quick Settings tile** with a selectable action: Auto mode, next profile, cleanup, 60 Hz or opening the app.
- **Feedback form** in the app: nothing is sent by itself, you review it and send it on Telegram, as a GitHub issue or elsewhere.
- **Six accent colors** with a black or gray background.
- **English and Hungarian** interface.

## Safety

- Never goes above the factory maximum clocks.
- Never touches the phone's built-in heat protection.
- Charging data is read only.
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
- A Gradle project is included, but it has not been tested in Android Studio yet.

## Magyarul

A SiliCool hűvösen tartja a telefonod chipjét: játékonként állítható CPU/GPU-korlát, magától váltó profilok és terhelésteszt. **Béta**, eddig csak Xiaomi 17T-n próbáltuk, saját felelősségre használd.

- **Root:** minden funkció megy.
- **Shizuku:** root nélkül is használható, de órajelet nem tud állítani.
- A gyári maximum fölé nem megy, és a gyári hővédelemhez nem nyúl.
- Xiaomi telefonon engedélyezd az **Automatikus indítást**, ha újraindítás után is kell az Automata.

## Credits

The Shizuku client follows the protocol of [Shizuku-API](https://github.com/RikkaApps/Shizuku-API) by RikkaW (MIT, see `LICENSE-Shizuku-API.txt`).
SiliCool is not affiliated with Xiaomi, MediaTek, Roblox or Shizuku.
