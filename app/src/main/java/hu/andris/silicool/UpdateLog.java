package hu.andris.silicool;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Frissítés-követő: a releases repó updates.json fájlja, amit a készítő kézzel szerkeszt.
 * Csatornánként listázza a kiadásokat: ALFA (csak alfa-tesztelő), PRE-BETA, BETA, STABLE.
 */
final class UpdateLog {
    static final String URL = "https://raw.githubusercontent.com/andriszsigri5187/SiliCool-releases/main/updates.json";

    static final class Entry {
        final String version, channel, date, hu, en, es;
        /** true: még nem jött ki, a dátum a tervezett kiadás. */
        final boolean planned;
        /** Ettől a naptól (ÉÉÉÉ-HH-NN) látszik; üres: azonnal. */
        final String showFrom;
        Entry(String version, String channel, String date, String hu, String en, String es, boolean planned, String showFrom) {
            this.version = version; this.channel = channel; this.date = date; this.hu = hu; this.en = en; this.es = es; this.planned = planned; this.showFrom = showFrom;
        }
    }

    private UpdateLog() {}

    /** Hibás bejegyzés kimarad, nem dob hibát. */
    static List<Entry> parse(String json) {
        List<Entry> out = new ArrayList<>();
        if (json == null || json.trim().isEmpty()) return out;
        try {
            JSONArray a = new JSONArray(json);
            for (int i = 0; i < a.length(); i++) {
                JSONObject o = a.optJSONObject(i);
                if (o == null) continue;
                JSONObject n = o.optJSONObject("notes");
                String v = o.optString("version", ""), ch = o.optString("channel", "");
                if (v.isEmpty() || ch.isEmpty()) continue;
                out.add(new Entry(v, ch, o.optString("date", ""),
                        n == null ? "" : n.optString("hu", ""), n == null ? "" : n.optString("en", ""), n == null ? "" : n.optString("es", ""),
                        "planned".equals(o.optString("status", "")), o.optString("show_from", "")));
            }
        } catch (Exception e) {
            return new ArrayList<>();
        }
        return out;
    }

    /** Láthatóság: PRE-BETA mindenkinek; BETA csak BETA-nak; STABLE csak stabilnak; ALFA csak alfa-jelzővel. */
    static boolean visible(Entry e, int level, boolean alpha, String today) {
        if (!e.showFrom.isEmpty() && e.showFrom.compareTo(today) > 0) return false; // még nem jött el a dátum
        if (e.channel.equals("ALFA")) return alpha;
        if (e.channel.equals("PRE-BETA")) return true;             // mindenki látja
        if (e.channel.equals("BETA")) return level == Pass.BETA;   // csak a BETA-kulcsosok
        return e.channel.equals("STABLE") && level == Pass.STABLE; // csak a stabil felhasználók
    }

    /** Egy csatorna következő tervezett kiadása (a legkorábbi dátumú), vagy null. */
    static Entry nextPlanned(List<Entry> all, String channel) {
        Entry best = null;
        for (Entry e : all) if (e.planned && e.channel.equals(channel) && (best == null || e.date.compareTo(best.date) < 0)) best = e;
        return best;
    }

    /** A teljes lista dátum szerint csökkenő sorrendben (a készítő nézetéhez, szűrés nélkül). */
    static List<Entry> sortAll(List<Entry> all) {
        List<Entry> out = new ArrayList<>(all);
        Collections.sort(out, new Comparator<Entry>() {
            @Override public int compare(Entry a, Entry b) { return b.date.compareTo(a.date); }
        });
        return out;
    }

    /** Dátum szerint csökkenő sorrend. */
    static List<Entry> visibleSorted(List<Entry> all, int level, boolean alpha, String today) {
        List<Entry> out = new ArrayList<>();
        for (Entry e : all) if (visible(e, level, alpha, today)) out.add(e);
        Collections.sort(out, new Comparator<Entry>() {
            @Override public int compare(Entry a, Entry b) { return b.date.compareTo(a.date); }
        });
        return out;
    }
}
