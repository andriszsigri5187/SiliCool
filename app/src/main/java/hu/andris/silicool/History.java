package hu.andris.silicool;

/** A változások listája 2.0.3.1-től az aktuális verzióig, régebbi elöl. Forrás: a git-történet és a kiadási jegyzetek. */
final class History {
    /** {verzió, dátum, magyar leírás, angol leírás} */
    static final String[][] ROWS = {
        {"2.0.3.1.BETA", "2026.12.27", "első forrás-feltöltés", "first source upload"},
        {"2.0.3.2", "2026.12.27", "Pro-kártya, Pro-témák, statisztika CSV", "Pro card, Pro themes, stats CSV"},
        {"4.0.8.0", "2026.12.28", "teljes képernyős frissítési ablak", "full-screen update window"},
        {"4.0.8.3", "2026.12.28", "4.0 felület, biztonsági és diagnosztikai központ, FPS, mentés, csatornák", "4.0 UI, security and diagnostics hub, FPS, backup, channels"},
        {"4.0.8.4", "2026.12.28", "teljes Backup/Restore, élő rendszerinfó", "full backup/restore, live system info"},
        {"4.0.8.6", "2026.12.28", "titkos színséma", "secret color scheme"},
        {"4.100.0.0.BETA", "2026.12.28", "felugró frissítés kivezetve, csatornák szétválasztva, új alsó sáv, NPU oldal, Update Center", "pop-up update removed, channels split, new bottom bar, NPU page, Update Center"},
        {"4.100.0.2", "2026.12.28", "automatikus terhelés-profil (AutoLoad)", "automatic load profile (AutoLoad)"},
        {"4.100.1.3", "2026.12.29", "alsó sáv, Eszközök a Profilban, indító bemutató", "bottom bar, tools in profile, intro"},
        {"4.100.2.0", "2026.12.29", "boot animáció és új app-ikon (a boot animáció később eltávolítva)", "boot animation and new icon (boot animation later removed)"},
        {"4.200.0.0", "2026.12.29", "mockup-szerű kinézet, minden téma ingyenes", "mockup-style look, all themes free"},
        {"4.200.0.5", "2026.12.29", "kezdőlap és Gaming elrendezés, Torch Level, Töltés Hő, változásnapló", "home and Gaming layout, Torch Level, Charge Heat, changelog"},
        {"4.200.0.8", "2026.12.29", "Készülék sor a Profilon, bemutató az új dizájnban", "device row on profile, intro in the new design"},
        {"4.200.0.9.BETA", "2026.12.29", "Pro-kód beírása a Pro kártyán", "enter Pro code on the Pro card"},
        {"4.200.0.10.BETA", "2026.12.30", "DSU automatikus adatterület", "DSU automatic data partition"},
        {"4.200.1.0.BETA", "2026.12.30", "rendszeralkalmazás-modul a root-ellenőrzésnél", "system app module in the root check"},
        {"4.200.1.1.BETA", "2026.12.30", "biztonsági audit javításai", "security audit fixes"},
        {"4.200.2.1.BETA", "2026.12.31", "órás hőmérséklet-napló, profilnév és -kép", "hourly temperature log, profile name and picture"},
        {"4.200.2.6.BETA", "2026.12.31", "frissítés-követő, szerkesztő, profil", "update tracker, editor, profile"},
        {"4.200.2.12.BETA", "2026.12.31", "alfa kulcs kiosztása, megjelenési dátum", "alpha key issuing, release date"},
        {"4.200.2.13.BETA", "2026.12.31", "letöltött APK SHA-256 ellenőrzése", "SHA-256 check of the downloaded APK"},
        {"4.200.2.14.BETA", "2026.12.31", "DSU telepítő: megerősítés, SHA-256 ellenőrzés", "DSU installer: confirmation, SHA-256 check"},
        {"4.200.2.16.BETA", "2026.12.31", "új főoldal körös mérőkkel, SelfCheck és Presetek kártyák", "new home with ring gauges, SelfCheck and Presets cards"},
        {"4.200.2.17.BETA", "2026.12.31", "új alsó navigáció", "new bottom navigation"},
        {"4.200.4.0", "", "DSU-hardening, kiadás GitHubon", "DSU hardening, GitHub release"},
        {"4.200.4.1", "", "frissítés-követő sor az új főoldalon", "update tracker row on the new home"},
        {"4.200.4.2", "", "készítő-fiók javítása (stabil kiadás)", "creator account fix (stable release)"},
        {"5.0.0.0.BETA", "2027.01.01", "új alsó sáv (Kezdőlap, Engine, Gaming, Security, Beállítások), csoportok külön oldalon, frissítés külön ablakban", "new bottom bar (Home, Engine, Gaming, Security, Settings), groups on their own pages, update in its own window"}
    };

    static String line(String[] r, boolean en) {
        return r[0] + (r[1].isEmpty() ? "" : "  ·  " + r[1]) + "\n" + (en ? r[3] : r[2]);
    }

    /** {név, magyar, angol, spanyol} – az eddigi fejlesztések és az 5.0 iránya. */
    static final String[][] FEATURES = {
        {"Gaming", "CPU- és GPU-vezérlés, Gaming mód, Turbo mód, FPS-monitor, stresszteszt, játékprofilok és automatikus játékoptimalizálás.", "CPU and GPU control, Gaming mode, Turbo mode, FPS monitor, stress test, game profiles and automatic game optimization.", "Control de CPU y GPU, modo Gaming, modo Turbo, monitor de FPS, prueba de estrés, perfiles de juego y optimización automática de juegos."},
        {"Engine", "Teljesítményprofilok, automatikus és manuális vezérlés, CPU/GPU Tweaks és Presets.", "Performance profiles, automatic and manual control, CPU/GPU Tweaks and Presets.", "Perfiles de rendimiento, control automático y manual, CPU/GPU Tweaks y Presets."},
        {"Battery", "Akkumulátorfigyelés, töltésfigyelés, töltési sebesség, hőmérséklet-monitor és Thermal Charge Tweak.", "Battery monitoring, charging monitor, charging speed, temperature monitor and Thermal Charge Tweak.", "Monitor de batería, de carga, velocidad de carga, monitor de temperatura y Thermal Charge Tweak."},
        {"Security", "SelfCheck, RootShell, integritásellenőrzés, SHA-256, modulkezelés és biztonsági naplózás.", "SelfCheck, RootShell, integrity check, SHA-256, module management and security logging.", "SelfCheck, RootShell, comprobación de integridad, SHA-256, gestión de módulos y registro de seguridad."},
        {"System", "Root, Shizuku, Magisk, KernelSU, APatch támogatás, DSU telepítő, alkalmazáskezelő és rendszerinformációk.", "Root, Shizuku, Magisk, KernelSU, APatch support, DSU installer, app manager and system information.", "Compatibilidad con Root, Shizuku, Magisk, KernelSU y APatch, instalador DSU, gestor de apps e información del sistema."},
        {"Backup", "Biztonsági mentés, visszaállítás és CSV-export.", "Backup, restore and CSV export.", "Copia de seguridad, restauración y exportación CSV."},
        {"Profile", "Egyéni profilok, automatikus profilbetöltés, témák és Pro-licenc.", "Custom profiles, automatic profile loading, themes and Pro license.", "Perfiles personalizados, carga automática de perfiles, temas y licencia Pro."},
        {"Update Center", "Frissítéskeresés, frissítési előzmények, tesztelői csatornák, verzióinformációk és frissítések letöltése.", "Update search, update history, tester channels, version information and update downloads.", "Búsqueda de actualizaciones, historial, canales de prueba, información de versiones y descarga de actualizaciones."},
        {"SiliCool 5.0 új iránya", "Xiaomi/HyperOS ihlette felület, Liquid Glass dizájn, AI Engine, Gaming 2.0, Security 2.0, Battery Intelligence 2.0, Live System Map, Smart Automation és Plugin Store.", "Xiaomi/HyperOS inspired interface, Liquid Glass design, AI Engine, Gaming 2.0, Security 2.0, Battery Intelligence 2.0, Live System Map, Smart Automation and Plugin Store.", "Interfaz inspirada en Xiaomi/HyperOS, diseño Liquid Glass, AI Engine, Gaming 2.0, Security 2.0, Battery Intelligence 2.0, Live System Map, Smart Automation y Plugin Store."}
    };

    /** Az egyik fejlesztés leírása a nyelv szerint (hu, en, es). */
    static String featureText(String[] f, String code) {
        return code.equals("en") ? f[2] : code.equals("es") ? f[3] : f[1];
    }

    /** Témakörös változásnapló a képernyő tetején (ikon, cím, felsorolás). Felsorolásjelek: '|'. Címek: hu, en, es. */
    static final int[] SECTION_ICONS = {R.drawable.i4_game, R.drawable.i4_cpu, R.drawable.i4_plug, R.drawable.i4_shield, R.drawable.i4_modules, R.drawable.i4_reset, R.drawable.i4_user, R.drawable.i4_globe, R.drawable.i4_rocket};
    static final int[] SECTION_COLORS = {0xFF5B7CFA, 0xFF9B6BFF, 0xFF34C759, 0xFFFF9F0A, 0xFFAF82FF, 0xFF30B0C7, 0xFF8E8E93, 0xFF5AC8FA, 0xFFE040FB};
    /** {cím hu, cím en, cím es, felsorolás hu, felsorolás en, felsorolás es} */
    static final String[][] SECTIONS = {
        {"Gaming", "Gaming", "Gaming", "Gaming mód bevezetése|Automatikus játékoptimalizálás|FPS-monitor|Játékprofilok|Jobb teljesítmény és stabilitás", "Gaming mode introduced|Automatic game optimization|FPS monitor|Game profiles|Better performance and stability", "Modo Gaming introducido|Optimización automática de juegos|Monitor de FPS|Perfiles de juego|Mejor rendimiento y estabilidad"},
        {"Engine", "Engine", "Engine", "Teljesítményprofilok (Eco / Balanced / Performance / Turbo)|CPU és GPU vezérlés|CPU/GPU Tweaks|Presets (előre beállított profilok)|Teljesítményhangolás és finomítások", "Performance profiles (Eco / Balanced / Performance / Turbo)|CPU and GPU control|CPU/GPU Tweaks|Presets (preset profiles)|Performance tuning and refinements", "Perfiles de rendimiento (Eco / Balanced / Performance / Turbo)|Control de CPU y GPU|CPU/GPU Tweaks|Presets (perfiles predefinidos)|Ajuste y refinamiento del rendimiento"},
        {"Battery", "Battery", "Battery", "Akkumulátorfigyelés|Töltésfigyelés (sebesség, áram, feszültség)|Hőmérséklet-monitor|Thermal Charge Tweak|Fokozott akkumulátorvédelem", "Battery monitoring|Charging monitor (speed, current, voltage)|Temperature monitor|Thermal Charge Tweak|Enhanced battery protection", "Monitor de batería|Monitor de carga (velocidad, corriente, voltaje)|Monitor de temperatura|Thermal Charge Tweak|Protección mejorada de la batería"},
        {"Security", "Security", "Security", "SelfCheck (rendszer- és környezet-ellenőrzés)|RootShell|Integritásellenőrzés (pl. SHA-256)|Modulok ellenőrzése|Biztonsági naplózás és hibafelismerés", "SelfCheck (system and environment check)|RootShell|Integrity check (e.g. SHA-256)|Module check|Security logging and error detection", "SelfCheck (comprobación del sistema y del entorno)|RootShell|Comprobación de integridad (p. ej. SHA-256)|Comprobación de módulos|Registro de seguridad y detección de errores"},
        {"System", "System", "System", "Root támogatás|Shizuku, Magisk, KernelSU és APatch támogatás|DSU/GSI telepítő|Rendszeralkalmazás-kezelés|Rendszerhangolás és stabilitásjavítások", "Root support|Shizuku, Magisk, KernelSU and APatch support|DSU/GSI installer|System app management|System tuning and stability fixes", "Soporte de Root|Soporte de Shizuku, Magisk, KernelSU y APatch|Instalador DSU/GSI|Gestión de apps del sistema|Ajuste del sistema y correcciones de estabilidad"},
        {"Backup", "Backup", "Backup", "Biztonsági mentés|Visszaállítás|CSV-export (statisztikák, naplók)", "Backup|Restore|CSV export (statistics, logs)", "Copia de seguridad|Restauración|Exportación CSV (estadísticas, registros)"},
        {"Profile", "Profile", "Profile", "Egyéni profilok létrehozása és szerkesztése|Automatikus profilbetöltés|Téma támogatás|Pro-licenc (prémium funkciók)", "Create and edit custom profiles|Automatic profile loading|Theme support|Pro license (premium features)", "Crear y editar perfiles personalizados|Carga automática de perfiles|Soporte de temas|Licencia Pro (funciones premium)"},
        {"Update Center", "Update Center", "Update Center", "Beépített frissítési központ|Frissítéskeresés és letöltés|Frissítési előzmények|Tesztelői csatornák (ALPHA, PRE-BETA, BETA, STABLE)|Stabilitás- és kompatibilitásjavítások", "Built-in update center|Update search and download|Update history|Tester channels (ALPHA, PRE-BETA, BETA, STABLE)|Stability and compatibility fixes", "Centro de actualizaciones integrado|Búsqueda y descarga de actualizaciones|Historial de actualizaciones|Canales de prueba (ALPHA, PRE-BETA, BETA, STABLE)|Correcciones de estabilidad y compatibilidad"},
        {"SiliCool 5.0 – fő újdonságok", "SiliCool 5.0 – main new features", "SiliCool 5.0 – principales novedades", "Teljesen új, Xiaomi/HyperOS stílusú dizájn|AI Engine (intelligens optimalizálás)|Gaming 2.0 (továbbfejlesztett játékoptimalizálás)|Security 2.0 (bővített védelem és ellenőrzések)|Battery Intelligence 2.0 (okos akkumulátorkezelés)|Live System Map (valós idejű rendszerfigyelés)|Smart Automation (automatikus profilváltás és feladatok)|Plugin Store (bővítmények és modulok kezelése)|További teljesítmény- és stabilitásjavítások", "Completely new Xiaomi/HyperOS-style design|AI Engine (intelligent optimization)|Gaming 2.0 (improved game optimization)|Security 2.0 (expanded protection and checks)|Battery Intelligence 2.0 (smart battery management)|Live System Map (real-time system monitoring)|Smart Automation (automatic profile switching and tasks)|Plugin Store (managing extensions and modules)|More performance and stability improvements", "Diseño completamente nuevo al estilo Xiaomi/HyperOS|AI Engine (optimización inteligente)|Gaming 2.0 (optimización de juegos mejorada)|Security 2.0 (protección y comprobaciones ampliadas)|Battery Intelligence 2.0 (gestión inteligente de la batería)|Live System Map (monitorización del sistema en tiempo real)|Smart Automation (cambio automático de perfiles y tareas)|Plugin Store (gestión de extensiones y módulos)|Más mejoras de rendimiento y estabilidad"}
    };
}
