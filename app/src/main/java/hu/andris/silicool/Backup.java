package hu.andris.silicool;

import java.util.*;
import org.json.*;

/** Mi kerül a fejlesztői fiók mentésébe. Bekapcsolt profil, root-engedély és Magisk modul szándékosan nem. */
final class Backup {
    private static final String PKG = "[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+", MODE = "mode_";
    private static final int[] OVER = {Engine.GAMING, Engine.DAILY, Engine.REST, Engine.MEDIUM};

    static boolean managed(String k) { return k.matches("own|over_\\d|threshold|themeColor|themeGray|lang|games|kill|passHash|passLevel|coins|coinOwned|coinDay|coinUseDay|coinUseN|coinFbDay|coinJoined") || k.startsWith(MODE); }

    /** Azonos beállításokból mindig ugyanaz a szöveg lesz. */
    static String make(Map<String, ?> prefs) throws JSONException {
        StringBuilder s = new StringBuilder("{\"v\":1");
        for (Map.Entry<String, ?> e : new TreeMap<String, Object>(prefs).entrySet()) {
            if (!managed(e.getKey())) continue;
            Object v = e.getValue();
            String t = v instanceof Set ? new JSONArray(new ArrayList<Object>(new TreeSet<Object>((Set<?>) v))).toString() : v instanceof String ? JSONObject.quote((String) v) : String.valueOf(v);
            s.append(',').append(JSONObject.quote(e.getKey())).append(':').append(t);
        }
        return s.append('}').toString();
    }
    /** Csak ismert kulcsot és érvényes értéket ad vissza (String, Integer, Boolean vagy Set). */
    static Map<String, Object> read(String json) throws JSONException {
        JSONObject o = new JSONObject(json);
        Map<String, Object> m = new TreeMap<String, Object>();
        StringBuilder own = new StringBuilder();
        for (Presets.Preset p : Presets.all(o.optString("own", ""))) own.append(Presets.write(p.name, p.values)).append('\n');
        if (own.length() > 0) m.put("own", own.toString());
        for (int p : OVER) {
            Presets.Preset x = Presets.read(o.optString("over_" + p, ""));
            if (x != null) m.put("over_" + p, Presets.write("", x.values));
        }
        int t = o.optInt("threshold", 0), c = o.optInt("themeColor", -1);
        if (t >= 70 && t <= 85) m.put("threshold", t);
        if (c >= 0 && c <= 5) m.put("themeColor", c);
        if (o.has("themeGray")) m.put("themeGray", o.optBoolean("themeGray"));
        for (String k : new String[]{"coins", "coinOwned", "coinDay", "coinUseDay", "coinUseN", "coinFbDay"}) if (o.has(k)) m.put(k, o.optInt(k));
        if (o.has("coinJoined")) m.put("coinJoined", o.optBoolean("coinJoined"));
        String l = o.optString("lang", ""), h = o.optString("passHash", "");
        if (l.equals("hu") || l.equals("en") || l.equals("es")) m.put("lang", l);
        if (h.matches("[0-9a-f]{32}")) {
            int lv = o.optInt("passLevel", Pass.DEV); // a régi mentésekben még nem volt szint, és csak fejlesztőinek volt fiókja
            m.put("passHash", h);
            m.put("passLevel", lv == Pass.DEV ? Pass.DEV : Pass.BETA);
        }
        for (String k : new String[]{"games", "kill"}) {
            JSONArray a = o.optJSONArray(k);
            if (a == null) continue;
            Set<String> s = new HashSet<String>();
            for (int i = 0; i < a.length() && i < 500; i++) if (a.optString(i).matches(PKG)) s.add(a.optString(i));
            m.put(k, s);
        }
        for (Iterator<?> it = o.keys(); it.hasNext(); ) {
            String k = String.valueOf(it.next());
            int v = o.optInt(k, -1);
            if (k.startsWith(MODE) && k.substring(MODE.length()).matches(PKG) && (v == Engine.REST || v == Engine.MEDIUM || v == Engine.GAMING)) m.put(k, v);
        }
        return m;
    }

    /** A mentett kód kell-e az itteni helyett: ha itt nincs, vagy a mentett legalább akkora szintű. */
    static boolean takePass(int here, Map<String, Object> saved) { return saved.containsKey("passHash") && (Integer) saved.get("passLevel") >= here; }

    static final int SAME = 0, UPLOAD = 1, DOWNLOAD = 2, ASK = 3;
    /** Hármas összevetés: mi van itt, mi van a felhőben, és mi volt a legutóbbi közös állapot. */
    static int decide(String here, String cloud, String base) {
        if (cloud == null) return UPLOAD;
        if (cloud.equals(here)) return SAME;
        if (here.equals(base)) return DOWNLOAD;
        if (cloud.equals(base)) return UPLOAD;
        return ASK;
    }
}
