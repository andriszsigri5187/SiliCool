package hu.andris.silicool;

import java.util.*;
import java.util.regex.*;

/**
 * Monitor: csak olvas. A shell-szkript soronként "kulcs|érték" párokat ad, ebből készülnek a szakaszok.
 * Android-függőség nélkül, hogy a tesztek telefon nélkül is lefussanak.
 */
final class Monitor {
    /** Egy kártya: cím és a sorai. */
    static final class Section {
        final String title;
        final List<String> rows = new ArrayList<String>();
        Section(String t) { title = t; }
    }

    static final long NA = Long.MIN_VALUE; // ismeretlen érték (nem ugyanaz, mint egy valódi -1)
    private static final Pattern CORE = Pattern.compile("cpu(\\d+)\\.cur");
    private static final Pattern ZONE = Pattern.compile("zone(\\d+)\\.temp");

    /** A shell-szkript. Csak olvas: egyetlen írás, átnevezés vagy törlés sincs benne. */
    static String script() {
        return "rd(){ v=; [ -r \"$1\" ] && read -r v < \"$1\"; echo \"$2|$v\"; }\n"
            + "rd /proc/loadavg load\n"
            + "for c in /sys/devices/system/cpu/cpu[0-9]*; do n=${c##*cpu}; rd $c/cpufreq/scaling_cur_freq cpu$n.cur; rd $c/cpufreq/scaling_max_freq cpu$n.max; done\n"
            + "for g in /sys/class/devfreq/*mali* /sys/class/devfreq/*kgsl-3d*; do [ -d \"$g\" ] || continue; rd $g/cur_freq gpu.cur; rd $g/max_freq gpu.max; done\n"
            + "rd /sys/class/kgsl/kgsl-3d0/gpu_busy_percentage gpu.busy\n"
            + "grep -E '^Mem(Total|Available):' /proc/meminfo 2>/dev/null | sed 's/:/|/'\n"
            + "for z in /sys/class/thermal/thermal_zone[0-9]*; do [ -d \"$z\" ] || continue; n=${z##*thermal_zone}; rd $z/type zone$n.type; rd $z/temp zone$n.temp; done\n"
            + "B=/sys/class/power_supply/battery\n"
            + "for f in capacity status temp voltage_now current_now cycle_count charge_full charge_full_design; do rd $B/$f bat.$f; done\n"
            + "D=$(dumpsys battery </dev/null 2>/dev/null)\n"
            + "echo \"dsb.level|$(echo \"$D\" | sed -n 's/^ *level: *//p' | head -n1)\"\n"
            + "echo \"dsb.status|$(echo \"$D\" | sed -n 's/^ *status: *//p' | head -n1)\"\n"
            + "echo \"dsb.temp|$(echo \"$D\" | sed -n 's/^ *temperature: *//p' | head -n1)\"\n"
            + "echo \"dsb.volt|$(echo \"$D\" | sed -n 's/^ *voltage: *//p' | head -n1)\"\n"
            + "echo \"model|$(getprop ro.product.model)\"\n"
            + "echo \"android|$(getprop ro.build.version.release)\"\n"
            + "echo \"patch|$(getprop ro.build.version.security_patch)\"\n"
            + "echo \"kernel|$(uname -r 2>/dev/null)\"\n"
            + "echo \"vbmeta|$(getprop ro.boot.vbmeta.device_state)\"\n"
            + "echo \"verified|$(getprop ro.boot.verifiedbootstate)\"\n";
    }

    /** uid: 0 = root, 2000 = Shizuku. */
    static List<Section> parse(List<String> lines, int uid) {
        Map<String, String> kv = new HashMap<String, String>();
        for (String l : lines) {
            int i = l.indexOf('|');
            if (i > 0) kv.put(l.substring(0, i).trim(), l.substring(i + 1).trim());
        }
        List<Section> out = new ArrayList<Section>();
        out.add(cpu(kv));
        out.add(gpu(kv));
        out.add(ram(kv));
        out.add(heat(kv));
        out.add(battery(kv));
        out.add(charging(kv));
        out.add(cycles(kv));
        out.add(system(kv));
        out.add(root(uid));
        out.add(boot(kv));
        out.add(update(kv));
        return out;
    }

    /** Az első szóközig tartó egész szám; NA, ha nincs vagy nem szám. */
    static long num(String v) {
        if (v == null) return NA;
        String t = v.trim();
        int sp = t.indexOf(' ');
        if (sp >= 0) t = t.substring(0, sp);
        try { return Long.parseLong(t); } catch (NumberFormatException e) { return NA; }
    }

    private static String unknown() { return L.s("nem olvasható", "not readable"); }

    /** A CPU cpufreq-je kHz-ben adja. */
    private static String ghz(long khz) { return String.format(Locale.US, "%.2f GHz", khz / 1000000.0); }

    /** A devfreq (GPU) Hz-ben adja. */
    private static String ghzHz(long hz) { return String.format(Locale.US, "%.2f GHz", hz / 1000000000.0); }

    static Section cpu(Map<String, String> kv) {
        Section s = new Section(L.s("CPU", "CPU"));
        String load = kv.get("load");
        s.rows.add(L.s("Terhelés (1 perc): ", "Load (1 min): ") + (load == null || load.isEmpty() ? unknown() : load.split(" ")[0]));
        TreeMap<Integer, String> cores = new TreeMap<Integer, String>();
        for (String k : kv.keySet()) {
            Matcher m = CORE.matcher(k);
            if (!m.matches()) continue;
            int n = Integer.parseInt(m.group(1));
            long cur = num(kv.get(k)), max = num(kv.get("cpu" + n + ".max"));
            String row = "cpu" + n + ": " + (cur == NA ? unknown() : ghz(cur));
            if (max != NA) row += "  (max " + ghz(max) + ")";
            cores.put(n, row);
        }
        if (cores.isEmpty()) s.rows.add(L.s("Nincs CPU-adat a kernelből", "No CPU data from the kernel"));
        s.rows.addAll(cores.values());
        return s;
    }

    static Section gpu(Map<String, String> kv) {
        Section s = new Section(L.s("GPU", "GPU"));
        long cur = num(kv.get("gpu.cur")), max = num(kv.get("gpu.max")), busy = num(kv.get("gpu.busy"));
        if (cur != NA) s.rows.add(L.s("Órajel: ", "Clock: ") + ghzHz(cur) + (max != NA ? "  (max " + ghzHz(max) + ")" : ""));
        if (busy != NA) s.rows.add(L.s("Terhelés: ", "Load: ") + busy + " %");
        if (s.rows.isEmpty()) s.rows.add(L.s("GPU-adat nem olvasható ezen a telefonon", "GPU data is not readable on this phone"));
        return s;
    }

    static String gb(long kb) { return String.format(Locale.US, "%.1f GB", kb / 1048576.0); }

    static Section ram(Map<String, String> kv) {
        Section s = new Section(L.s("RAM", "RAM"));
        long total = num(kv.get("MemTotal")), avail = num(kv.get("MemAvailable"));
        if (total != NA && total > 0) s.rows.add(L.s("Összes: ", "Total: ") + gb(total));
        if (total != NA && total > 0 && avail != NA) {
            s.rows.add(L.s("Elérhető: ", "Available: ") + gb(avail));
            s.rows.add(L.s("Használt: ", "Used: ") + ((total - avail) * 100 / total) + " %");
        }
        if (s.rows.isEmpty()) s.rows.add(unknown());
        return s;
    }

    /** A hőzónák hőmérséklete: a legmelegebb hat, és a kernel milli-fokban vagy fokban adhatja. */
    static Section heat(Map<String, String> kv) {
        Section s = new Section(L.s("Hőmérséklet", "Temperature"));
        List<Object[]> zones = new ArrayList<Object[]>();
        for (String k : kv.keySet()) {
            Matcher m = ZONE.matcher(k);
            if (!m.matches()) continue;
            long t = num(kv.get(k));
            if (t == NA || t <= 0) continue;
            if (t > 1000) t = t / 1000; // milli-fok
            zones.add(new Object[]{kv.get("zone" + m.group(1) + ".type"), t});
        }
        Collections.sort(zones, new Comparator<Object[]>() {
            @Override public int compare(Object[] a, Object[] b) { return Long.compare((Long) b[1], (Long) a[1]); }
        });
        for (int i = 0; i < zones.size() && i < 6; i++) {
            Object[] z = zones.get(i);
            String type = z[0] == null || ((String) z[0]).isEmpty() ? "?" : (String) z[0];
            s.rows.add(type + ": " + z[1] + " °C");
        }
        if (zones.isEmpty()) {
            long bt = num(kv.get("dsb.temp")); // ha nincs hőzóna, az akku hőmérséklete marad
            if (bt != NA && bt > 0) s.rows.add(L.s("akkumulátor: ", "battery: ") + String.format(Locale.US, "%.1f °C", bt / 10.0));
        }
        if (s.rows.isEmpty()) s.rows.add(L.s("Nincs hőmérséklet-adat", "No temperature data"));
        return s;
    }

    private static String status(String raw) {
        if (raw == null || raw.isEmpty()) return unknown();
        if (raw.equals("Charging")) return L.s("töltődik", "charging");
        if (raw.equals("Discharging")) return L.s("merül", "discharging");
        if (raw.equals("Full")) return L.s("tele", "full");
        if (raw.equals("Not charging")) return L.s("nem tölt", "not charging");
        return raw;
    }

    /** A dumpsys battery státusz-száma: 2 töltődik, 3 merül, 4 nem tölt, 5 tele. */
    static String dumpsysStatus(String v) {
        long n = num(v);
        if (n == 2) return "Charging";
        if (n == 3) return "Discharging";
        if (n == 4) return "Not charging";
        if (n == 5) return "Full";
        return "";
    }

    static Section battery(Map<String, String> kv) {
        Section s = new Section(L.s("Akkumulátor", "Battery"));
        long cap = num(kv.get("bat.capacity"));
        if (cap == NA) cap = num(kv.get("dsb.level")); // root nélkül a dumpsys adja
        if (cap != NA) s.rows.add(L.s("Töltöttség: ", "Charge: ") + cap + " %");
        String st = kv.get("bat.status");
        if (st == null || st.isEmpty()) st = dumpsysStatus(kv.get("dsb.status"));
        s.rows.add(L.s("Állapot: ", "State: ") + status(st));
        long t = num(kv.get("bat.temp"));
        if (t != NA) s.rows.add(L.s("Hőmérséklet: ", "Temperature: ") + String.format(Locale.US, "%.1f °C", (t > 200 ? t / 10.0 : (double) t)));
        else {
            long dt = num(kv.get("dsb.temp")); // a dumpsys tizedfokban adja
            if (dt != NA) s.rows.add(L.s("Hőmérséklet: ", "Temperature: ") + String.format(Locale.US, "%.1f °C", dt / 10.0));
        }
        long full = num(kv.get("bat.charge_full")), design = num(kv.get("bat.charge_full_design"));
        if (full != NA && design != NA && design > 0) s.rows.add(L.s("Kapacitás a gyárihoz képest: ", "Capacity vs factory: ") + (full * 100 / design) + " %");
        return s;
    }

    static Section charging(Map<String, String> kv) {
        Section s = new Section(L.s("Töltési sebesség", "Charging speed"));
        long cur = num(kv.get("bat.current_now")), volt = num(kv.get("bat.voltage_now"));
        if (volt == NA) { long mv = num(kv.get("dsb.volt")); if (mv != NA && mv > 0) volt = mv * 1000; } // dumpsys mV-ban adja
        if (cur != NA) s.rows.add(L.s("Áram: ", "Current: ") + (Math.abs(cur) / 1000) + " mA");
        if (volt != NA) s.rows.add(L.s("Feszültség: ", "Voltage: ") + String.format(Locale.US, "%.2f V", volt / 1000000.0));
        if (cur != NA && volt != NA) s.rows.add(L.s("Teljesítmény: ", "Power: ") + String.format(Locale.US, "%.1f W", Math.abs((double) cur) * Math.abs((double) volt) / 1e12));
        if (s.rows.isEmpty()) s.rows.add(L.s("Nem olvasható ezen a telefonon", "Not readable on this phone"));
        else s.rows.add(L.s("Az előjel kernelenként más, ezért az abszolút értéket mutatjuk.", "The sign differs by kernel, so the absolute value is shown."));
        return s;
    }

    static Section cycles(Map<String, String> kv) {
        Section s = new Section(L.s("Akkumulátorciklus", "Battery cycles"));
        long c = num(kv.get("bat.cycle_count"));
        s.rows.add(c != NA && c >= 0 ? L.s("Ciklusok száma: ", "Cycle count: ") + c : L.s("Nem elérhető ezen a telefonon", "Not available on this phone"));
        return s;
    }

    static Section system(Map<String, String> kv) {
        Section s = new Section(L.s("Rendszerinformáció", "System information"));
        addIf(s, L.s("Modell: ", "Model: "), kv.get("model"));
        addIf(s, "Android: ", kv.get("android"));
        addIf(s, L.s("Kernel: ", "Kernel: "), kv.get("kernel"));
        if (s.rows.isEmpty()) s.rows.add(unknown());
        return s;
    }

    private static void addIf(Section s, String label, String v) {
        if (v != null && !v.isEmpty()) s.rows.add(label + v);
    }

    static Section root(int uid) {
        Section s = new Section("Root");
        if (uid == 0) s.rows.add(L.s("Root: van, teljes hozzáférés", "Root: yes, full access"));
        else if (uid == 2000) s.rows.add(L.s("Nincs root, Shizuku korlátozott módban", "No root, limited Shizuku mode"));
        else s.rows.add(L.s("Nincs root (korlátozott mód)", "No root (limited mode)"));
        return s;
    }

    static Section boot(Map<String, String> kv) {
        Section s = new Section("Bootloader");
        String v = kv.get("vbmeta");
        if ("locked".equals(v)) s.rows.add(L.s("Zárt (locked)", "Locked"));
        else if ("unlocked".equals(v)) s.rows.add(L.s("Nyitott (unlocked)", "Unlocked"));
        else s.rows.add(L.s("Állapota nem olvasható", "State is not readable"));
        String ver = kv.get("verified");
        if (ver != null && !ver.isEmpty()) {
            String text;
            if (ver.equals("green")) text = L.s("zöld: a rendszer ellenőrzött", "green: the system is verified");
            else if (ver.equals("orange")) text = L.s("narancs: nem hivatalos a rendszer", "orange: the system is unofficial");
            else if (ver.equals("yellow")) text = L.s("sárga: ismeretlen kulcs", "yellow: unknown key");
            else text = ver;
            s.rows.add(L.s("Rendszer-ellenőrzés: ", "System check: ") + text);
        }
        return s;
    }

    static Section update(Map<String, String> kv) {
        Section s = new Section(L.s("Rendszerfrissítés", "System update"));
        String patch = kv.get("patch");
        s.rows.add(L.s("Biztonsági frissítés szintje: ", "Security patch level: ") + (patch == null || patch.isEmpty() ? unknown() : patch));
        s.rows.add(L.s("Új frissítést nem keres, csak az aktuális szintet mutatja.", "It does not look for new updates, it only shows the current level."));
        return s;
    }
}
