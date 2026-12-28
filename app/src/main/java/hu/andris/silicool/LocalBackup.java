package hu.andris.silicool;

import java.util.*;
import org.json.*;

/** Fájlba mentés: a fiókmentés beállításai, de belépőkód és coin nélkül. Nincs Android-függősége. */
final class LocalBackup {
    private static boolean kept(String k) { return k.startsWith("pass") || k.startsWith("coin"); }

    static String export(String snapshot) throws JSONException {
        JSONObject o = new JSONObject(snapshot);
        for (String k : keys(o)) if (kept(k)) o.remove(k);
        return o.toString();
    }

    /** A fájl beállításai az itteni belépőkóddal és coinokkal. Nem SiliCool-mentésre kivételt dob. */
    static String merge(String file, String here) throws JSONException {
        JSONObject f = new JSONObject(file), now = new JSONObject(here);
        if (f.optInt("v") != 1) throw new JSONException("v");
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
