package hu.andris.silicool;

import java.util.*;
import java.util.regex.*;

/** Saját és átírt profilok szövegként: SCP1|név|egység:min-max;egység:min-max. Megosztani is így lehet. */
final class Presets {
    static final class Preset {
        String name = "";
        final Map<String, Engine.Limit> values = new LinkedHashMap<String, Engine.Limit>();
    }
    private static final Pattern LINE = Pattern.compile("SCP1\\|([^|\\n]{0,40})\\|((?:[A-Za-z0-9_.-]{1,40}:\\d{1,12}-\\d{1,12};?){1,12})");

    static String name(String s) {
        String t = s.replaceAll("[|\\p{Cntrl}]", " ").trim();
        return t.length() > 30 ? t.substring(0, 30).trim() : t;
    }
    static String write(String name, Map<String, Engine.Limit> v) {
        StringBuilder s = new StringBuilder("SCP1|").append(name(name)).append('|');
        for (Map.Entry<String, Engine.Limit> e : v.entrySet()) s.append(e.getKey()).append(':').append(e.getValue().min).append('-').append(e.getValue().max).append(';');
        return s.toString();
    }
    /** Egy üzenetből is kiszedi az első profilt; null, ha nincs benne. */
    static Preset read(String text) {
        List<Preset> l = all(text);
        return l.isEmpty() ? null : l.get(0);
    }
    static List<Preset> all(String text) {
        List<Preset> l = new ArrayList<Preset>();
        for (Matcher m = LINE.matcher(text); m.find(); ) {
            Preset p = new Preset();
            p.name = name(m.group(1));
            for (String x : m.group(2).split(";")) {
                int c = x.lastIndexOf(':'), d = x.indexOf('-', c);
                p.values.put(x.substring(0, c), new Engine.Limit(Long.parseLong(x.substring(c + 1, d)), Long.parseLong(x.substring(d + 1))));
            }
            l.add(p);
        }
        return l;
    }

    /** A legközelebbi, ezen a telefonon választható lépés. */
    private static int nearest(long[] f, long v) {
        int b = 0;
        for (int i = 1; i < f.length; i++) if (Math.abs(f[i] - v) < Math.abs(f[b] - v)) b = i;
        return b;
    }
    /** Bármilyen értékből érvényeset csinál: csak a kernel listájából, a gyári maximumon és a legkisebb megengedett maximumon belül. */
    static Engine.Limit fit(Engine.Domain d, Engine.Limit l) {
        int hi = Math.max(d.maxFloorIndex(), nearest(d.freqs, l.max)), lo = Math.min(hi, nearest(d.freqs, l.min));
        return new Engine.Limit(d.freqs[lo], d.freqs[hi]);
    }
    /** Hiányzó egységnél az alapérték marad. */
    static Map<String, Engine.Limit> fit(List<Engine.Domain> ds, Map<String, Engine.Limit> base, Map<String, Engine.Limit> v) {
        Map<String, Engine.Limit> m = new LinkedHashMap<String, Engine.Limit>(base);
        for (Engine.Domain d : ds) if (d.controllable() && v.containsKey(d.id)) m.put(d.id, fit(d, v.get(d.id)));
        return m;
    }
}
