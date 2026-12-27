package hu.andris.silicool;

import android.os.Build;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/**
 * Készülék- és chipfelismerés indításkor. Csak olvas (Build adatok, getprop, sysfs), root nem kell,
 * és semmit nem állít át.
 */
final class Device {
    private static Device cur;

    /** A készülék neve, pl. "Xiaomi 17T". */
    final String phone;
    /** A chip gyártója és kódja. Ha nem látszik, "ismeretlen". */
    final String chip;
    /** Logikai magok száma. */
    final int cores;
    /** Fürtönként egy sor, pl. "CPU 0-3: 0,30-2,00 GHz". */
    final List<String> clusters = new ArrayList<String>();
    /** Van-e olvasható órajel-szabályzó. Enélkül az app nem tud órajelet állítani. */
    final boolean cpufreq;

    private Device() {
        String maker = clean(Build.MANUFACTURER);
        String name = prop("ro.product.marketname");
        if (name.isEmpty()) name = clean(Build.MODEL);
        if (!maker.isEmpty() && !name.toLowerCase(L.loc()).startsWith(maker.toLowerCase(L.loc()))) name = maker + " " + name;
        phone = name.isEmpty() ? L.s("ismeretlen készülék", "unknown device") : name;

        // Újabb Androidon a Build adja a chip adatát; régebbin a getprop, végül a hardver neve.
        String socMaker = field("SOC_MANUFACTURER");
        if (socMaker.isEmpty()) socMaker = prop("ro.soc.manufacturer");
        String soc = field("SOC_MODEL");
        if (soc.isEmpty()) soc = prop("ro.soc.model");
        if (soc.isEmpty()) soc = prop("ro.board.platform");
        if (soc.isEmpty()) soc = clean(Build.HARDWARE);
        // Csak a telefon saját adata: gyártó és chipkód. Marketing-nevet nem tippelünk.
        String all = ((socMaker.isEmpty() ? "" : socMaker + " ") + soc).trim();
        chip = all.isEmpty() ? L.s("ismeretlen", "unknown") : all;

        cores = Runtime.getRuntime().availableProcessors();
        List<File> pols = new ArrayList<File>();
        File[] dirs = new File("/sys/devices/system/cpu/cpufreq").listFiles();
        if (dirs != null) for (File f : dirs) if (f.getName().startsWith("policy")) pols.add(f);
        Collections.sort(pols, new Comparator<File>() { @Override public int compare(File x, File y) {
            int lx = x.getName().length(), ly = y.getName().length();
            return lx != ly ? lx - ly : x.getName().compareTo(y.getName());
        } });
        boolean any = false;
        for (File p : pols) {
            long lo, hi;
            try {
                lo = Long.parseLong(read(new File(p, "cpuinfo_min_freq")));
                hi = Long.parseLong(read(new File(p, "cpuinfo_max_freq")));
            } catch (NumberFormatException e) { continue; }
            any = true;
            clusters.add("CPU " + cpus(read(new File(p, "related_cpus"))) + ": " + ghz(lo) + "-" + ghz(hi) + " GHz");
        }
        cpufreq = any;
    }

    static Device get() {
        if (cur == null) cur = new Device();
        return cur;
    }

    private static String cpus(String rel) {
        if (rel == null || rel.isEmpty()) return "?";
        String[] ids = rel.split("\\s+");
        try {
            int a = Integer.parseInt(ids[0]), b = Integer.parseInt(ids[ids.length - 1]);
            return a == b ? String.valueOf(a) : a + "-" + b;
        } catch (NumberFormatException e) { return rel; }
    }

    private static String ghz(long khz) { return String.format(L.loc(), "%.2f", khz / 1e6); }

    private static String clean(String s) {
        if (s == null) return "";
        s = s.trim();
        return s.equalsIgnoreCase("unknown") || s.equals("null") ? "" : s;
    }

    /** Build mezők, amelyek csak újabb Androidon léteznek (pl. SOC_MODEL, API 31-től). */
    private static String field(String name) {
        try {
            Object v = Build.class.getField(name).get(null);
            return v == null ? "" : clean(v.toString());
        } catch (Exception e) { return ""; }
    }

    private static String prop(String key) {
        Process p = null;
        BufferedReader r = null;
        try {
            p = Runtime.getRuntime().exec(new String[]{"getprop", key});
            r = new BufferedReader(new InputStreamReader(p.getInputStream()));
            return clean(r.readLine());
        } catch (IOException e) { return ""; }
        finally { close(r); if (p != null) p.destroy(); }
    }

    private static String read(File f) {
        BufferedReader r = null;
        try {
            r = new BufferedReader(new FileReader(f));
            String s = r.readLine();
            return s == null ? null : s.trim();
        } catch (IOException e) { return null; }
        finally { close(r); }
    }

    private static void close(BufferedReader r) {
        if (r != null) try { r.close(); } catch (IOException ignored) { }
    }
}
