package hu.andris.silicool;

import java.util.HashMap;

/** Spanyol szöveg kereső: a magyar literál a kulcs, a spanyol a válasz. Ha nincs meg, L.s angolra esik vissza. */
final class Es {
    private static HashMap<String, String> map;

    static synchronized String get(String hu) {
        if (map == null) {
            HashMap<String, String> m = new HashMap<String, String>();
            load(m, EsA.P);
            load(m, EsB.P);
            load(m, EsC.P);
            map = m;
        }
        return map.get(hu);
    }

    private static void load(HashMap<String, String> m, String[] p) {
        for (int i = 0; i + 1 < p.length; i += 2) m.put(p[i], p[i + 1]);
    }
}
