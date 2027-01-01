package hu.andris.silicool;

import java.io.*;
import java.net.*;
import org.json.*;

/** Új kiadás keresése a GitHubon. Csak lekérdez: semmit nem küld a telefonról, és nem telepít magától. */
final class Updater {
    static final String API = "https://api.github.com/repos/andriszsigri5187/SiliCool-releases/releases?per_page=30";
    /** A tesztelői kódok lenyomatai. */
    static final String TESTERS = "https://raw.githubusercontent.com/andriszsigri5187/SiliCool-releases/main/testers.txt";

    /** Pár bájtos fájl a legutóbbi verziószámmal: ezt sűrűn is lehet nézni, a GitHub API-t óránként csak 60-szor. */
    static final String LATEST = "https://raw.githubusercontent.com/andriszsigri5187/SiliCool-releases/main/latest.txt";
    /** Verziószám: 2–5 rész, a részei legfeljebb 8 jegyűek (pl. 1.0.5.10 vagy 1.0.6.0.20261224). A végén állhat „.BETA” (pl. 2.0.3.1.BETA); a sorrendben a számsor dönt. */
    static final String VER = "\\d{1,4}(\\.\\d{1,8}){1,4}(\\.(BETA|ALPHA))?";

    /** A fájl első verziószáma, vagy üres. */
    static String latest(String file) {
        for (String l : file.split("\n")) if (l.trim().matches(VER)) return l.trim();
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

    /** A GitHub-limit (403/429): nem hálózati hiba, külön szöveget kap. minutes: hány perc múlva nyit újra, 0 = nem tudni. */
    static final class RateLimited extends IOException {
        final long minutes;
        RateLimited(long m) { super("RATE_LIMIT"); minutes = m; }
    }

    /** Ez a szöveg jelenik meg, ha nem sikerült elérni a GitHubot. */
    static String failText(Exception e) {
        if (e instanceof RateLimited) {
            long m = ((RateLimited) e).minutes;
            if (m > 0) return L.s3("A GitHub most nem enged több lekérdezést. Próbáld újra kb. " + m + " perc múlva.", "GitHub is not allowing more requests right now. Try again in about " + m + " min.", "GitHub no permite más consultas ahora. Inténtalo de nuevo en unos " + m + " min.");
            return L.s3("A GitHub most nem enged több lekérdezést. Próbáld később.", "GitHub is not allowing more requests right now. Try again later.", "GitHub no permite más consultas ahora. Inténtalo más tarde.");
        }
        return L.s("Nem értem el a GitHubot. Van internet?", "Could not reach GitHub. Are you online?");
    }

    /** Hány perc múlva nyit újra a GitHub-limit (X-RateLimit-Reset), legalább 1; 0, ha nem tudni. */
    private static long minutesUntilReset(HttpURLConnection c) {
        try {
            long reset = Long.parseLong(String.valueOf(c.getHeaderField("X-RateLimit-Reset")).trim());
            return Math.max(1, (reset * 1000L - System.currentTimeMillis()) / 60000L);
        } catch (NumberFormatException e) { return 0; }
    }

    static final class Release {
        final String version, notes, url, apk;
        /** Kiadás dátuma (ÉÉÉÉ-HH-NN) és az APK mérete bájtban; ha nem ismert, üres, illetve 0. */
        String date = "";
        long size;
        /** A közzétett APK SHA-256 lenyomata (64 hex), ha van; különben üres. */
        String digest = "";
        Release(String version, String notes, String url) { this(version, notes, url, ""); }
        /** apk: a telepíthető APK közvetlen címe a GitHubról, vagy üres, ha nincs ilyen. */
        Release(String version, String notes, String url, String apk) { this.version = version; this.notes = notes; this.url = url; this.apk = apk; }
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
            int code = c.getResponseCode();
            if (code == 403 || code == 429) throw new RateLimited(minutesUntilReset(c)); // a GitHub-limit: nem hálózati hiba
            if (code != 200) throw new IOException("HTTP " + code);
            InputStream in = c.getInputStream();
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            for (int n; (n = in.read(buf)) > 0 && b.size() < 3000000; ) b.write(buf, 0, n);
            return b.toString("UTF-8");
        } finally { c.disconnect(); }
    }

    /**
     * Csatornánként külön: STABLE csak a kész kiadásokat, BETA csak a béta kiadásokat, PRE-BETA csak a „-dev” végűeket kapja.
     * Egyik csatorna sem kap a másik kiadásaiból. A béta: a „.BETA” végű vagy előzetesként jelölt kiadás.
     */
    static Release newest(String json, String current, int level) throws JSONException {
        JSONArray a = new JSONArray(json);
        String want = level >= Pass.DEV ? "dev" : level >= Pass.BETA ? "beta" : "stable";
        Release best = null;
        for (int i = 0; i < a.length(); i++) {
            JSONObject o = a.getJSONObject(i);
            String v = o.optString("tag_name", "").replaceFirst("^[vV]", ""), url = o.optString("html_url", "");
            boolean dev = v.endsWith("-dev");
            if (dev) v = v.substring(0, v.length() - 4);
            String kind = dev || v.endsWith(".ALPHA") ? "dev" : v.endsWith(".BETA") || o.optBoolean("prerelease") ? "beta" : "stable";
            if (!kind.equals(want)) continue;
            if (o.optBoolean("draft") || !v.matches(VER) || !url.matches("https://github\\.com/[A-Za-z0-9-]+/SiliCool(-releases)?/releases/.*")) continue;
            if (compare(v, best == null ? current : best.version) > 0) {
                best = new Release(v, o.isNull("body") ? "" : o.optString("body", ""), url, apkUrl(o.optJSONArray("assets"), v));
                String d = o.optString("published_at", "");
                best.date = d.length() >= 10 ? d.substring(0, 10) : "";
                best.size = apkSize(o.optJSONArray("assets"), v);
                best.digest = ApkCheck.digest(o.optJSONArray("assets"), v);
            }
        }
        return best;
    }

    /** Az APK mérete, ha a kiadásban van ilyen nevű fájl; egyébként 0. */
    static long apkSize(JSONArray assets, String v) {
        if (assets == null) return 0;
        for (int i = 0; i < assets.length(); i++) {
            JSONObject a = assets.optJSONObject(i);
            if (a != null && ("SiliCool-" + v + ".apk").equals(a.optString("name", ""))) return Math.max(0, a.optLong("size", 0));
        }
        return 0;
    }

    /** A változásokat két részre bontja: {újdonságok, hibajavítások}. A hibajavítás a „Javítás”, „Hiba”, „Fix” vagy „Bug” szavú sor. */
    static String[] split(String notes) {
        StringBuilder news = new StringBuilder(), fixes = new StringBuilder();
        for (String l : notes.split("\n")) {
            if (l.trim().isEmpty()) continue;
            if (l.matches("(?i)^\\s*(•\\s*)?(hibajavítás|javítás|hiba|fix|bug)\\b.*")) fixes.append(l).append("\n");
            else news.append(l).append("\n");
        }
        return new String[]{news.toString().trim(), fixes.toString().trim()};
    }

    /** A kiadás APK-jának címe, de csak a mi tárolónkból, és csak SiliCool-<verzió>.apk néven; egyébként üres. */
    static String apkUrl(JSONArray assets, String v) throws JSONException {
        if (assets == null) return "";
        String want = "SiliCool-" + v + ".apk";
        for (int i = 0; i < assets.length(); i++) {
            JSONObject a = assets.getJSONObject(i);
            String u = a.optString("browser_download_url", "");
            if (want.equals(a.optString("name", "")) && u.matches("https://github\\.com/andriszsigri5187/SiliCool-releases/releases/download/[^/\\s]+/" + java.util.regex.Pattern.quote(want))) return u;
        }
        return "";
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

    /** Régi, kétnyelvű hívás: true = angol, false = magyar. */
    static String notes(String body, boolean en) { return notes(body, en ? "en" : "hu"); }

    /**
     * A „## Magyar” / „## English” / „## Español” részből a választott nyelv; ha nincs ilyen, az egész szöveg.
     * Minden címsor lezárja az előzőt, így más nyelv szövege nem kerül a választottba.
     */
    static String notes(String body, String code) {
        String want = "es".equals(code) ? "español" : "en".equals(code) ? "english" : "magyar", all = "", mine = "";
        boolean in = false;
        for (String l : body.replace("\r", "").split("\n")) {
            if (l.startsWith("#")) {
                String h = l.replaceFirst("^#+\\s*", "").trim().toLowerCase(java.util.Locale.ROOT);
                if (h.equals("magyar") || h.equals("english") || h.equals("español")) { in = h.equals(want); continue; }
            }
            String t = l.replaceFirst("^#+\\s*", "").replaceFirst("^\\s*[-*]\\s+", "•  ").replace("**", "").replace("`", "");
            all += t + "\n";
            if (in) mine += t + "\n";
        }
        String r = (mine.trim().isEmpty() ? all : mine).trim();
        return r.length() > 1500 ? r.substring(0, 1500) + "…" : r;
    }
}
