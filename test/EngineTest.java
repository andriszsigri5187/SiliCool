package hu.andris.silicool;
import java.io.*; import java.nio.file.*; import java.util.*;
public class EngineTest {
    static Path R;
    static void w(String p, String v) throws Exception { Path f = R.resolve(p); Files.createDirectories(f.getParent()); Files.write(f, (v + "\n").getBytes()); }
    static String g(String p) throws Exception { return new String(Files.readAllBytes(R.resolve(p))).trim(); }
    static int n;
    static void ok(boolean b, String m) { n++; System.out.println((b ? "ok   " : "FAIL ") + m); if (!b) System.exitCode = 1; }
    static class System { static int exitCode; static PrintStream out = java.lang.System.out; }
    static final String C = "sys/devices/system/cpu/cpufreq/policy", G = "sys/class/devfreq/13000000.mali/", T = "sys/class/thermal/thermal_zone";
    static void cpu(int i, String cpus, String freqs) throws Exception {
        String[] f = freqs.split(" "); String p = C + i + "/";
        w(p + "related_cpus", cpus); w(p + "scaling_governor", "sugov_ext"); w(p + "scaling_available_frequencies", freqs);
        w(p + "scaling_max_freq", f[0]); w(p + "scaling_min_freq", f[f.length - 1]); w(p + "scaling_cur_freq", f[f.length - 1]);
    }
    static void stat(int busy, int idle) throws Exception {
        String s = "cpu 1 1 1 1 1 1 1 1 0 0"; for (int i = 0; i < 8; i++) s += "\ncpu" + i + " " + busy + " 0 0 " + idle + " 0 0 0 0 0 0"; w("proc/stat", s + "\nintr 1");
    }
    public static void main(String[] a) throws Exception {
        R = Files.createTempDirectory("fk");
        w("proc/sys/kernel/random/boot_id", "abc");
        cpu(0, "0 1 2 3", "2200000 1800000 1400000 1000000 600000 300000");
        cpu(4, "4 5 6", "3200000 2600000 2000000 1500000 1000000 400000");
        cpu(7, "7", "3400000 2800000 2100000 1600000 1000000");
        w(G + "governor", "dummy"); w(G + "available_frequencies", "265000000 500000000 700000000 1000000000 1400000000");
        w(G + "min_freq", "265000000"); w(G + "max_freq", "1400000000"); w(G + "cur_freq", "265000000");
        w(T + "0/type", "cpu_big"); w(T + "0/temp", "45000"); w(T + "1/type", "gpu1"); w(T + "1/temp", "-274000"); w(T + "2/type", "battery"); w(T + "2/temp", "99000");
        stat(100, 100);
        Engine e = new Engine(new RootShell(a.length > 0 ? a[0] : "/bin/sh", false), R.toString());
        e.discover();
        ok(e.domains.size() == 4 && e.bootId.equals("abc"), "4 egység felismerve");
        ok(e.cpuTemp == 45f && Float.isNaN(e.gpuTemp), "hibás szenzor és akku kihagyva");
        stat(175, 125); e.tick(); ok(e.domains.get(0).usage == 75, "CPU-használat 75% = " + e.domains.get(0).usage);
        ok(g(C + "0/scaling_max_freq").equals("2200000"), "indulás nem ír semmit");
        ok(e.apply(e.profile(Engine.ECO)) == null, "Eco");
        ok(g(C + "7/scaling_max_freq").equals("2100000") && g(G + "max_freq").equals("700000000"), "Eco értékek a fájlokban");
        ok(e.domains.get(3).status.startsWith("✓"), "GPU visszaolvasva");
        ok(e.apply(e.profile(Engine.GAMING)) == null && g(C + "4/scaling_min_freq").equals("1500000"), "Gaming minimum");
        w(C + "4/scaling_min_freq", "400000"); e.tick(); ok(g(C + "4/scaling_min_freq").equals("1500000"), "felülírt minimum visszaállt");
        w(C + "7/scaling_max_freq", "1600000"); w(C + "7/scaling_min_freq", "1000000"); e.tick();
        ok(g(C + "7/scaling_max_freq").equals("1600000"), "gyári hőkorlátot nem emeli vissza");
        w(T + "0/temp", "81000"); e.tick();
        ok(e.throttled && g(C + "4/scaling_min_freq").equals("400000") && g(C + "4/scaling_max_freq").equals("2000000"), "81 °C: hővédelem");
        w(T + "0/temp", "76000"); e.tick(); ok(e.throttled, "76 °C: még véd (hiszterézis)");
        ok(e.apply(e.profile(Engine.GAMING)) != null, "melegen a Gaming elutasítva");
        ok(e.throttled, "elutasítás után is véd");
        w(T + "0/temp", "60000"); e.tick(); ok(!e.throttled && g(C + "4/scaling_max_freq").equals("3200000"), "lehűlt: profil vissza");
        Map<String, Engine.Limit> bad = new HashMap<>(); bad.put("policy0", new Engine.Limit(300000, 9900000)); ok(e.apply(bad) != null, "kitalált érték elutasítva");
        bad.put("policy0", new Engine.Limit(300000, 300000)); ok(e.apply(bad) != null, "túl alacsony max elutasítva");
        w(T + "0/temp", "0"); e.read(); ok(e.apply(e.profile(Engine.GAMING)) != null, "szenzor nélkül nincs min-emelés"); w(T + "0/temp", "50000");
        e.apply(e.profile(Engine.ECO)); w(G + "cur_freq", "1400000000"); for (int i = 0; i < 3; i++) e.tick();
        ok(e.domains.get(3).status.startsWith("⚠"), "hatástalan GPU-korlátot jelzi");
        for (int i = 0; i < 8; i++) { w(G + "max_freq", "1400000000"); e.tick(); }
        ok(e.domains.get(3).gaveUp, "5 próba után feladja"); 
        e.restore(); ok(g(C + "0/scaling_max_freq").equals("2200000") && g(C + "7/scaling_min_freq").equals("1000000") && g(G + "max_freq").equals("1400000000"), "gyári visszaállítás");
        Files.delete(R.resolve(C + "7/scaling_available_frequencies")); w(C + "7/cpuinfo_min_freq", "1000000"); w(C + "7/cpuinfo_max_freq", "3400000"); e.discover();
        ok(e.domains.get(2).freqs.length == 25 && e.domains.get(2).controllable(), "lista nélkül is állítható");
        ok(e.diagnostics().contains("13000000.mali"), "diagnosztika");
        // --- Turbó ---
        String U = "dev/cpuctl/top-app/cpu.uclamp.min", M = "com.mojang.minecraftpe";
        w(U, "0.00"); w("bin/dumpsys", "#!/bin/sh\ncat >/dev/null\ncat " + R + "/fg"); w("bin/am", "#!/bin/sh\ncat >/dev/null\necho $2 >> " + R + "/killed");
        for (String b : new String[]{"dumpsys", "am"}) R.resolve("bin/" + b).toFile().setExecutable(true);
        e.sh.run("PATH=" + R + "/bin:$PATH");
        w("fg", "    topResumedActivity=ActivityRecord{abc12 u0 " + M + "/com.mojang.minecraftpe.MainActivity t123}");
        Turbo t = new Turbo(e); t.games.add(M); t.modes.put(M, Engine.GAMING); t.kill.add("com.pelda.app"); t.kill.add("x; reboot"); t.autoClean = true;
        ok(t.foreground().equals(M), "előtérben futó játék felismerve");
        t.poll(M); ok(!t.active, "kikapcsolva nem csinál semmit");
        t.enabled = true; e.apply(e.profile(Engine.ECO)); t.poll(t.foreground());
        ok(t.active && g(C + "4/scaling_min_freq").equals("1500000") && g(C + "4/scaling_max_freq").equals("3200000"), "játék indul: Turbó");
        ok(g(U).equals("50") && t.boostStatus.contains("✓"), "játék-elsőbbség él");
        ok(g("killed").equals("com.pelda.app"), "csak a jó nevű app lett leállítva");
        w(T + "0/temp", "82000"); e.tick(); t.poll(M); ok(g(U).equals("0.00") && e.throttled, "forrón az elsőbbség is ki");
        w(T + "0/temp", "50000"); e.tick(); t.poll(M); ok(g(U).equals("50"), "lehűlve újra él");
        t.poll("hu.mas.app"); ok(t.active, "egy pillanatnyi váltás nem kilépés");
        t.poll("hu.mas.app"); ok(!t.active && g(U).equals("0.00") && g(C + "4/scaling_max_freq").equals("2000000") && g(C + "4/scaling_min_freq").equals("400000"), "kilépés: Eco vissza");
        e.restore(); w(T + "0/temp", "75000"); t.poll(M); ok(t.active && g(U).equals("0.00") && e.desired == null, "melegen indított játéknál vár");
        w(T + "0/temp", "60000"); t.poll(M); ok(g(U).equals("50"), "lehűlés után bekapcsol");
        t.enabled = false; t.poll(M); ok(!t.active && e.desired == null && g(C + "4/scaling_min_freq").equals("400000"), "kikapcsolva gyári");
        Files.delete(R.resolve(U)); t.enabled = true; t.poll(M); ok(t.boostStatus.contains("nem támogatja") && !Files.exists(R.resolve(U)), "uclamp nélkül is működik"); t.leave();
        // --- Automata ---
        w(U, "0.00"); w(T + "0/temp", "50000"); e.discover(); e.restore();
        ok(e.apply(e.profile(Engine.DAILY)) == null && g(C + "0/scaling_max_freq").equals("2200000") && g(C + "4/scaling_max_freq").equals("2600000") && g(C + "7/scaling_max_freq").equals("2300000"), "Napi profil");
        Turbo q = new Turbo(e); q.games.add(M); q.modes.put(M, Engine.GAMING); q.enabled = q.autoRest = true;
        q.poll("", false, false); ok(!q.resting, "zsebben, töltő nélkül nem vált");
        q.poll("", true, true); ok(!q.resting, "töltőn, de használat közben nem vált");
        q.poll("", false, true); ok(q.resting && g(C + "4/scaling_max_freq").equals("1000000"), "letéve töltőn: Töltő profil");
        q.poll("hu.x.y", true, true); ok(!q.resting && g(C + "4/scaling_max_freq").equals("2600000"), "felvéve: Napi vissza");
        q.poll(M, true, false); ok(q.active && g(C + "4/scaling_max_freq").equals("3200000") && g(U).equals("50"), "játék: Játék profil");
        q.poll("", false, true); ok(q.resting && !q.active && g(U).equals("0.00") && g(C + "4/scaling_max_freq").equals("1000000"), "játék közben letéve");
        q.poll("hu.x.y", true, false); ok(!q.resting && g(C + "4/scaling_max_freq").equals("2600000") && g(C + "4/scaling_min_freq").equals("400000"), "utána is Napi");
        // --- Játékonkénti erősség ---
        String RB = "com.roblox.client"; Turbo gm = new Turbo(e); gm.games.add(M); gm.games.add(RB); gm.enabled = true; e.apply(e.profile(Engine.DAILY));
        ok(gm.modeOf(M) == Engine.MEDIUM && gm.modeOf(RB) == Engine.REST, "alap: Közepes, Roblox: Hűvös");
        gm.poll(RB); ok(gm.active && g(C + "4/scaling_max_freq").equals("1000000") && g(U).equals("0.00"), "Roblox hűvösen, elsőbbség nélkül");
        gm.poll(M); ok(g(C + "4/scaling_max_freq").equals("2000000") && g(C + "4/scaling_min_freq").equals("400000") && g(U).equals("0.00"), "átváltás másik játékra: Közepes");
        gm.modes.put(M, Engine.GAMING); gm.poll(M); ok(g(C + "4/scaling_max_freq").equals("3200000") && g(U).equals("50"), "Erősre állítva");
        gm.poll(RB); ok(g(C + "4/scaling_max_freq").equals("1000000") && g(U).equals("0.00"), "Erősről Hűvösre: elsőbbség is ki");
        gm.poll("hu.x.y"); gm.poll("hu.x.y"); ok(!gm.active && g(C + "4/scaling_max_freq").equals("2600000"), "kilépés: Napi vissza");
        // --- Terhelésteszt ---
        Stress.Cpu cp = new Stress.Cpu(); cp.start(2); Thread.sleep(600); long o1 = cp.total(); Thread.sleep(300); ok(o1 > 0 && cp.total() > o1, "CPU-terhelés dolgozik");
        cp.stop(); Thread.sleep(200); long o2 = cp.total(); Thread.sleep(200); ok(cp.total() == o2, "CPU-terhelés tényleg leáll");
        Stress.Stats z = new Stress.Stats(); String why = null;
        for (int i = 1; i <= 8; i++) why = z.add(i * 1500, 50 + i, 35, 1000, -1);
        ok(why == null && Math.round(z.cpuSpeed()) == 100 && Float.isNaN(z.gpuSpeed()), "egyenletes futás: 100%");
        for (int i = 9; i <= 12; i++) z.add(i * 1500, 80, 35, 600, -1); ok(Math.round(z.cpuSpeed()) == 60 && Stress.Stats.verdict(z.cpuSpeed()).contains("erősen"), "lassulás felismerve");
        ok(z.add(20000, 91, 35, 600, -1) == null && z.add(21500, 91, 35, 600, -1) != null, "90 °C felett tartósan leáll");
        ok(new Stress.Stats().add(1500, 98, 35, 1, 1) != null && new Stress.Stats().add(1500, 60, 43, 1, 1) != null, "97 °C-nál és forró akkunál azonnal leáll");
        Stress.Stats y = new Stress.Stats(); y.add(1, Float.NaN, 30, 1, 1); y.add(2, Float.NaN, 30, 1, 1); ok(y.add(3, Float.NaN, 30, 1, 1) != null, "hőadat nélkül leáll");
        // --- Valós adatok ---
        w(C + "4/scaling_cur_freq", "3200000"); w(C + "4/cpuinfo_cur_freq", "1500000"); e.read(); ok(e.domains.get(1).cur == 1500000 && e.domains.get(1).source.equals("hardver"), "CPU: hardverből olvasott órajel");
        Engine.Domain gd = e.domains.get(3); w(G + "cur_freq", "265000000"); e.read(); ok(gd.cur == 265000000 && gd.source.equals("devfreq"), "GPU: GED nélkül devfreq");
        w("sys/kernel/ged/hal/current_freqency", "12 836000"); e.read(); ok(gd.cur == 836000000L && gd.source.equals("MediaTek GED") && gd.moved, "GPU: valós órajel a GED-ből");
        w("sys/kernel/ged/hal/current_freqency", "0 0"); e.read(); ok(gd.cur == 265000000, "GED: értelmetlen szám eldobva");
        ok(Stress.Stats.limitCheck(260, 470, 1400, true).startsWith("?") && Stress.Stats.limitCheck(470, 470, 1400, true).startsWith("✓") && Stress.Stats.limitCheck(470, 470, 1400, false).startsWith("?") && Stress.Stats.limitCheck(900, 470, 1400, true).startsWith("⚠"), "pipa csak bizonyított korlátnál");
        // --- Hőszenzorok ---
        w(T + "0/temp", "50000"); w(T + "1/temp", "44000"); w(T + "3/type", "cpu_little0"); w(T + "3/temp", "40000"); w(T + "4/type", "soc_top"); w(T + "4/temp", "60000"); w(T + "5/type", "cpu_pcb"); w(T + "5/temp", "70000");
        e.discover(); ok(e.cpuTemp == 50f && e.cpuAvg == 45f, "CPU: csak valódi magszenzorok");
        ok(e.hottest() == 70f, "a hővédelem minden chipszenzort figyel");
        w(T + "1/temp", "-274000"); e.read(); ok(Float.isNaN(e.gpuTemp) && e.gpuLast == 44f && e.sensors.contains("gpu1: pihen"), "GPU pihen, utolsó érték megvan");
        // --- Önellenőrzés ---
        w(U, "0.00"); w("fg", "    topResumedActivity=ActivityRecord{a u0 hu.andris.silicool/.MainActivity t1}"); w(T + "0/temp", "50000");
        w("data/adb/modules/tc/module.prop", "id=tc\nname=ThermalCharge"); w("data/adb/modules/cb/module.prop", "id=cb\nname=ChipBoost Pro"); w("data/adb/modules/cb/disable", ""); w("data/adb/modules/hu/module.prop", "id=hu\nname=Magyar nyelv");
        w("sys/kernel/ged/hal/current_freqency", "12 836000");
        w("sys/class/power_supply/battery/temp", "341"); String maxBefore = g(C + "4/scaling_max_freq");
        String sc = String.join("\n", SelfCheck.run(e, new Turbo(e), new Charge(e), "hu.andris.silicool")); System.out.println(sc);
        ok(sc.contains("✓ Hozzáférés\tRoot") && sc.contains("✓ CPU\t3 / 3") && sc.contains("✓ GPU\t") && sc.contains("✓ GPU órajel") && sc.contains("✓ Játékfelismerés") && sc.contains("✓ Játék-elsőbbség") && sc.contains("✓ Akku\t34.1"), "önellenőrzés: minden rendben");
        ok(sc.contains("ThermalCharge") && !sc.contains("ChipBoost") && !sc.contains("Magyar"), "csak a bekapcsolt, gyanús modult jelzi");
        ok(g(C + "4/scaling_max_freq").equals(maxBefore) && g(U).equals("0.00"), "az önellenőrzés semmit nem ír");
        w("fg", "semmi"); w(T + "0/temp", "0"); w(T + "3/temp", "0"); w(T + "4/temp", "0"); w(T + "5/temp", "0");
        sc = String.join("\n", SelfCheck.run(e, new Turbo(e), new Charge(e), "hu.andris.silicool")); ok(sc.contains("? Játékfelismerés") && sc.contains("✗ Chip"), "hiányosságot őszintén jelzi");
        // --- Töltés ---
        String B = "sys/class/power_supply/battery/", K = "sys/class/thermal/cooling_device0/";
        String[][] bv = {{"status","Charging"},{"capacity","63"},{"temp","412"},{"voltage_now","4210000"},{"current_now","-3500000"},{"charge_full","6200000"},{"charge_full_design","6500000"},{"serial_number","TITOK"}};
        for (String[] x : bv) w(B + x[0], x[1]);
        w("sys/class/thermal/cooling_device1/type", "battery"); w("sys/class/thermal/cooling_device1/cur_state", "12");
        w(K + "type", "mtk-master-charger"); w(K + "cur_state", "3"); w(K + "max_state", "10");
        Charge c = new Charge(e); c.read();
        ok(c.charging() && c.percent == 63 && c.temp == 41.2f && c.mA == 3500 && c.mV == 4210 && c.health == 95, "töltési adatok");
        ok(c.limit == 1, "rendszerkorlát felismerve"); w(K + "cur_state", "0"); c.read(); ok(c.limit == 0, "korlát nélkül");
        String dg = c.diagnostics(); ok(dg.contains("W current_now = -3500000") && dg.contains("mtk-master-charger 0/10") && !dg.contains("TITOK"), "töltésdiagnosztika, sorozatszám nélkül");
        w(B + "temp", "rossz"); Files.delete(R.resolve(B + "current_now")); c.read(); ok(Float.isNaN(c.temp) && c.mA == -1, "hibás adat kezelve");
        // --- Más telefon: gyengébb Snapdragon, Adreno GPU ---
        Path old = R; R = Files.createTempDirectory("sd"); w("proc/sys/kernel/random/boot_id", "x"); stat(1, 1);
        cpu(0, "0 1 2 3 4 5", "1800000 1500000 1200000 900000 600000 300000"); cpu(6, "6 7", "2300000 2000000 1700000 1300000 900000 600000");
        String AD = "sys/class/devfreq/3d00000.qcom,kgsl-3d0/"; w(AD + "available_frequencies", "300000000 500000000 700000000 900000000"); w(AD + "min_freq", "300000000"); w(AD + "max_freq", "900000000"); w(AD + "cur_freq", "300000000"); w(AD + "governor", "msm-adreno-tz"); w("sys/class/kgsl/kgsl-3d0/gpu_busy_percentage", "42 %"); w(T + "0/type", "cpu-0-0"); w(T + "0/temp", "40000");
        Engine sd = new Engine(new RootShell(a.length > 0 ? a[0] : "/bin/sh", false), R.toString()); sd.discover();
        ok(sd.tier == 2 && sd.domains.size() == 3 && sd.domains.get(2).gpu && sd.domains.get(2).usage == 42, "más telefon: gyengébb chip és Adreno felismerve");
        ok(sd.apply(sd.profile(Engine.DAILY)) == null && g(C + "0/scaling_max_freq").equals("1800000") && g(C + "6/scaling_max_freq").equals("2300000") && g(AD + "max_freq").equals("900000000"), "gyengébb chipnél a Napi alig fog vissza");
        ok(sd.apply(sd.profile(Engine.REST)) == null && g(C + "6/scaling_max_freq").equals("1300000"), "gyengébb chipnél a Hűvös is használható");
        R = old;
        // --- Frissítés ---
        ok(Updater.compare("1.0.3.1", "1.0.3.BETA") > 0 && Updater.compare("1.0.3.1", "1.0.3.1.BETA") == 0 && Updater.compare("1.0.4", "1.0.3.1.BETA") > 0, "négytagú verzió");
        ok(Updater.compare("1.0.3", "1.0.3.BETA") == 0 && Updater.compare("1.0.4", "1.0.3.BETA") > 0 && Updater.compare("1.0.2", "1.0.3.BETA") < 0, "BETA végződés nem zavarja a frissítéskeresést");
        ok(Updater.compare("1.0.10", "1.0.9") > 0 && Updater.compare("1.1", "1.1.0") == 0 && Updater.compare("1.0.1", "2.0") < 0, "verziók összehasonlítása");
        String base = "https://github.com/andriszsigri5187/SiliCool/releases/tag/";
        String js = "[{'tag_name':'v1.0.2','html_url':'" + base + "v1.0.2','prerelease':true,'draft':false,'body':'## Magyar\\r\\n- **Uj** gomb\\r\\n\\r\\n## English\\r\\n- New button'},{'tag_name':'v1.0.10','html_url':'" + base + "v1.0.10','body':null},{'tag_name':'v9.0','draft':true,'html_url':'" + base + "x'},{'tag_name':'v8.0','html_url':'https://gonosz.example/SiliCool/releases/x'}]";
        js = js.replace('\'', '"'); Updater.Release rel = Updater.newest(js, "1.0.1");
        ok(rel != null && rel.version.equals("1.0.10") && rel.notes.isEmpty(), "legújabb kiadás; vázlat és idegen link kihagyva");
        ok(Updater.newest(js, "1.0.10") == null, "ugyanarra a verzióra nem szól");
        String body = "## Magyar\r\n- **Uj** gomb\r\n\r\n## English\r\n- New button";
        ok(Updater.notes(body, false).equals("•  Uj gomb") && Updater.notes(body, true).equals("•  New button") && Updater.notes("Javitas", true).equals("Javitas"), "változások a választott nyelven");
        // --- Visszajelzés ---
        String fu = Feedback.url(true, "Akad & fagy?\n#2", "SiliCool 1.0.2"); ok(fu.startsWith(Feedback.ISSUES + "?title=%5BHiba%5D+Akad+%26+fagy%3F+%232&body=Akad+%26+fagy%3F%0A%232%0A%0A---%0ASiliCool+1.0.2"), "visszajelzés helyesen kódolva");
        ok(Feedback.telegram(true, "a b+c", "").equals("https://t.me/andriszsigri5187?text=SiliCool%20%5BHiba%5D%20a%20b%2Bc%0A%0Aa%20b%2Bc"), "Telegram-link helyesen kódolva");
        ok(Feedback.title(false, new String(new char[200]).replace('\0', 'x')).length() < 80 && Feedback.body("szia", "").equals("szia"), "hosszú cím levágva, adatok nélkül is megy");
        // --- Angol nyelv ---
        L.en = true; e.relabel(); String hun = ".*[áéíóöőúüűÁÉÍÓÖŐÚÜŰ].*"; w(T + "0/temp", "50000");
        String all = String.join(" ", SelfCheck.run(e, new Turbo(e), new Charge(e), "x")) + e.diagnostics() + new Charge(e).diagnostics() + e.domains.get(0).status + Stress.Stats.verdict(80) + Stress.Stats.limitCheck(1, 2, 3, true) + e.apply(bad);
        all = all.replace("\n", " "); ok(!all.matches(hun) && all.contains("Restore") == false && all.contains("Access"), "angolul nem marad magyar szöveg"); L.en = false; e.relabel();
        // --- Shizuku (korlátozott) mód: ál-id 2000, hőzónák és akkumappa nélkül ---
        final String shBin = a.length > 0 ? a[0] : "/bin/sh"; final Path L = Files.createTempDirectory("lim"); R = L;
        w("proc/sys/kernel/random/boot_id", "abc"); stat(100, 100); cpu(0, "0 1 2 3", "2200000 300000"); cpu(4, "4 5 6", "3200000 400000"); w(U, "0.00");
        w("bin/id", "#!/bin/sh\necho 2000"); w("bin/am", "#!/bin/sh\necho $2 >> " + L + "/killed"); w("db/none", "");
        w("bin/dumpsys", "#!/bin/sh\ncase $1 in battery) printf '  status: 2\\n  level: 77\\n  voltage: 4300\\n  temperature: 342\\n';; thermalservice) printf 'Cached temperatures:\\n\\tTemperature{mValue=99.0, mType=0, mName=OLD, mStatus=0}\\nCurrent temperatures from HAL:\\n\\tTemperature{mValue=47.5, mType=0, mName=CPU0, mStatus=0}\\n\\tTemperature{mValue=44.0, mType=1, mName=GPU, mStatus=0}\\n\\tTemperature{mValue=36.0, mType=3, mName=SKIN, mStatus=0}\\nCurrent cooling devices from HAL:\\n';; activity) echo '  topResumedActivity=ActivityRecord{a u0 com.roblox.client/.X t1}';; esac");
        w("bin/settings", "#!/bin/sh\nf=" + L + "/db/$2.$3\ncase $1 in get) if [ -f $f ]; then cat $f; else echo null; fi;; put) echo $4 > $f;; delete) rm $f;; esac"); w("bin/cmd", "#!/bin/sh\necho $3 > " + L + "/db/global.low_power");
        for (String b : new String[]{"id", "am", "dumpsys", "settings", "cmd"}) L.resolve("bin/" + b).toFile().setExecutable(true);
        RootShell ls = new RootShell(new RootShell.Launcher() { public Process open() throws RootShell.ShellException { try { ProcessBuilder pb = new ProcessBuilder(shBin); pb.environment().put("PATH", L + "/bin:/usr/bin:/bin"); return pb.start(); } catch (IOException x) { throw new RootShell.ShellException("x"); } } });
        Engine le = new Engine(new RootShell("su", true), L.toString()); le.sh.use(ls); le.discover();
        ok(ls.uid == -1 && le.sh.uid == 2000 && !le.canWrite(), "Shizuku: ADB-jog felismerve, írás tiltva");
        ok(le.cpuTemp == 47.5f && le.gpuTemp == 44f && le.hottest() == 47.5f, "Shizuku: hőfok az Android hőszolgáltatásából, régi érték nélkül");
        ok(Engine.needRoot().equals(le.apply(le.profile(Engine.ECO))) && le.desired == null, "Shizuku: profil = Root szükséges");
        le.restore(); le.resume(le.profile(Engine.ECO)); le.tick(); ok(g(C + "0/scaling_max_freq").equals("2200000") && le.domains.get(0).status.contains("Root szükséges"), "Shizuku: egyetlen órajelfájlt sem ír");
        Charge lc = new Charge(le); lc.read(); ok(lc.charging() && lc.percent == 77 && lc.temp == 34.2f && lc.mV == 4300, "Shizuku: akkuadatok");
        Turbo lt = new Turbo(le); lt.enabled = lt.autoClean = true; lt.games.add("com.roblox.client"); lt.kill.add("com.pelda.app"); lt.poll(lt.foreground());
        ok(lt.active && g("killed").equals("com.pelda.app") && g(U).equals("0.00") && lt.status.contains("roottal"), "Shizuku: játékfigyelés és takarítás megy, órajel nem"); lt.leave();
        w("db/secure.miui_refresh_rate", "120"); w("db/system.min_refresh_rate", "120.0"); Tweaks tw = new Tweaks(le); String snap = tw.snapshot();
        ok(tw.setHz(60, snap) && g("db/system.peak_refresh_rate").equals("60") && g("db/system.min_refresh_rate").equals("60") && g("db/secure.miui_refresh_rate").equals("60") && !Files.exists(L.resolve("db/secure.user_refresh_rate")), "60 Hz: csak létező kulcsok");
        tw.restoreHz(snap); ok(!Files.exists(L.resolve("db/system.peak_refresh_rate")) && g("db/secure.miui_refresh_rate").equals("120") && g("db/system.min_refresh_rate").equals("120.0"), "gyári képfrissítés pontosan vissza");
        ok(tw.setLowPower(true) && tw.lowPower == 1 && tw.setLowPower(false), "energiatakarékos mód");
        sc = String.join("\n", SelfCheck.run(le, lt, lc, "hu.andris.silicool")); ok(sc.contains("Shizuku, korlátozott") && sc.contains("! CPU és GPU állítása\tRoot szükséges") && !sc.contains("Magisk"), "Shizuku: önellenőrzés");
        le.reset(); le.sh.use(new RootShell(shBin, true)); le.discover(); ok(le.canWrite() && le.apply(le.profile(Engine.BALANCED)) == null, "váltás vissza rootra");
        try { new RootShell("/bin/false", true).open(); ok(false, "megtagadás"); } catch (RootShell.ShellException x) { ok(true, "megtagadás: " + x.getMessage()); }
        System.out.println(n + " teszt"); java.lang.System.exit(System.exitCode);
    }
}
