package hu.andris.silicool;

import java.text.SimpleDateFormat;
import java.util.*;

/** Az utolsó percek mérései a memóriában: a béta grafikonhoz és a fejlesztői naplóhoz. Fájlba nem ír, sehova nem küldi. */
final class Trace {
    private static final int MAX = 400;
    private final ArrayDeque<String> lines = new ArrayDeque<String>();
    private final ArrayDeque<float[]> points = new ArrayDeque<float[]>();

    /** A tartós műveleti napló fájlja; ha nincs megadva, csak a memóriában marad minden. */
    java.io.File file;
    private String lastProfile;
    private boolean lastThrottle;
    private static final int KEEP = 40000;

    /** Profilváltás, hővédelem és hibaüzenet kerül be, a mérések nem. */
    private void operation(String what) {
        if (file == null) return;
        try {
            String all = operations() + new SimpleDateFormat("MM-dd HH:mm:ss", Locale.ROOT).format(new Date()) + "  " + what.replace('\n', ' ') + "\n";
            if (all.length() > KEEP) all = all.substring(all.length() - KEEP);
            try (java.io.OutputStream o = new java.io.FileOutputStream(file)) { o.write(all.getBytes("UTF-8")); }
        } catch (java.io.IOException ignored) { /* a napló hibája nem állíthatja le az appot */ }
    }

    synchronized String operations() {
        if (file == null || !file.isFile()) return "";
        try (java.io.InputStream in = new java.io.FileInputStream(file)) {
            java.io.ByteArrayOutputStream b = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            for (int n; (n = in.read(buf)) > 0; ) b.write(buf, 0, n);
            return b.toString("UTF-8");
        } catch (java.io.IOException x) { return ""; }
    }

    synchronized void add(Engine e, String profile, String event) {
        if (e.ready) {
            if (!profile.equals(lastProfile)) { lastProfile = profile; operation("Profil: " + profile); }
            if (e.throttled != lastThrottle) { lastThrottle = e.throttled; operation(e.throttled ? "HEAT GUARD ON" : "HEAT GUARD OFF"); }
        }
        if (event != null) operation(event);
        StringBuilder s = new StringBuilder(new SimpleDateFormat("HH:mm:ss", Locale.ROOT).format(new Date()));
        int load = -1;
        if (e.ready) {
            s.append(" CPU ").append(n(e.cpuTemp)).append(" GPU ").append(n(e.gpuTemp)).append(' ').append(profile);
            for (Engine.Domain d : e.domains) {
                if (!d.gpu) load = Math.max(load, d.usage);
                s.append(" | ").append(d.id.substring(d.id.lastIndexOf('/') + 1)).append(' ').append(d.mhz(d.cur)).append(" (").append(d.mhz(d.min)).append('-').append(d.mhz(d.max)).append(") ").append(d.usage).append('%');
            }
            if (e.throttled) s.append(" | HEAT GUARD");
            points.add(new float[]{e.cpuTemp, load < 0 ? Float.NaN : load});
            if (points.size() > MAX) points.poll();
        }
        if (event != null) s.append(" | ").append(event.replace('\n', ' '));
        lines.add(s.toString());
        if (lines.size() > MAX) lines.poll();
    }
    private static String n(float v) { return Float.isNaN(v) ? "-" : String.format(Locale.ROOT, "%.1f", v); }

    /** Törli a memóriabeli mérési pontokat, a sorokat és a műveleti naplófájlt. Visszaadja, sikerült-e a fájl törlése. */
    synchronized boolean clear() {
        lines.clear();
        points.clear();
        lastProfile = null;
        lastThrottle = false;
        return file == null || !file.exists() || file.delete();
    }

    synchronized String text() {
        StringBuilder b = new StringBuilder();
        for (String l : lines) b.append(l).append('\n');
        return b.toString();
    }
    synchronized void fill(Stress.Stats s) {
        s.temp.clear(); s.speed.clear();
        for (float[] p : points) { s.temp.add(p[0]); s.speed.add(p[1]); }
    }

    /** A mérési pontok CSV-ben: sorszám, CPU-hőmérséklet (°C), terhelés (%). Hiányzó érték üres cella. */
    synchronized String csv() { return toCsv(points); }

    static String toCsv(Iterable<float[]> pts) {
        StringBuilder b = new StringBuilder("index,cpu_temp_c,load_percent\n");
        int i = 0;
        for (float[] p : pts) b.append(++i).append(',').append(cell(p[0])).append(',').append(cell(p[1])).append('\n');
        return b.toString();
    }
    private static String cell(float v) { return Float.isNaN(v) ? "" : String.format(Locale.ROOT, "%.1f", v); }
}
