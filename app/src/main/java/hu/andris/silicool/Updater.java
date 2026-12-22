package hu.andris.silicool;

import java.io.*;
import java.net.*;
import org.json.*;

/** Új kiadás keresése a GitHubon. Csak lekérdez: semmit nem küld a telefonról, és nem telepít magától. */
final class Updater {
    static final String API = "https://api.github.com/repos/andriszsigri5187/SiliCool/releases?per_page=30";
    /** A tesztelői kódok lenyomatai. */
    static final String TESTERS = "https://raw.githubusercontent.com/andriszsigri5187/SiliCool/main/testers.txt";

    /** Pár bájtos fájl a legutóbbi verziószámmal: ezt sűrűn is lehet nézni, a GitHub API-t óránként csak 60-szor. */
    static final String LATEST = "https://raw.githubusercontent.com/andriszsigri5187/SiliCool/main/latest.txt";

    /** A fájl első verziószáma, vagy üres. */
    static String latest(String file) {
        for (String l : file.split("\n")) if (l.trim().matches("\\d{1,4}(\\.\\d{1,4}){1,3}")) return l.trim();
        return "";
    }
    /**
     * Kell-e most a teljes lekérdezés. 6 óránként mindenképp; különben csak új verziószámnál, amiről még nem szóltunk.
     * Ha egy számhoz még nem volt (nekünk szóló) kiadás, 10 percenként próbálja újra.
     */
    static boolean needApi(String latest, String current, String noted, String skipped, String missed, long missAgeMs, long apiAgeMs) {
        if (apiAgeMs < 0 || apiAgeMs >= 6 * 3600000L) return true;
        if (latest.isEmpty() || compare(latest, current) <= 0 || latest.equals(noted) || latest.equals(skipped)) return false;
        return !latest.equals(missed) || missAgeMs < 0 || missAgeMs >= 600000L;
    }

    static final class Release {
        final String version, notes, url;
        Release(String version, String notes, String url) { this.version = version; this.notes = notes; this.url = url; }
    }

    /** A legújabb, a mostaninál újabb kiadás, vagy null. */
    static Release check(String current, int level) throws IOException, JSONException { return newest(get(API), current, level); }

    static String get(String url) throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        try {
            c.setConnectTimeout(10000);
            c.setReadTimeout(10000);
            c.setRequestProperty("Accept", url.equals(API) ? "application/vnd.github+json" : "text/plain");
            c.setRequestProperty("User-Agent", "SiliCool");
            if (c.getResponseCode() != 200) throw new IOException("HTTP " + c.getResponseCode());
            InputStream in = c.getInputStream();
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            for (int n; (n = in.read(buf)) > 0 && b.size() < 3000000; ) b.write(buf, 0, n);
            return b.toString("UTF-8");
        } finally { c.disconnect(); }
    }

    /**
     * Stabil: kész kiadás (amíg egy sincs, addig a béta). Béta: az előzetes kiadás is. Fejlesztői: a „-dev” végű is.
     * A régebbi appok a „-dev” címkét nem ismerik fel, így arról nem szólnak.
     */
    static Release newest(String json, String current, int level) throws JSONException {
        JSONArray a = new JSONArray(json);
        boolean stable = false;
        for (int i = 0; i < a.length(); i++) {
            JSONObject o = a.getJSONObject(i);
            stable |= !o.optBoolean("draft") && !o.optBoolean("prerelease") && o.optString("tag_name", "").matches("[vV]?\\d{1,4}(\\.\\d{1,4}){1,3}");
        }
        Release best = null;
        for (int i = 0; i < a.length(); i++) {
            JSONObject o = a.getJSONObject(i);
            String v = o.optString("tag_name", "").replaceFirst("^[vV]", ""), url = o.optString("html_url", "");
            boolean dev = v.endsWith("-dev");
            if (dev) v = v.substring(0, v.length() - 4);
            if (dev ? level < Pass.DEV : level < Pass.BETA && stable && o.optBoolean("prerelease")) continue;
            if (o.optBoolean("draft") || !v.matches("\\d{1,4}(\\.\\d{1,4}){1,3}") || !url.matches("https://github\\.com/[A-Za-z0-9-]+/SiliCool/releases/.*")) continue;
            if (compare(v, best == null ? current : best.version) > 0) best = new Release(v, o.isNull("body") ? "" : o.optString("body", ""), url);
        }
        return best;
    }

    /** Egy verzióról egyszer szól, a kihagyottról soha. */
    static boolean worthNotice(Release r, String skipped, String noted) { return r != null && !r.version.equals(skipped) && !r.version.equals(noted); }

    static int compare(String a, String b) {
        String[] x = a.split("\\."), y = b.split("\\.");
        for (int i = 0; i < Math.max(x.length, y.length); i++) {
            long p = i < x.length ? Math.max(0, Engine.num(x[i])) : 0, q = i < y.length ? Math.max(0, Engine.num(y[i])) : 0;
            if (p != q) return p < q ? -1 : 1;
        }
        return 0;
    }

    /** A „## Magyar” / „## English” részből a választott nyelv; ha nincs ilyen, az egész szöveg. */
    static String notes(String body, boolean en) {
        String want = en ? "english" : "magyar", all = "", mine = "";
        boolean in = false;
        for (String l : body.replace("\r", "").split("\n")) {
            if (l.startsWith("#")) {
                String h = l.replaceFirst("^#+\\s*", "").trim().toLowerCase(java.util.Locale.ROOT);
                if (h.equals("magyar") || h.equals("english")) { in = h.equals(want); continue; }
            }
            String t = l.replaceFirst("^#+\\s*", "").replaceFirst("^\\s*[-*]\\s+", "•  ").replace("**", "").replace("`", "");
            all += t + "\n";
            if (in) mine += t + "\n";
        }
        String r = (mine.trim().isEmpty() ? all : mine).trim();
        return r.length() > 1500 ? r.substring(0, 1500) + "…" : r;
    }
}
