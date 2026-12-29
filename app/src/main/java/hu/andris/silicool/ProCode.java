package hu.andris.silicool;

import android.content.SharedPreferences;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

/**
 * Tesztelői Pro-kód a Beállítások Pro kártyáján. Ugyanaz a formátum, ugyanaz a hash és ugyanaz a kódlista,
 * mint a Pro-részben: a kódot a GitHubon lévő testers.txt-ben keresi. Csak a PRO- kódok nyitják meg a Pro-t.
 */
final class ProCode {
    static final String LIST_URL = "https://raw.githubusercontent.com/andriszsigri5187/SiliCool-releases/main/testers.txt";
    private static final String SALT = "SiliCool tester v1";
    private static final Pattern FORMAT = Pattern.compile(
        "(BETA|DEV|PRO)[\\s-]*([A-HJ-NP-Z2-9]{4})[\\s-]*([A-HJ-NP-Z2-9]{4})[\\s-]*([A-HJ-NP-Z2-9]{4})(?![A-Z0-9])");

    static final int OK = 0, NOT_PRO = 1, INVALID = 2, NO_LIST = 3;

    interface Result { void done(int status); }

    /** A beírt szövegből PRO-XXXX-XXXX-XXXX alak lesz; ha nem kód, üres. */
    static String normalize(String input) {
        Matcher m = FORMAT.matcher(input.toUpperCase(Locale.ROOT));
        if (!m.find()) return "";
        return m.group(1) + "-" + m.group(2) + "-" + m.group(3) + "-" + m.group(4);
    }

    /** PBKDF2-HMAC-SHA256, 30000 kör, 128 bit, kisbetűs hexa. */
    static String hash(String code) throws Exception {
        SecretKeyFactory f = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256");
        byte[] key = f.generateSecret(new PBEKeySpec(code.toCharArray(), SALT.getBytes(StandardCharsets.UTF_8), 30000, 128)).getEncoded();
        StringBuilder sb = new StringBuilder();
        for (byte b : key) sb.append(String.format(Locale.ROOT, "%02x", b & 0xff));
        return sb.toString();
    }

    /** Igaz, ha a kódlista tartalmazza a hash-t. */
    static boolean listed(String list, String hash) {
        if (!hash.matches("[0-9a-f]{32}")) return false;
        for (String line : list.split("\n")) if (line.trim().equals(hash)) return true;
        return false;
    }

    private static String fetchList() throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL(LIST_URL).openConnection();
        c.setConnectTimeout(10000);
        c.setReadTimeout(10000);
        try {
            InputStream in = c.getInputStream();
            ByteArrayOutputStream o = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = in.read(buf)) != -1) o.write(buf, 0, n);
            in.close();
            return o.toString("UTF-8");
        } finally {
            c.disconnect();
        }
    }

    /** Ellenőrzés: a hálózat a háttérszálon fut, az eredmény a főszálon jön. Siker esetén a Pro helyben aktiválódik. */
    static void check(final MainActivity a, String input, final Result r) {
        final String code = normalize(input);
        if (!code.startsWith("PRO-")) { r.done(NOT_PRO); return; }
        new Thread(new Runnable() { @Override public void run() {
            int status;
            String h = null;
            try {
                h = hash(code);
                status = listed(fetchList(), h) ? OK : INVALID;
            } catch (Exception e) {
                status = NO_LIST;
            }
            final int s = status;
            final String hash = h;
            a.runOnUiThread(new Runnable() { @Override public void run() {
                if (s == OK) accept(a, hash);
                r.done(s);
            } });
        } }, "pro-code").start();
    }

    /** Elfogadott kód: a hash a beállításokba kerül, a Pro-állapot ettől él. */
    static void accept(MainActivity a, String hash) {
        a.prefs().edit().putString("proCode", hash).apply();
        Theme.proOn = true;
    }

    /** Igaz, ha ezen a telefonon már el lett fogadva kód. */
    static boolean accepted(SharedPreferences p) { return p.getString("proCode", null) != null; }
}
