package hu.andris.silicool;

import java.util.*;

/** Töltési adatok. Szándékosan CSAK OLVAS: egyetlen írást sem tartalmaz. */
final class Charge {
    private final Engine e;
    private final String bat, cool;
    String state = "";
    int percent = -1, health = -1, cycles = -1;
    float temp = Float.NaN;
    long mA = -1, mV = -1;
    int limit = -1; // -1 ismeretlen, 0 nincs korlát, 1 korlátoz

    Charge(Engine e) {
        this.e = e;
        bat = e.root + "/sys/class/power_supply/battery/";
        cool = e.root + "/sys/class/thermal/cooling_device";
    }

    private static final String READ = "cc_rd(){ v=; [ -r \"$1\" ] && read -r v < \"$1\"; }\n";

    void read() throws RootShell.ShellException {
        String s = READ + "for f in status capacity temp voltage_now current_now cycle_count charge_full charge_full_design; do cc_rd "
            + bat + "$f; echo \"$f|$v\"; done\n"
            + "for p in " + cool + "*; do cc_rd $p/type; case $v in *[cC]harger*) cc_rd $p/cur_state; echo \"cool|$v\";; esac; done";
        Map<String, String> m = new HashMap<String, String>();
        int lim = -1;
        for (String l : e.sh.run(s)) {
            int i = l.indexOf('|');
            if (i < 0) continue;
            String k = l.substring(0, i), v = l.substring(i + 1).trim();
            if (k.equals("cool")) {
                long n = Engine.num(v);
                if (n >= 0) lim = Math.max(lim, n > 0 ? 1 : 0);
            } else m.put(k, v);
        }
        if (m.get("status") == null || m.get("status").isEmpty()) dumpsys(m); // root nélkül zárt a mappa
        limit = lim;
        state = m.containsKey("status") ? m.get("status") : "";
        percent = (int) val(m, "capacity", 0, 100);
        cycles = (int) val(m, "cycle_count", 1, 100000);
        try {
            float c = Integer.parseInt(m.get("temp")) / 10f;
            temp = c > -30 && c < 100 ? c : Float.NaN;
        } catch (NumberFormatException x) { temp = Float.NaN; }
        long uv = val(m, "voltage_now", 1000000, 20000000);
        mV = uv < 0 ? -1 : uv / 1000;
        try { mA = Math.abs(Long.parseLong(m.get("current_now"))) / 1000; } catch (NumberFormatException x) { mA = -1; }
        long full = val(m, "charge_full", 1, Long.MAX_VALUE), design = val(m, "charge_full_design", 1, Long.MAX_VALUE);
        long h = full > 0 && design > 0 ? Math.round(100.0 * full / design) : -1;
        health = h >= 20 && h <= 120 ? (int) h : -1;
    }

    private void dumpsys(Map<String, String> m) throws RootShell.ShellException {
        String[] st = {"", "", "Charging", "Discharging", "Not charging", "Full"};
        for (String l : e.sh.run("dumpsys battery </dev/null")) {
            int i = l.indexOf(':');
            if (i < 0) continue;
            String k = l.substring(0, i).trim(), v = l.substring(i + 1).trim();
            long n = Engine.num(v);
            if (k.equals("status") && n >= 2 && n <= 5) m.put("status", st[(int) n]);
            else if (k.equals("level")) m.put("capacity", v);
            else if (k.equals("temperature")) m.put("temp", v);
            else if (k.equals("voltage") && n > 0) m.put("voltage_now", String.valueOf(n < 100000 ? n * 1000 : n));
        }
    }

    private static long val(Map<String, String> m, String k, long lo, long hi) {
        String s = m.get(k);
        long v = s == null ? -1 : Engine.num(s);
        return v >= lo && v <= hi ? v : -1;
    }

    boolean charging() { return state.equals("Charging"); }

    String summary() {
        String s = state.equals("Charging") ? L.s("Tölt", "Charging") : state.equals("Full") ? L.s("Feltöltve", "Full") : state.equals("Discharging") ? L.s("Merül", "Discharging")
                : state.equals("Not charging") ? L.s("Csatlakoztatva, de nem tölt", "Plugged in, not charging") : L.s("Állapot: nincs adat", "Status: no data");
        return s + (percent < 0 ? "" : "  •  " + percent + "%");
    }

    String details() {
        StringBuilder b = new StringBuilder();
        b.append(L.s("Akku: ", "Battery: ")).append(Float.isNaN(temp) ? L.s("nincs adat", "no data") : String.format(Locale.ROOT, "%.1f °C", temp));
        b.append(L.s("\nÁram: ", "\nCurrent: ")).append(mA < 0 ? L.s("nincs adat", "no data") : mA + " mA")
         .append(L.s("   Feszültség: ", "   Voltage: ")).append(mV < 0 ? L.s("nincs adat", "no data") : String.format(Locale.ROOT, "%.2f V", mV / 1000f));
        if (mA >= 0 && mV > 0) b.append(String.format(Locale.ROOT, "   (%.1f W)", mA * mV / 1000000f));
        if (health > 0) b.append(L.s("\nKapacitás a kernel becslése szerint: a gyári ", "\nCapacity (kernel estimate): ")).append(health).append(L.s("%-a", "% of factory"));
        if (cycles > 0) b.append(L.s("\nTöltési ciklus: ", "\nCharge cycles: ")).append(cycles);
        if (charging()) b.append(L.s("\nTöltési hőkorlát: ", "\nCharging heat limit: ")).append(limit < 0 ? L.s("a kernel nem adja ki", "not exposed by the kernel") : limit == 0 ? L.s("most nem látszik", "none right now") : L.s("a rendszer most korlátoz", "the system is limiting now"));
        return b.toString();
    }

    /** Fájlnevek, jogosultságok és értékek; sorozatszámot nem olvas. */
    String diagnostics() throws RootShell.ShellException {
        StringBuilder b = new StringBuilder(L.s("\n=== TÖLTÉS ===\n", "\n=== CHARGING ===\n")).append(summary()).append('\n').append(details()).append('\n');
        String r = e.root;
        List<String> dirs = e.sh.run("for p in " + r + "/sys/class/power_supply/* " + r + "/sys/class/xm_power " + r
            + "/sys/class/xm_power/*; do [ -d \"$p\" ] && echo \"$p\"; done");
        for (String d : dirs) {
            if (!d.substring(r.length()).matches("/sys/class/[A-Za-z0-9_./-]+")) continue;
            b.append('\n').append(d.substring(r.length())).append('\n');
            try {
                for (String l : e.sh.run(READ + "for f in " + d + "/*; do [ -f \"$f\" ] || continue; n=${f##*/}\n"
                    + "case $n in *serial*|*sn|*_sn_*|uevent|*auth*|*key*|*secret*) continue;; esac\n"
                    + "w=-; case $(ls -l \"$f\") in ??w*) w=W;; esac; cc_rd \"$f\"; echo \"  $w $n = $v\"; done"))
                    b.append(l.length() > 160 ? l.substring(0, 160) : l).append('\n');
            } catch (RootShell.ShellException x) { b.append(L.s("  (nem válaszolt)\n", "  (no response)\n")); }
        }
        b.append(L.s("\nHűtési korlátok (most/max):\n", "\nCooling limits (now/max):\n"));
        for (String l : e.sh.run(READ + "for p in " + cool + "*; do cc_rd $p/type; a=$v; cc_rd $p/cur_state; c=$v; cc_rd $p/max_state\n"
            + "[ -n \"$a\" ] && echo \"  ${p##*/} $a $c/$v\"; done")) b.append(l).append('\n');
        return b.toString();
    }
}
