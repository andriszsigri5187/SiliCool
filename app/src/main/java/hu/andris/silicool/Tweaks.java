package hu.andris.silicool;

import java.util.*;

/** Root nélkül, Shizukuval is állítható dolgok: képfrissítés és energiatakarékos mód. */
final class Tweaks {
    private static final String[] KEYS = {"system peak_refresh_rate", "system min_refresh_rate", "secure miui_refresh_rate", "secure user_refresh_rate", "system user_refresh_rate"};
    private final Engine e;
    volatile int lowPower = -1; // -1 ismeretlen

    Tweaks(Engine e) { this.e = e; }

    private String one(String cmd) throws RootShell.ShellException {
        List<String> l = e.sh.run(cmd + " </dev/null");
        return l.isEmpty() ? "" : l.get(l.size() - 1).trim();
    }

    /** A mostani értékek visszaállítható alakban. */
    String snapshot() throws RootShell.ShellException {
        StringBuilder b = new StringBuilder();
        for (String k : KEYS) {
            String v = one("settings get " + k);
            b.append(k).append('=').append(v.matches("[0-9]{1,3}(\\.[0-9]{1,4})?") ? v : "null").append(';');
        }
        return b.toString();
    }

    /** Csak a telefonon már létező kulcsokat írja, plusz az Android alapkulcsát. */
    boolean setHz(int hz, String saved) throws RootShell.ShellException {
        if (hz != 60 && hz != 90 && hz != 120 && hz != 144) return false;
        boolean ok = true;
        for (String part : saved.split(";")) {
            int i = part.indexOf('=');
            if (i < 0) continue;
            String k = part.substring(0, i), v = part.substring(i + 1);
            if (!Arrays.asList(KEYS).contains(k)) continue;
            boolean main = k.equals(KEYS[0]);
            if (v.equals("null") && !main) continue;
            if (k.equals(KEYS[1]) && Float.parseFloat(v) <= hz) { one("settings put " + k + " " + v); continue; } // a minimum csak akkor kell, ha fölötte volna
            one("settings put " + k + " " + hz);
            String now = one("settings get " + k);
            if (!now.equals(String.valueOf(hz)) && !now.equals(hz + ".0")) ok = false;
        }
        return ok;
    }

    void restoreHz(String saved) throws RootShell.ShellException {
        for (String part : saved.split(";")) {
            int i = part.indexOf('=');
            if (i < 0) continue;
            String k = part.substring(0, i), v = part.substring(i + 1);
            if (!Arrays.asList(KEYS).contains(k)) continue;
            if (v.matches("[0-9.]+")) one("settings put " + k + " " + v);
            else if (k.equals(KEYS[0])) one("settings delete " + k);
        }
    }

    boolean setLowPower(boolean on) throws RootShell.ShellException {
        one("cmd power set-mode " + (on ? 1 : 0));
        read();
        return lowPower == (on ? 1 : 0);
    }
    void read() throws RootShell.ShellException {
        String v = one("settings get global low_power");
        lowPower = v.equals("1") ? 1 : v.equals("0") || v.equals("null") ? 0 : -1;
    }
}
