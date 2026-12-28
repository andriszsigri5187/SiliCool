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
        Turbo bd = new Turbo(e); bd.autoRest = true;
        ok(!bd.backToDaily(true, Engine.REST), "kézi Töltő: amíg nézed, marad");
        ok(!bd.backToDaily(false, Engine.REST) && bd.backToDaily(true, Engine.REST) && !bd.backToDaily(true, Engine.REST), "kézi Töltő: feloldáskor egyszer vissza Napira");
        bd.backToDaily(false, Engine.REST); bd.picked(); ok(!bd.backToDaily(true, Engine.REST), "kézi Töltő: frissen választva nem ugrik vissza azonnal");
        bd.backToDaily(false, 0); ok(!bd.backToDaily(true, Engine.GAMING), "kézi Játék profilhoz nem nyúl"); bd.autoRest = false; bd.backToDaily(false, 0); ok(!bd.backToDaily(true, Engine.REST), "Automata nélkül a kézi Töltő marad");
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
        // --- Saját és átírt profilok ---
        {
            Map<String, Engine.Limit> day = e.profile(Engine.DAILY), mine = new LinkedHashMap<String, Engine.Limit>(), eco = e.profile(Engine.ECO);
            Engine.Domain d0 = e.domains.get(0);
            for (Engine.Domain d : e.domains) mine.put(d.id, new Engine.Limit(-5, Long.MAX_VALUE / 4));
            boolean in = true; for (Engine.Domain d : e.domains) { Engine.Limit x = Presets.fit(d, mine.get(d.id)); in &= x.min == d.lo() && x.max == d.hi(); x = Presets.fit(d, new Engine.Limit(d.hi(), 1)); in &= d.indexOf(x.max) == d.maxFloorIndex() && x.min <= x.max; }
            ok(in, "profil: gyári maximum fölé és a legkisebb maximum alá semmi nem megy");
            String share = "Szia!\n" + Presets.write("Teszt|x\n", day) + "\nüdv"; Presets.Preset back = Presets.read(share);
            boolean same = back != null && back.name.equals("Teszt x") && back.values.size() == day.size(); if (same) for (String id : day.keySet()) same &= back.values.get(id).min == day.get(id).min && back.values.get(id).max == day.get(id).max;
            ok(same, "profil: megosztás és beillesztés veszteségmentes " + share.split("\n")[1]);
            ok(Presets.read("SCP1|x|policy0:$(reboot)-1;") == null && Presets.read("") == null && Presets.all(share + "\n" + share).size() == 2, "profil: idegen szöveget nem fogad el");
            Map<String, Engine.Limit> ov = new HashMap<String, Engine.Limit>(); ov.put(d0.id, new Engine.Limit(d0.freqs[1], d0.freqs[d0.maxFloorIndex()])); ov.put("policy99", new Engine.Limit(1, 2));
            e.over.put(Engine.DAILY, ov); e.over.put(Engine.ECO, ov); e.over.put(Engine.BALANCED, ov); Map<String, Engine.Limit> now = e.profile(Engine.DAILY);
            ok(now.size() == day.size() && now.get(d0.id).min == d0.freqs[1] && now.get(e.domains.get(1).id).max == day.get(e.domains.get(1).id).max && !now.containsKey("policy99") && (e.validate(now) == null || e.validate(now).matches(".*(°C|hőmérséklet).*")), "profil: átírt Napi él, a hiányzó egység marad az eredetin, forrón nem emel minimumot (" + e.validate(now) + ")");
            ok(e.profile(Engine.ECO).get(d0.id).max == eco.get(d0.id).max && e.profile(Engine.BALANCED).get(d0.id).max == d0.hi(), "profil: Eco (hővédelem) és Gyári nem írható át");
            e.over.clear();
        }
        account();
        modules(a.length > 0 ? a[0] : "/bin/sh");
        // --- Előrelátó hővédelem ---
        for (int pass = 0; pass < 2; pass++) {
            Path keepR = R; R = Files.createTempDirectory("er"); w("proc/sys/kernel/random/boot_id", "q"); cpu(0, "0", "2200000 1800000 1400000 1000000 600000 300000"); w(T + "0/type", "cpu_big"); w(T + "0/temp", "60000"); stat(1, 1);
            Engine qe = new Engine(new RootShell(a.length > 0 ? a[0] : "/bin/sh", false), R.toString()); qe.discover(); qe.apply(qe.profile(Engine.DAILY)); qe.early = pass == 1; qe.tick();
            Thread.sleep(700); w(T + "0/temp", "76000"); qe.tick();
            ok(qe.throttled == (pass == 1), pass == 1 ? "előrelátó hővédelem: gyors melegedésnél a küszöb előtt visszavesz" : "kikapcsolva a küszöb alatt nem avatkozik be");
            w(T + "0/temp", "70000"); qe.tick(); ok(!qe.throttled, "lehűlés után elenged"); R = keepR;
        }
        // --- Frissítés ---
        ok(Updater.compare("1.0.3.1", "1.0.3.BETA") > 0 && Updater.compare("1.0.3.1", "1.0.3.1.BETA") == 0 && Updater.compare("1.0.4", "1.0.3.1.BETA") > 0, "négytagú verzió");
        ok(Updater.compare("1.0.3", "1.0.3.BETA") == 0 && Updater.compare("1.0.4", "1.0.3.BETA") > 0 && Updater.compare("1.0.2", "1.0.3.BETA") < 0, "BETA végződés nem zavarja a frissítéskeresést");
        ok(Updater.compare("1.0.4.1", "1.0.4.1.PRE.BETA") == 0 && Updater.compare("1.0.4.2", "1.0.4.1.PRE.BETA") > 0 && Updater.compare("1.0.4.1", "1.0.3.3.BETA") > 0, "PRE.BETA végződés sem zavarja a frissítéskeresést");
        ok(Updater.compare("1.0.10", "1.0.9") > 0 && Updater.compare("1.1", "1.1.0") == 0 && Updater.compare("1.0.1", "2.0") < 0, "verziók összehasonlítása");
        String base = "https://github.com/andriszsigri5187/SiliCool-releases/releases/tag/";
        String js = "[{'tag_name':'v1.0.2','html_url':'" + base + "v1.0.2','prerelease':true,'draft':false,'body':'## Magyar\\r\\n- **Uj** gomb\\r\\n\\r\\n## English\\r\\n- New button'},{'tag_name':'v1.0.10','html_url':'" + base + "v1.0.10','body':null},{'tag_name':'v9.0','draft':true,'html_url':'" + base + "x'},{'tag_name':'v8.0','html_url':'https://gonosz.example/SiliCool/releases/x'}]";
        js = js.replace('\'', '"'); Updater.Release rel = Updater.newest(js, "1.0.1", 0);
        ok(rel != null && rel.version.equals("1.0.10") && rel.notes.isEmpty(), "legújabb kiadás; vázlat és idegen link kihagyva");
        ok(Updater.newest(js, "1.0.10", 0) == null, "ugyanarra a verzióra nem szól");
        ok(Updater.worthNotice(rel, "", "") && !Updater.worthNotice(rel, "1.0.10", "") && !Updater.worthNotice(rel, "", "1.0.10") && !Updater.worthNotice(null, "", ""), "értesítés: egyszer szól, a kihagyottról nem");
        ok(Updater.latest("1.0.4.6\r\n").equals("1.0.4.6") && Updater.latest("404: Not Found").isEmpty() && Updater.latest("").isEmpty(), "latest.txt beolvasása");
        long mi = 60000L, hr = 60 * mi; String cu = "1.0.4.6.PRE.BETA";
        ok(!Updater.needApi("1.0.4.6", cu, "", "", "", hr, hr) && !Updater.needApi("", cu, "", "", "", hr, hr), "sűrű ellenőrzés: ha nincs új, nem terheli a GitHubot");
        ok(Updater.needApi("1.0.4.7", cu, "", "", "", hr, hr) && Updater.needApi("1.0.4.8", cu, "1.0.4.7", "", "1.0.4.7", mi, mi), "sűrű ellenőrzés: új számnál azonnal lekérdez");
        ok(!Updater.needApi("1.0.4.7", cu, "1.0.4.7", "", "", hr, hr) && !Updater.needApi("1.0.4.7", cu, "", "1.0.4.7", "", hr, hr), "sűrű ellenőrzés: amiről szólt vagy kihagyott, azt nem kérdezi újra");
        ok(!Updater.needApi("1.0.4.7", cu, "", "", "1.0.4.7", 5 * mi, hr) && Updater.needApi("1.0.4.7", cu, "", "", "1.0.4.7", 11 * mi, hr), "sűrű ellenőrzés: ha még nincs kint a kiadás, 10 perc múlva újra");
        ok(Updater.needApi("", cu, "", "", "", hr, 6 * hr) && Updater.needApi("", cu, "", "", "", hr, -5), "sűrű ellenőrzés: 6 óránként és óraátállításnál teljes lekérdezés");
        String body = "## Magyar\r\n- **Uj** gomb\r\n\r\n## English\r\n- New button";
        ok(Updater.notes(body, false).equals("•  Uj gomb") && Updater.notes(body, true).equals("•  New button") && Updater.notes("Javitas", true).equals("Javitas"), "változások a választott nyelven");
        String three = "## Magyar\n- Uj\n## English\n- New\n## Español\n- Nuevo";
        ok(Updater.notes(three, "hu").equals("•  Uj") && Updater.notes(three, "en").equals("•  New") && Updater.notes(three, "es").equals("•  Nuevo"), "három nyelvű jegyzet: a választott szakasz, más nyelv nélkül");
        ok(Updater.notes(three, "en").indexOf("Nuevo") < 0 && Updater.notes(three, "es").indexOf("New") < 0, "az angol és a spanyol szöveg nem keveredik");
        // --- Tesztelői szintek ---
        String bt = "{'tag_name':'v2.0.1','prerelease':true,'html_url':'" + base + "a'}", dv = "{'tag_name':'v2.0.2-dev','prerelease':true,'html_url':'" + base + "b'}", st = "{'tag_name':'v1.9','prerelease':false,'html_url':'" + base + "c'}";
        String all3 = ("[" + dv + "," + bt + "," + st + "]").replace('\'', '"'), noStable = ("[" + dv + "," + bt + "]").replace('\'', '"');
        ok(Updater.newest(all3, "1.0", 0).version.equals("1.9") && Updater.newest(all3, "1.0", 1).version.equals("2.0.1") && Updater.newest(all3, "1.0", 2).version.equals("2.0.2"), "frissítés szintenként");
        ok(Updater.newest(noStable, "1.0", 0) == null && Updater.newest(noStable, "1.0", 1).version.equals("2.0.1") && Updater.newest(noStable, "1.0", 2).version.equals("2.0.2"), "csatornák külön: a STABLE nem kap bétát, a BETA nem kap fejlesztőit");
        String code = Pass.create(Pass.DEV), h1 = Pass.hash(code), lst = "# x\n" + Pass.hash(Pass.create(Pass.BETA)) + "\r\n" + h1 + "\n";
        ok(code.matches("DEV(-[A-HJ-NP-Z2-9]{4}){3}") && !code.equals(Pass.create(Pass.DEV)) && Pass.clean("szia, a kódod: " + code.toLowerCase().replace('-', ' ') + " !").equals(code) && Pass.level(code) == Pass.DEV, "véletlen kód, kisbetűvel és szóközzel is jó: " + code);
        ok(Pass.listed(lst, h1) && !Pass.listed(lst, Pass.hash(code.replace("DEV-", "BETA-"))) && !Pass.listed(lst, "") && !Pass.listed(lst, "# x") && Pass.clean("DEV-0000-1111-IIII").isEmpty(), "csak a listán lévő kód jó, másik szinthez nem");
        Trace tr = new Trace(); for (int i = 0; i < 500; i++) tr.add(e, "Napi", i == 499 ? "vége" : null);
        ok(tr.text().split("\n").length == 400 && tr.text().trim().endsWith("vége"), "napló: 400 sor, a legújabb a végén: " + tr.text().substring(0, 90));
        // --- Visszajelzés ---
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
    static File zip(String... kv) throws Exception {
        File f = File.createTempFile("mod", ".zip"); java.util.zip.ZipOutputStream z = new java.util.zip.ZipOutputStream(new FileOutputStream(f));
        for (int i = 0; i < kv.length; i += 2) { z.putNextEntry(new java.util.zip.ZipEntry(kv[i])); z.write(kv[i + 1].getBytes("UTF-8")); z.closeEntry(); } z.close(); return f;
    }
    static String bad(File f) { try { Modules.inspect(f); return ""; } catch (IOException e) { return e.getMessage(); } }
    static void modules(String bin) throws Exception {
        Path keep = R; R = Files.createTempDirectory("mo"); Modules.DIR = R + "/modules"; RootShell s = new RootShell(bin, false);
        w("modules/torch/module.prop", "id=torch\r\nname=Torch | Level=2\r\nversion=v1.3\r\nauthor=Andris\r\ndescription=leírás ékezettel"); w("modules/torch/service.sh", "x");
        w("modules/chipboost/module.prop", "id=chipboost\nname=ChipBoost Pro"); w("modules/chipboost/disable", ""); w("modules/chipboost/system/x", ""); w("modules/ures/x", ""); w("modules/rossz nev/module.prop", "id=a");
        List<Modules.Module> l = Modules.parse(s.run(Modules.list())); ok(l.size() == 2 && l.get(0).id.equals("chipboost") && l.get(0).off && l.get(0).system && l.get(1).title().equals("Torch | Level=2") && l.get(1).boot && !l.get(1).off && l.get(1).about.equals("leírás ékezettel"), "modulok: lista, CRLF, különleges jelek a névben, hibás mappa kihagyva");
        ok(s.run(Modules.flag("torch", false, true)).contains("OK") && Files.exists(R.resolve("modules/torch/disable")) && s.run(Modules.flag("torch", false, false)).contains("OK") && !Files.exists(R.resolve("modules/torch/disable")), "modulok: ki- és bekapcsolás");
        ok(s.run(Modules.flag("torch", true, true)).contains("OK") && Modules.parse(s.run(Modules.list())).get(1).removing && s.run(Modules.flag("torch", true, false)).contains("OK") && !s.run(Modules.flag("nincs", true, true)).contains("OK"), "modulok: törlés jelölése és visszavonása");
        int no = 0; for (String x : new String[]{"../x", "a b", "a;reboot", "$(id)", "", "x/../y"}) try { Modules.flag(x, true, true); } catch (IllegalArgumentException e) { no++; } ok(no == 6, "modulok: veszélyes azonosítóval nem fut parancs");
        Modules.Module m = Modules.inspect(zip("module.prop", "id=teszt\nname=Teszt\nversion=1\nauthor=Én", "customize.sh", "", "service.sh", "", "system/etc/x", "", "sepolicy.rule", "", "zygisk/arm64-v8a.so", ""));
        ok(m.id.equals("teszt") && m.author.equals("Én") && m.installer && m.boot && m.system && m.sepolicy && m.zygisk && !m.props && m.effects().split("\n").length == 5, "modulok: telepítés előtti átnézés");
        File junk = File.createTempFile("abc", ".zip"); Files.write(junk.toPath(), new byte[]{1, 2, 3});
        ok(bad(zip("valami/module.prop", "id=x")).contains("module.prop") && bad(zip("module.prop", "id=../../x")).contains("azonos") && bad(junk).contains("ZIP"), "modulok: nem modult nem enged");
        m = new Modules.Module(); m.id = "chipboost_pro"; ok(Modules.conflicts(m), "modulok: ütközés jelzése");
        // a telepítőparancs álmagiskkal
        w("bin/magisk", "#!/bin/sh\necho \"arg:$1 $2\"; [ -f \"$2\" ]"); R.resolve("bin/magisk").toFile().setExecutable(true); File ok1 = zip("module.prop", "id=ab");
        List<String> o = s.run("PATH=" + R + "/bin:$PATH; " + Modules.install(ok1.getPath())); ok(o.contains("RC=0") && o.get(0).equals("arg:--install-module " + ok1.getPath()) && s.run(Modules.install("/nincs.zip")).contains("RC=1"), "modulok: telepítőparancs és hibakód");
        // KernelSU: csak ksud van a PATH-on, magisk nincs
        w("kbin/ksud", "#!/bin/sh\necho \"ksud:$1 $2 $3\"; [ -f \"$3\" ]"); R.resolve("kbin/ksud").toFile().setExecutable(true);
        RootShell ks = new RootShell(bin, false); List<String> ko = ks.run("PATH=" + R + "/kbin:$PATH; " + Modules.install(ok1.getPath())); ks.close();
        ok(ko.contains("RC=0") && ko.get(0).equals("ksud:module install " + ok1.getPath()), "modulok: KernelSU telepítés ksud-val");
        // APatch: csak apd van a PATH-on
        w("abin/apd", "#!/bin/sh\necho \"apd:$1 $2 $3\"; [ -f \"$3\" ]"); R.resolve("abin/apd").toFile().setExecutable(true);
        RootShell ap = new RootShell(bin, false); List<String> ao = ap.run("PATH=" + R + "/abin:$PATH; " + Modules.install(ok1.getPath())); ap.close();
        ok(ao.contains("RC=0") && ao.get(0).equals("apd:module install " + ok1.getPath()), "modulok: APatch telepítés apd-vel");
        // appkezelő
        Set<String> used = new HashSet<String>(Arrays.asList("com.en.launcherem", "com.google.android.inputmethod.latin")); boolean lk = true;
        for (String x : new String[]{"android", "com.android.systemui", "com.android.settings", "com.android.phone", "com.miui.home", "com.google.android.gms", "com.topjohnwu.magisk", "moe.shizuku.privileged.api", "hu.andris.silicool", "com.en.launcherem", "com.google.android.inputmethod.latin", "x; reboot"}) lk &= AppTools.locked(x, used);
        ok(lk && !AppTools.locked("com.facebook.katana", used) && !AppTools.locked("com.miui.player", used), "appok: a fontos rendszerappok zárolva");
        w("bin/pm", "#!/bin/sh\nF=" + R + "/off\ncase \"$1\" in disable-user) [ \"$4\" = com.tilt.ott ] && { echo 'SecurityException: Cannot disable'; exit 1; }; echo \"package:$4\" >> $F;; enable) grep -vx \"package:$4\" $F > $F.2; cat $F.2 > $F;; list) cat $F;; esac"); w("off", "package:mas.app"); R.resolve("bin/pm").toFile().setExecutable(true);
        s.run("PATH=" + R + "/bin:$PATH"); List<String> d = s.run(AppTools.disable("com.facebook.katana", true)), t = s.run(AppTools.disable("com.tilt.ott", true)), v = s.run(AppTools.disable("com.facebook.katana", false));
        ok(AppTools.done(d, true) && AppTools.done(v, false) && !AppTools.done(t, true) && AppTools.reason(t).contains("SecurityException") && g("off").equals("package:mas.app"), "appok: letiltás, visszakapcsolás, és ha a rendszer nem engedi, azt is kiírja");
        w("bin/cmd", "#!/bin/sh\nF=" + R + "/op\n[ \"$2\" = set ] && echo \"$6: $7\" > $F || cat $F"); R.resolve("bin/cmd").toFile().setExecutable(true);
        ok(AppTools.done(s.run(AppTools.background("a.b", true)), true) && AppTools.done(s.run(AppTools.background("a.b", false)), false) && !AppTools.done(new ArrayList<String>(), false), "appok: háttérfutás korlátozása és visszaolvasása");
        s.close(); R = keep;
    }
    static final Map<String, String[]> USERS = new HashMap<String, String[]>(); // email -> jelszó, uid
    static final Map<String, String> DOCS = new HashMap<String, String>();
    static boolean expired; static int refreshes;
    static void send(com.sun.net.httpserver.HttpExchange x, int code, String s) throws IOException { byte[] b = s.getBytes("UTF-8"); x.sendResponseHeaders(code, b.length); x.getResponseBody().write(b); x.close(); }
    static String err(String m) { return "{\"error\":{\"code\":400,\"message\":\"" + m + "\"}}"; }
    /** Kis Firebase-utánzat: fiókok, tokenfrissítés, és a közzétett Firestore-szabályok. */
    static com.sun.net.httpserver.HttpServer fake() throws Exception {
        com.sun.net.httpserver.HttpServer h = com.sun.net.httpserver.HttpServer.create(new java.net.InetSocketAddress("127.0.0.1", 0), 0);
        h.createContext("/", new com.sun.net.httpserver.HttpHandler() { @Override public void handle(com.sun.net.httpserver.HttpExchange x) throws IOException {
            try {
                String path = x.getRequestURI().getPath(), body = new String(x.getRequestBody().readAllBytes(), "UTF-8"), au = String.valueOf(x.getRequestHeaders().getFirst("Authorization"));
                if (path.contains("accounts:") || path.endsWith("/token")) if (!String.valueOf(x.getRequestURI().getQuery()).equals("key=" + Cloud.KEY)) { send(x, 400, err("API key not valid.")); return; }
                if (path.endsWith("/token")) {
                    if (expired) { send(x, 400, err("TOKEN_EXPIRED")); return; }
                    refreshes++; String u = body.replaceAll(".*refresh_token=R-", ""); send(x, 200, "{\"user_id\":\"" + u + "\",\"id_token\":\"T-" + u + "\",\"refresh_token\":\"R-" + u + "\",\"expires_in\":\"3600\"}"); return;
                }
                if (path.contains("accounts:")) {
                    org.json.JSONObject o = new org.json.JSONObject(body); String m = o.optString("email"), pw = o.optString("password"), w = path.substring(path.indexOf(':') + 1);
                    if (w.equals("sendOobCode")) { send(x, 200, "{}"); return; }
                    if (w.equals("delete")) { String u = o.getString("idToken").substring(2); for (Iterator<String[]> i = USERS.values().iterator(); i.hasNext(); ) if (i.next()[1].equals(u)) i.remove(); send(x, 200, "{}"); return; }
                    if (w.equals("signUp")) { if (USERS.containsKey(m)) { send(x, 400, err("EMAIL_EXISTS")); return; } if (pw.length() < 6) { send(x, 400, err("WEAK_PASSWORD : Password should be at least 6 characters")); return; } USERS.put(m, new String[]{pw, "u" + USERS.size() + "x"}); }
                    String[] u = USERS.get(m); if (u == null || !u[0].equals(pw)) { send(x, 400, err("INVALID_LOGIN_CREDENTIALS")); return; }
                    send(x, 200, "{\"localId\":\"" + u[1] + "\",\"email\":\"" + m + "\",\"idToken\":\"T-" + u[1] + "\",\"refreshToken\":\"R-" + u[1] + "\",\"expiresIn\":\"3600\"}"); return;
                }
                String me = au.replace("Bearer T-", ""), pre = "projects/silicool-cd2e9/databases/(default)/documents";
                if (path.endsWith(pre + ":commit")) {
                    org.json.JSONObject wr = new org.json.JSONObject(body).getJSONArray("writes").getJSONObject(0); boolean del = wr.has("delete");
                    String name = del ? wr.getString("delete") : wr.getJSONObject("update").getString("name");
                    if (!name.equals(pre + "/users/" + me)) { send(x, 403, "{\"error\":{\"message\":\"Missing or insufficient permissions.\"}}"); return; }
                    if (del) DOCS.remove(me); else { org.json.JSONObject f = wr.getJSONObject("update").getJSONObject("fields"); if (f.length() != 2 || !f.has("updated") || f.getJSONObject("data").getString("stringValue").length() >= 50000) { send(x, 403, "{}"); return; } DOCS.put(me, f.toString()); }
                    send(x, 200, "{}"); return;
                }
                if (!path.endsWith(pre + "/users/" + me)) { send(x, 403, "{}"); return; }
                if (DOCS.get(me) == null) send(x, 404, "{\"error\":{\"message\":\"Document \\\"x\\\" not found.\"}}"); else send(x, 200, "{\"fields\":" + DOCS.get(me) + "}");
            } catch (Exception e) { send(x, 500, String.valueOf(e)); }
        } });
        h.start(); return h;
    }
    interface T { void run() throws Exception; }
    static String code(T t) throws Exception { try { t.run(); return "ok"; } catch (Cloud.CloudException e) { return e.code; } }
    static void account() throws Exception {
        com.sun.net.httpserver.HttpServer h = fake(); String u = "http://127.0.0.1:" + h.getAddress().getPort() + "/v1/"; Cloud.AUTH = Cloud.TOKEN = Cloud.STORE = u;
        final Cloud a = new Cloud(), b = new Cloud(), c = new Cloud();
        ok(!a.signedIn() && code(new T() { public void run() throws Exception { a.sign("a@x.hu", "titok1234", true); } }).equals("ok") && a.signedIn(), "fiók: létrehozás");
        ok(code(new T() { public void run() throws Exception { c.sign("a@x.hu", "titok1234", true); } }).equals("EMAIL_EXISTS") && code(new T() { public void run() throws Exception { c.sign("a@x.hu", "rossz", false); } }).equals("INVALID_LOGIN_CREDENTIALS") && code(new T() { public void run() throws Exception { c.sign("z@x.hu", "abc", true); } }).equals("WEAK_PASSWORD") && !c.signedIn(), "fiók: hibakódok, hiba után nincs belépve");
        ok(a.load() == null, "fiók: új fióknál még nincs mentés");
        // 1. telefon -> 2. telefon
        Map<String, Object> p1 = new HashMap<String, Object>(); Set<String> g = new HashSet<String>(Arrays.asList("com.roblox.client", "com.mojang.minecraftpe"));
        p1.put("own", "SCP1|Éjszakai \"csendes\"|policy0:300000-1800000;gpu:265000000-700000000;\n"); p1.put("over_4", "SCP1||policy0:300000-1400000;"); p1.put("games", g); p1.put("mode_com.roblox.client", Engine.REST); p1.put("threshold", 75); p1.put("themeColor", 2); p1.put("themeGray", true); p1.put("lang", "hu"); p1.put("passHash", Pass.hash("DEV-AAAA-BBBB-CCCC")); p1.put("passLevel", Pass.BETA);
        p1.put("cloudToken", "TITKOS"); p1.put("profile", 2); p1.put("auto", true); p1.put("access", "root"); p1.put("turboBoot", "x"); p1.put("hzSaved", "y");
        String s1 = Backup.make(p1); ok(!s1.contains("TITKOS") && !s1.contains("access") && !s1.contains("\"auto\"") && !s1.contains("profile\"") && !s1.contains("hzSaved"), "mentés: token, root és bekapcsolt állapot nem kerül bele");
        a.save(s1); b.sign("a@x.hu", "titok1234", false); String s2 = b.load(); ok(s1.equals(s2), "mentés: a másik telefon ugyanazt kapja vissza");
        Map<String, Object> r = Backup.read(s2); ok(Backup.make(r).equals(s1) && r.get("games").equals(g) && r.get("mode_com.roblox.client").equals(Engine.REST) && r.size() == 10, "mentés: minden beállítás visszajön, ékezettel is");
        Map<String, Object> bad = Backup.read("{\"v\":1,\"threshold\":200,\"themeColor\":99,\"lang\":\"xx\",\"passHash\":\"zz\",\"games\":[\"a.b\",\"x; reboot\",\"$(id)\"],\"mode_a.b\":77,\"mode_x y\":5,\"own\":\"SCP1|n|a:$(id)-1;\",\"access\":\"root\"}");
        ok(bad.size() == 1 && bad.get("games").equals(Collections.singleton("a.b")), "mentés: hibás vagy idegen értéket nem vesz át " + bad);
        String hh = Pass.hash("BETA-AAAA-BBBB-CCCC"); Map<String, Object> bm = Backup.read("{\"passHash\":\"" + hh + "\",\"passLevel\":1}"), om = Backup.read("{\"passHash\":\"" + hh + "\"}"), wm = Backup.read("{\"passHash\":\"" + hh + "\",\"passLevel\":7}");
        ok(bm.get("passLevel").equals(Pass.BETA) && om.get("passLevel").equals(Pass.DEV) && wm.get("passLevel").equals(Pass.BETA), "szint: a bétás mentés béta marad, a régi fejlesztői mentés fejlesztői");
        ok(Backup.takePass(0, bm) && Backup.takePass(1, bm) && !Backup.takePass(2, bm) && Backup.takePass(1, om) && !Backup.takePass(0, new HashMap<String, Object>()), "szint: felfelé átveszi, lefelé nem");
        // más fiókja, tokenfrissítés, lejárat
        final Cloud m = new Cloud(); m.sign("b@x.hu", "masik1234", true); final String own = m.uid; m.uid = a.uid; ok(code(new T() { public void run() throws Exception { m.load(); } }).equals("HTTP 403") && code(new T() { public void run() throws Exception { m.save("{}"); } }).equals("HTTP 403"), "fiók: más mentéséhez nem fér hozzá"); m.uid = own;
        final Cloud old = new Cloud(); old.uid = a.uid; old.refresh = a.refresh; ok(old.load().equals(s1) && refreshes == 1, "fiók: újraindítás után jelszó nélkül folytatja"); old.load(); ok(refreshes == 1, "fiók: érvényes tokent nem kér újra");
        expired = true; final Cloud ex = new Cloud(); ex.uid = a.uid; ex.refresh = a.refresh; boolean so = false; try { ex.load(); } catch (Cloud.CloudException e) { so = e.signedOut(); } ok(so, "fiók: lejárt belépésnél kijelentkeztet"); expired = false;
        ok(code(new T() { public void run() throws Exception { a.save(new String(new char[Cloud.LIMIT + 1])); } }).equals("TOO_BIG"), "mentés: túl nagy adatot nem küld");
        // egyeztetés
        ok(Backup.decide("A", null, "") == Backup.UPLOAD && Backup.decide("A", "A", "x") == Backup.SAME && Backup.decide("A", "B", "A") == Backup.DOWNLOAD && Backup.decide("B", "A", "A") == Backup.UPLOAD && Backup.decide("B", "C", "A") == Backup.ASK && Backup.decide("B", "C", "") == Backup.ASK, "egyeztetés: csak valódi ütközésnél kérdez");
        // törlés
        ok(code(new T() { public void run() throws Exception { a.delete("rossz"); } }).equals("INVALID_LOGIN_CREDENTIALS") && DOCS.size() == 1, "törlés: rossz jelszóval nem töröl");
        a.delete("titok1234"); ok(DOCS.isEmpty() && !USERS.containsKey("a@x.hu") && !a.signedIn(), "törlés: a mentés és a fiók is eltűnik"); Cloud.reset("a@x.hu");
        h.stop(0); boolean io = false; try { m.load(); } catch (Cloud.CloudException e) { } catch (IOException e) { io = true; } ok(io && m.signedIn(), "net nélkül belépve marad");
        // --- Magok ki- és bekapcsolása ---
        R = Files.createTempDirectory("fc");
        w("proc/sys/kernel/random/boot_id", "cores");
        cpu(0, "0 1 2 3", "2200000 1800000 1400000 1000000 600000 300000");
        cpu(4, "4 5 6", "3200000 2600000 2000000 1500000 1000000 400000");
        cpu(7, "7", "3400000 2800000 2100000 1600000 1000000");
        for (int i = 0; i < 8; i++) { if (i > 0) w("sys/devices/system/cpu/cpu" + i + "/online", "1"); w("sys/devices/system/cpu/cpu" + i + "/cpufreq/scaling_cur_freq", "1000000"); }
        w(G + "governor", "dummy"); w(G + "available_frequencies", "265000000 500000000 700000000 1000000000 1400000000");
        w(G + "min_freq", "265000000"); w(G + "max_freq", "1400000000"); w(G + "cur_freq", "265000000");
        w(T + "0/type", "cpu_big"); w(T + "0/temp", "45000");
        stat(100, 100);
        Engine ce = new Engine(new RootShell("/bin/sh", false), R.toString());
        ce.discover();
        ok(ce.cores.size() == 8 && !ce.cores.get(0).switchable && ce.cores.get(7).switchable, "8 mag felismerve, a 0-s nem kapcsolható");
        stat(175, 125); ce.read();
        ok(ce.cores.get(7).cur == 1000000 && ce.cores.get(7).usage == 75, "magonkénti órajel és terhelés (75%)");
        ok(ce.setCore(ce.cores.get(0), false) != null && !Files.exists(R.resolve("sys/devices/system/cpu/cpu0/online")), "0-s mag: nem kapcsolható ki, nem ír");
        ok(ce.setCore(ce.cores.get(7), false) == null && g("sys/devices/system/cpu/cpu7/online").equals("0") && !ce.cores.get(7).online, "7-es mag kikapcsolva");
        ok(ce.cores.get(7).cur == -1 && ce.cores.get(7).usage == -1 && ce.onlineCount() == 7, "kikapcsolt mag: nincs órajel és terhelés, 7 mag fut");
        ok(ce.setCore(ce.cores.get(7), true) == null && g("sys/devices/system/cpu/cpu7/online").equals("1") && ce.cores.get(7).online, "7-es mag visszakapcsolva");
        String applyErr = ce.apply(ce.profile(Engine.ECO));
        ok(applyErr == null, "Eco beíródik a 8 magos felállásban");
        Files.delete(R.resolve(C + "7/scaling_max_freq")); Files.delete(R.resolve(C + "7/scaling_min_freq")); Files.delete(R.resolve(C + "7/scaling_cur_freq"));
        ce.tick();
        ok(!Files.exists(R.resolve(C + "7/scaling_max_freq")) && !Files.exists(R.resolve(C + "7/scaling_min_freq")), "eltűnt policy: nem ír bele, nem hoz létre fájlt");
        ok(ce.setCore(ce.cores.get(3), false) == null && g("sys/devices/system/cpu/cpu3/online").equals("0"), "3-as mag kikapcsolva");
        ce.restore();
        ok(g("sys/devices/system/cpu/cpu3/online").equals("1") && ce.onlineCount() == 8, "gyári visszaállítás visszakapcsolja a magokat");
        // --- Legalább 4 mag mindig fut: az 5-ödiket még ki lehet kapcsolni, a következőt már nem ---
        ok(ce.setCore(ce.cores.get(1), false) == null && ce.setCore(ce.cores.get(2), false) == null && ce.setCore(ce.cores.get(4), false) == null && ce.setCore(ce.cores.get(5), false) == null && ce.onlineCount() == 4, "4 mag marad, négy kikapcsolás sikerül");
        ok(ce.setCore(ce.cores.get(6), false) != null && ce.cores.get(6).online && g("sys/devices/system/cpu/cpu6/online").equals("1") && ce.onlineCount() == 4, "a 4 mag minimum: az ötödik kikapcsolását visszautasítja");
        ce.restore();
        ok(ce.onlineCount() == 8, "minimum után is visszaáll mind a 8 mag");
        // --- Frissítés-keresés: a dátumos verziószám is felismerhető ---
        String upd = "[{\"tag_name\":\"v1.0.6.0.20261224\",\"prerelease\":true,\"draft\":false,\"html_url\":\"https://github.com/andriszsigri5187/SiliCool-releases/releases/tag/v1.0.6.0.20261224\",\"body\":\"\"},"
            + "{\"tag_name\":\"v1.0.5.10\",\"prerelease\":true,\"draft\":false,\"html_url\":\"https://github.com/andriszsigri5187/SiliCool-releases/releases/tag/v1.0.5.10\",\"body\":\"\"}]";
        Updater.Release ur = Updater.newest(upd, "1.0.5.10", Pass.BETA);
        ok(ur != null && ur.version.equals("1.0.6.0.20261224"), "frissítés: a dátumos 1.0.6.0.20261224 felismerve");
        ok(Updater.newest(upd, "1.0.6.0.20261224.PRE.BETA", Pass.BETA) == null, "frissítés: a telepített verziónál nem szól újra");
        ok(Updater.latest("1.0.6.0.20261224\n").equals("1.0.6.0.20261224") && Updater.latest("1.0.5.10\n").equals("1.0.5.10"), "latest.txt: mindkét formátum olvasható");
        ok(Updater.newest("[{\"tag_name\":\"v1.0.6.0.20261224.1\",\"prerelease\":true,\"draft\":false,\"html_url\":\"https://github.com/a/SiliCool/releases/tag/x\"}]", "1.0.5.10", Pass.BETA) == null, "frissítés: túl sok részű verzió kimarad");
    }
}
