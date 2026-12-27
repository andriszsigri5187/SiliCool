package hu.andris.silicool;

import java.nio.charset.StandardCharsets;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.Signature;
import java.security.spec.ECGenParameterSpec;
import java.util.Base64;
import java.util.Random;

/** A Pro-token ellenőrzése: érvényes, lejárt, módosított, idegen kulcs, hibás formátum. */
public final class EntitlementTest {
    private static int ok, bad;

    private static void check(String name, boolean cond) {
        if (cond) ok++;
        else { bad++; System.out.println("FAIL: " + name); }
    }

    private static String b64url(byte[] d) { return Base64.getUrlEncoder().withoutPadding().encodeToString(d); }

    private static String token(KeyPair kp, String json) throws Exception {
        Signature s = Signature.getInstance("SHA256withECDSA");
        s.initSign(kp.getPrivate());
        byte[] payload = json.getBytes(StandardCharsets.UTF_8);
        s.update(payload);
        return b64url(payload) + "." + b64url(s.sign());
    }

    public static void main(String[] a) throws Exception {
        KeyPairGenerator g = KeyPairGenerator.getInstance("EC");
        g.initialize(new ECGenParameterSpec("secp256r1"));
        KeyPair kp = g.generateKeyPair();
        KeyPair other = g.generateKeyPair();
        String pub = Base64.getEncoder().encodeToString(kp.getPublic().getEncoded());
        String otherPub = Base64.getEncoder().encodeToString(other.getPublic().getEncoded());
        long now = 1_800_000_000L;

        String monthly = token(kp, "{\"pkg\":\"monthly\",\"exp\":" + (now + 1000) + "}");
        String lifetime = token(kp, "{\"pkg\":\"lifetime\",\"exp\":" + (now + 1000) + "}");
        String expired = token(kp, "{\"pkg\":\"monthly\",\"exp\":" + (now - 1) + "}");
        String unknown = token(kp, "{\"pkg\":\"gold\",\"exp\":" + (now + 1000) + "}");

        check("havi token érvényes", "monthly".equals(Entitlement.pkg(monthly, now, pub)));
        check("egyszeri token érvényes", "lifetime".equals(Entitlement.pkg(lifetime, now, pub)));
        check("lejárt token null", Entitlement.pkg(expired, now, pub) == null);
        check("ismeretlen csomag null", Entitlement.pkg(unknown, now, pub) == null);
        check("más kulccsal aláírt null", Entitlement.pkg(monthly, now, otherPub) == null);
        check("üres publikus kulcs null", Entitlement.pkg(monthly, now, "") == null);
        check("null token null", Entitlement.pkg(null, now, pub) == null);
        check("pont nélküli null", Entitlement.pkg(monthly.replace(".", ""), now, pub) == null);
        check("üres aláírás null", Entitlement.pkg(monthly.substring(0, monthly.indexOf('.') + 1), now, pub) == null);

        // módosított payload: az eredeti aláírással, de más exp
        String forged = b64url(("{\"pkg\":\"lifetime\",\"exp\":" + (now + 999999) + "}").getBytes(StandardCharsets.UTF_8))
            + monthly.substring(monthly.indexOf('.'));
        check("módosított payload null", Entitlement.pkg(forged, now, pub) == null);

        // base64url dekódolás: egyezik a JDK kódolójával, padding nélkül is
        Random r = new Random(7);
        boolean rt = true;
        for (int i = 0; i < 50; i++) {
            byte[] d = new byte[r.nextInt(64)];
            r.nextBytes(d);
            rt &= java.util.Arrays.equals(d, Entitlement.unb64(b64url(d)));
        }
        check("base64url körbeérés", rt);
        check("hibás karakter kivétel", throwsIAE("ab$c"));

        // lejárat: érvényes tokennél az exp, minden más esetben 0
        check("érvényes token lejárata", Entitlement.expiry(monthly, now, pub) == now + 1000);
        check("egyszeri token lejárata", Entitlement.expiry(lifetime, now, pub) == now + 1000);
        check("lejárt token lejárata 0", Entitlement.expiry(expired, now, pub) == 0);
        check("idegen kulcs lejárata 0", Entitlement.expiry(monthly, now, otherPub) == 0);
        check("üres kulcs lejárata 0", Entitlement.expiry(monthly, now, "") == 0);
        check("null token lejárata 0", Entitlement.expiry(null, now, pub) == 0);
        check("módosított payload lejárata 0", Entitlement.expiry(forged, now, pub) == 0);
        check("lejárat és csomag összhangja", (Entitlement.pkg(monthly, now, pub) != null) == (Entitlement.expiry(monthly, now, pub) > now));

        System.out.println("EntitlementTest " + ok + "/" + (ok + bad) + " ok");
        if (bad > 0) System.exit(1);
    }

    private static boolean throwsIAE(String s) {
        try { Entitlement.unb64(s); return false; } catch (IllegalArgumentException e) { return true; }
    }
}
