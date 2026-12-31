package hu.andris.silicool;

import java.util.ArrayList;
import java.util.List;

/**
 * Hőmérséklet-napló: soronként "ms,tized_fok". Csak a telefonon tárolódik, nem megy el sehova.
 * Tiszta Java, Android nélkül is tesztelhető.
 */
final class TempLog {
    static final long HOUR = 3600_000L;
    static final long DAY = 24 * HOUR;
    /** 90 napig őrzi a mintákat, utána eldobja őket. */
    static final long KEEP = 90 * DAY;

    private TempLog() {}

    /** Hozzáfűz egy mintát (tizedfokban), és eldobja a KEEP-nél régebbi sorokat. */
    static String add(String log, long nowMs, int tenths) {
        StringBuilder b = new StringBuilder();
        long cut = nowMs - KEEP;
        for (long[] r : parse(log)) if (r[0] >= cut) b.append(r[0]).append(',').append(r[1]).append('\n');
        b.append(nowMs).append(',').append(tenths).append('\n');
        return b.toString();
    }

    /** Az érvénytelen sorok kimaradnak. */
    static List<long[]> parse(String log) {
        List<long[]> out = new ArrayList<>();
        if (log == null || log.isEmpty()) return out;
        for (String line : log.split("\n")) {
            String[] p = line.trim().split(",");
            if (p.length != 2) continue;
            try { out.add(new long[] { Long.parseLong(p[0]), Long.parseLong(p[1]) }); }
            catch (NumberFormatException e) { /* sérült sor: kihagyjuk */ }
        }
        return out;
    }

    /** Átlag Celsius-fokban az utolsó {@code window} ms-ben. NaN, ha nincs minta. */
    static double average(String log, long nowMs, long window) {
        double sum = 0;
        int n = 0;
        for (long[] r : parse(log)) {
            if (r[0] > nowMs || nowMs - r[0] > window) continue;
            sum += r[1] / 10.0;
            n++;
        }
        return n == 0 ? Double.NaN : sum / n;
    }

    /** Hány minta esik az ablakba. */
    static int count(String log, long nowMs, long window) {
        int n = 0;
        for (long[] r : parse(log)) if (r[0] <= nowMs && nowMs - r[0] <= window) n++;
        return n;
    }
}
