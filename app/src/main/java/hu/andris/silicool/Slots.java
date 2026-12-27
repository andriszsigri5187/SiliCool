package hu.andris.silicool;

import org.json.JSONObject;

/**
 * A Beállítások tesztelői kártyáján látszó szabad helyek száma.
 * Az app csak OLVASSA a GitHubon lévő slots.json fájlt, sehova nem ír.
 * A fájlt csak a készítő tudja megváltoztatni: a bot /slots parancsa csak a készítő
 * Telegram-fiókjától fogad el parancsot, a feltöltést pedig a készítő GitHub-fiókjával végzi.
 * A fájl csak számokat és a lezárt állapotot tartalmaz, kódot soha.
 */
final class Slots {
    static final String URL = "https://raw.githubusercontent.com/andriszsigri5187/SiliCool-releases/main/slots.json";

    /** A slots.json tartalmából kártyaszöveget készít. Hibás vagy hiányos adatnál kivételt dob. */
    static String format(String json) throws Exception {
        JSONObject o = new JSONObject(json);
        StringBuilder b = new StringBuilder(L.s("Szabad helyek, frissítve: ", "Free places, updated: ") + o.getString("updated"));
        b.append('\n').append(line(L.s("Béta", "Beta"), o.getJSONObject("beta")));
        b.append('\n').append(line(L.s("Fejlesztői", "Developer"), o.getJSONObject("dev")));
        if (o.has("creator")) b.append('\n').append(line(L.s("Készítői", "Creator"), o.getJSONObject("creator")));
        return b.toString();
    }

    private static String line(String name, JSONObject l) throws Exception {
        if (l.getBoolean("closed")) return name + ": " + L.s("jelentkezés most zárva", "applications closed for now");
        return name + ": " + l.getInt("free") + L.s(" szabad, ", " free, ") + l.getInt("given") + L.s(" kiadva", " given out");
    }
}
