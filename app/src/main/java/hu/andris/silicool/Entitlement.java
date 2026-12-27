package hu.andris.silicool;

import java.io.ByteArrayOutputStream;
import java.security.KeyFactory;
import java.security.PublicKey;
import java.security.Signature;
import java.security.spec.X509EncodedKeySpec;
import org.json.JSONObject;

/**
 * A Pro-licenc token ellenőrzése. Formátum: "payload.sig", a payload base64url JSON {pkg, exp},
 * a sig ECDSA P-256 (SHA256withECDSA, DER). Nincs Android-függősége, ezért a tesztek is futtatják.
 * Üres publikus kulcsnál mindig null: a Pro zárva marad, amíg a szerver nincs beállítva.
 */
final class Entitlement {
    /** A szerver publikus kulcsa (X.509, base64). Üres, amíg a szerver nincs beállítva. */
    static final String PUBLIC_KEY = "";

    private Entitlement() {}

    /** A csomag neve ("monthly" vagy "lifetime"), ha a token érvényes és nem járt le; különben null. */
    static String pkg(String token, long nowSec, String pubKeyB64) {
        JSONObject o = claims(token, nowSec, pubKeyB64);
        return o == null ? null : o.optString("pkg", null);
    }

    /** A token lejárata (Unix másodperc), ha a token érvényes és nem járt le; különben 0. */
    static long expiry(String token, long nowSec, String pubKeyB64) {
        JSONObject o = claims(token, nowSec, pubKeyB64);
        return o == null ? 0 : o.optLong("exp", 0);
    }

    /** A hitelesített payload, ha a token érvényes, nem járt le és ismert csomag; különben null. */
    private static JSONObject claims(String token, long nowSec, String pubKeyB64) {
        try {
            if (token == null || pubKeyB64 == null || pubKeyB64.isEmpty()) return null;
            int dot = token.indexOf('.');
            if (dot <= 0 || dot == token.length() - 1) return null;
            byte[] payload = unb64(token.substring(0, dot));
            byte[] sig = unb64(token.substring(dot + 1));
            PublicKey key = KeyFactory.getInstance("EC").generatePublic(new X509EncodedKeySpec(unb64(pubKeyB64)));
            Signature v = Signature.getInstance("SHA256withECDSA");
            v.initVerify(key);
            v.update(payload);
            if (!v.verify(sig)) return null;
            JSONObject o = new JSONObject(new String(payload, "UTF-8"));
            String pkg = o.getString("pkg");
            long exp = o.getLong("exp");
            if (exp <= nowSec) return null;
            if (!"monthly".equals(pkg) && !"lifetime".equals(pkg)) return null;
            return o;
        } catch (Exception e) {
            return null;
        }
    }

    /** Base64url (a padding elhagyható). Hibás karakternél IllegalArgumentException. */
    static byte[] unb64(String s) {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        int buf = 0, bits = 0;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            int v;
            if (c >= 'A' && c <= 'Z') v = c - 'A';
            else if (c >= 'a' && c <= 'z') v = c - 'a' + 26;
            else if (c >= '0' && c <= '9') v = c - '0' + 52;
            else if (c == '+' || c == '-') v = 62;
            else if (c == '/' || c == '_') v = 63;
            else if (c == '=') break;
            else throw new IllegalArgumentException("bad base64 char");
            buf = (buf << 6) | v;
            bits += 6;
            if (bits >= 8) {
                bits -= 8;
                out.write((buf >> bits) & 0xff);
            }
        }
        return out.toByteArray();
    }
}
