package hu.andris.silicool;

import java.io.*;
import java.net.*;
import org.json.*;

/**
 * Fejlesztői fiók és mentés a Firebase nyilvános REST-felületén, Google-csomag nélkül. A jelszót csak a belépéskor
 * küldi el a Google-nek, sehol nem tárolja. A KEY csak a projektet azonosítja, az adatokat a Firestore szabályai védik.
 */
final class Cloud {
    static final String KEY = "AIzaSyCcwnYaC5VEQUvjDnA-GQDXygIa2FFxL7w", PROJECT = "silicool-cd2e9";
    static String AUTH = "https://identitytoolkit.googleapis.com/v1/", TOKEN = "https://securetoken.googleapis.com/v1/", STORE = "https://firestore.googleapis.com/v1/";
    static final int LIMIT = 45000;

    /** code: a szerver hibakódja, pl. EMAIL_EXISTS vagy HTTP 503. */
    static final class CloudException extends IOException {
        final String code;
        CloudException(String c) { super(c); code = c; }
        /** A tárolt belépés végleg érvénytelen, nem csak a net akadozik. */
        boolean signedOut() { return code.matches("TOKEN_EXPIRED|USER_DISABLED|USER_NOT_FOUND|INVALID_REFRESH_TOKEN|MISSING_REFRESH_TOKEN|INVALID_ID_TOKEN"); }
    }

    String uid = "", email = "", refresh = "";
    private String id = "";
    private long until;

    boolean signedIn() { return !refresh.isEmpty() && uid.matches("[A-Za-z0-9]{1,128}"); }

    private static String http(String url, String type, String body, String bearer) throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        try {
            c.setConnectTimeout(12000);
            c.setReadTimeout(15000);
            if (!bearer.isEmpty()) c.setRequestProperty("Authorization", "Bearer " + bearer);
            c.setRequestProperty("X-Firebase-Locale", L.code());
            if (body != null) {
                c.setDoOutput(true);
                c.setRequestProperty("Content-Type", type);
                OutputStream o = c.getOutputStream();
                o.write(body.getBytes("UTF-8"));
                o.close();
            }
            int code = c.getResponseCode();
            InputStream in = code < 400 ? c.getInputStream() : c.getErrorStream();
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            if (in != null) for (int n; (n = in.read(buf)) > 0 && b.size() < 1000000; ) b.write(buf, 0, n);
            String s = b.toString("UTF-8");
            if (code < 400) return s;
            String m = "HTTP " + code;
            try {
                JSONObject e = new JSONObject(s).getJSONObject("error");
                String t = e.optString("message", "").split("[ :]", 2)[0];
                if (t.matches("[A-Z_]{4,60}")) m = t;
                else if (s.contains("API_KEY_INVALID")) m = "API_KEY_INVALID";
            } catch (JSONException ignored) { /* nem JSON válasz */ }
            throw new CloudException(m);
        } finally { c.disconnect(); }
    }
    /** Átmeneti hálózati hibánál egyszer újrapróbálja. Csak olyan hívásnál, amit biztonságos megismételni. */
    private static String twice(String url, String type, String body, String bearer) throws IOException {
        try { return http(url, type, body, bearer); }
        catch (CloudException e) { throw e; } // a szerver válaszolt, ezt nem ismételjük
        catch (IOException e) {
            try { Thread.sleep(1500); } catch (InterruptedException x) { Thread.currentThread().interrupt(); throw e; }
            return http(url, type, body, bearer);
        }
    }
    private static JSONObject auth(String what, JSONObject body) throws IOException, JSONException { return auth(what, body, false); }
    /** again: a belépés megismételhető; a regisztráció, a jelszó-visszaállítás és a törlés nem. */
    private static JSONObject auth(String what, JSONObject body, boolean again) throws IOException, JSONException {
        String u = AUTH + "accounts:" + what + "?key=" + KEY;
        return new JSONObject(again ? twice(u, "application/json", body.toString(), "") : http(u, "application/json", body.toString(), ""));
    }

    /** Belépés, vagy create esetén új fiók. */
    void sign(String mail, String password, boolean create) throws IOException, JSONException {
        JSONObject r = auth(create ? "signUp" : "signInWithPassword", new JSONObject().put("email", mail).put("password", password).put("returnSecureToken", true), !create);
        email = r.optString("email", mail);
        take(r.getString("localId"), r.getString("idToken"), r.getString("refreshToken"), r.optString("expiresIn", "3600"));
    }
    private void take(String u, String i, String r, String sec) {
        uid = u; id = i; refresh = r;
        until = System.nanoTime() + (Math.max(60, Engine.num(sec)) - 60) * 1000000000L;
    }
    private String token() throws IOException, JSONException {
        if (id.isEmpty() || System.nanoTime() - until > 0) {
            JSONObject r = new JSONObject(twice(TOKEN + "token?key=" + KEY, "application/x-www-form-urlencoded", "grant_type=refresh_token&refresh_token=" + URLEncoder.encode(refresh, "UTF-8"), ""));
            take(r.getString("user_id"), r.getString("id_token"), r.getString("refresh_token"), r.optString("expires_in", "3600"));
        }
        return id;
    }
    static void reset(String mail) throws IOException, JSONException { auth("sendOobCode", new JSONObject().put("requestType", "PASSWORD_RESET").put("email", mail)); }

    private String name() { return "projects/" + PROJECT + "/databases/(default)/documents/users/" + uid; }
    private static String trackerName() { return "projects/" + PROJECT + "/databases/(default)/documents/tracker/updates"; }
    /** A frissítés-követő szövege a Firestore-ból; null, ha még nincs mentés. Csak a készítő fiókjával olvasható (most nem nyilvános). */
    String readTracker() throws IOException, JSONException {
        if (!signedIn()) throw new CloudException("SIGNED_OUT");
        try { return new JSONObject(twice(STORE + trackerName(), null, null, token())).getJSONObject("fields").getJSONObject("json").getString("stringValue"); }
        catch (CloudException e) { if (e.code.equals("HTTP 404")) return null; throw e; }
    }
    /** Csak a készítő fiókjával sikerül; a Firestore-szabály a többit visszautasítja. */
    void writeTracker(String json) throws IOException, JSONException {
        if (json.length() > LIMIT) throw new CloudException("TOO_BIG");
        commit(new JSONObject().put("update", new JSONObject().put("name", trackerName()).put("fields", new JSONObject().put("json", new JSONObject().put("stringValue", json)))));
    }
    /** A mentett szöveg, vagy null, ha még nincs mentés. */
    String load() throws IOException, JSONException {
        try { return new JSONObject(twice(STORE + name(), null, null, token())).getJSONObject("fields").getJSONObject("data").getString("stringValue"); }
        catch (CloudException e) { if (e.code.equals("HTTP 404")) return null; throw e; }
    }
    void save(String data) throws IOException, JSONException {
        if (data.length() > LIMIT) throw new CloudException("TOO_BIG");
        JSONObject f = new JSONObject().put("data", new JSONObject().put("stringValue", data)).put("updated", new JSONObject().put("integerValue", String.valueOf(System.currentTimeMillis())));
        commit(new JSONObject().put("update", new JSONObject().put("name", name()).put("fields", f)));
    }
    private void commit(JSONObject write) throws IOException, JSONException {
        twice(STORE + "projects/" + PROJECT + "/databases/(default)/documents:commit", "application/json", new JSONObject().put("writes", new JSONArray().put(write)).toString(), token());
    }
    /** Előbb a mentés, aztán a fiók; a törléshez friss belépés (jelszó) kell. */
    void delete(String password) throws IOException, JSONException {
        sign(email, password, false);
        commit(new JSONObject().put("delete", name()));
        auth("delete", new JSONObject().put("idToken", token()));
        uid = email = refresh = id = "";
    }
}
