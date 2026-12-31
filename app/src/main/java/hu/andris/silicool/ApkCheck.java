package hu.andris.silicool;

import java.io.*;
import java.security.MessageDigest;
import org.json.*;

/** A telepített APK lenyomata és a GitHub-kiadásnál közzétett lenyomat. Nincs Android-függősége. */
final class ApkCheck {
    static String sha256(File f) throws Exception {
        MessageDigest d = MessageDigest.getInstance("SHA-256");
        try (InputStream in = new FileInputStream(f)) {
            byte[] buf = new byte[65536];
            for (int n; (n = in.read(buf)) > 0; ) d.update(buf, 0, n);
        }
        StringBuilder s = new StringBuilder();
        for (byte b : d.digest()) s.append(String.format(java.util.Locale.ROOT, "%02x", b));
        return s.toString();
    }

    /** A kiadás asset-listájából a SiliCool-<verzió>.apk SHA-256 „digest” mezője (64 hex), vagy üres szöveg. */
    static String digest(JSONArray assets, String version) {
        for (int k = 0; assets != null && k < assets.length(); k++) {
            JSONObject x = assets.optJSONObject(k);
            if (x == null || !x.optString("name").equals("SiliCool-" + version + ".apk")) continue;
            String d = x.optString("digest", "");
            if (d.matches("sha256:[0-9a-f]{64}")) return d.substring(7);
        }
        return "";
    }

    /** A releases API válaszából a SiliCool-<verzió>.apk „digest” mezője, vagy null. */
    static String published(String json, String version) throws JSONException {
        JSONArray a = new JSONArray(json);
        for (int i = 0; i < a.length(); i++) {
            JSONArray assets = a.getJSONObject(i).optJSONArray("assets");
            for (int k = 0; assets != null && k < assets.length(); k++) {
                JSONObject x = assets.getJSONObject(k);
                String d = x.optString("digest", "");
                if (x.optString("name").equals("SiliCool-" + version + ".apk") && d.matches("sha256:[0-9a-f]{64}")) return d.substring(7);
            }
        }
        return null;
    }
}
