package hu.andris.silicool;

import java.util.*;
import org.json.*;

/** Fájlba mentés: a fiókmentés beállításai, de belépőkód és coin nélkül. Nincs Android-függősége. */
final class LocalBackup {
    private static final String[] BOOLS = {"updAuto", "updSilent"}, INTS = {"tile", "channel", "themePro"};

    private static boolean kept(String k) { return k.startsWith("pass") || k.startsWith("coin"); }

    static String export(String snapshot) throws JSONException {
        JSONObject o = new JSONObject(snapshot);
        for (String k : keys(o)) if (kept(k)) o.remove(k);
        return o.toString();
    }

    /** Mentés a fiókmentésen kívüli beállításokkal együtt. */
    static String export(String snapshot, Map<String, ?> all) throws JSONException {
        JSONObject x = new JSONObject();
        for (String k : BOOLS) if (all.get(k) instanceof Boolean) x.put(k, all.get(k));
        for (String k : INTS) if (all.get(k) instanceof Integer) x.put(k, all.get(k));
        Object apps = all.get("drawer");
        if (apps instanceof Set) x.put("drawer", new JSONArray((Set<?>) apps));
        return new JSONObject(export(snapshot)).put("extra", x).toString();
    }

    /** A fájl kiegészítő beállításai ellenőrzött típussal, vagy null, ha régi mentés. */
    static Map<String, Object> extras(String file) throws JSONException {
        JSONObject x = new JSONObject(file).optJSONObject("extra");
        if (x == null) return null;
        Map<String, Object> m = new HashMap<String, Object>();
        for (String k : BOOLS) if (x.opt(k) instanceof Boolean) m.put(k, x.get(k));
        for (String k : INTS) if (x.opt(k) instanceof Integer && x.getInt(k) >= 0 && x.getInt(k) < 100) m.put(k, x.get(k));
        JSONArray a = x.optJSONArray("drawer");
        if (a != null) {
            Set<String> s = new HashSet<String>();
            for (int i = 0; i < a.length() && i < 200; i++) if (a.opt(i) instanceof String) s.add(a.getString(i));
            m.put("drawer", s);
        }
        return m;
    }

    /** A fájl beállításai az itteni belépőkóddal és coinokkal. Nem SiliCool-mentésre kivételt dob. */
    static String merge(String file, String here) throws JSONException {
        JSONObject f = new JSONObject(file), now = new JSONObject(here);
        if (f.optInt("v") != 1) throw new JSONException("v");
        f.remove("extra");
        for (String k : keys(f)) if (kept(k)) f.remove(k);
        for (String k : keys(now)) if (kept(k)) f.put(k, now.get(k));
        return f.toString();
    }

    private static List<String> keys(JSONObject o) {
        List<String> r = new ArrayList<String>();
        for (Iterator<?> it = o.keys(); it.hasNext(); ) r.add(String.valueOf(it.next()));
        return r;
    }
}
