package hu.andris.silicool;

import java.security.*;
import java.util.*;
import java.util.regex.*;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

/**
 * Belépőkódok a béta, a fejlesztői és a készítői szinthez. A kódokat a készítő hozza létre, a nyilvános testers.txt-ben
 * csak a lenyomatuk van, abból a kódot visszafejteni nem lehet. A készítői kódot (KESZ) a bot nem ajánlja fel senkinek.
 */
public final class Pass {
    public static final int STABLE = 0, BETA = 1, DEV = 2, CREATOR = 3;
    public static final String[] TAG = {"", "BETA", "DEV", "KESZ"};
    private static final String A = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"; // összetéveszthető jelek nélkül
    private static final Pattern CODE = Pattern.compile("(ALFA|BETA|DEV|KESZ)[\\s-]*([A-HJ-NP-Z2-9]{4})[\\s-]*([A-HJ-NP-Z2-9]{4})[\\s-]*([A-HJ-NP-Z2-9]{4})(?![A-Z0-9])");

    public static String create(int level) { return create(TAG[level]); }

    /** Alfa kulcs: DEV szintű, plusz az alfa-jelző. Csak a készítő adja ki. */
    public static String createAlpha() { return create("ALFA"); }

    private static String create(String tag) {
        SecureRandom r = new SecureRandom();
        StringBuilder s = new StringBuilder(tag);
        for (int i = 0; i < 12; i++) { if (i % 4 == 0) s.append('-'); s.append(A.charAt(r.nextInt(32))); }
        return s.toString();
    }
    /** Egységes alak kisbetűs, szóközös vagy üzenetbe ágyazott beírásból; üres, ha nincs benne kód. */
    public static String clean(String text) {
        Matcher m = CODE.matcher(text.toUpperCase(Locale.ROOT));
        return m.find() ? m.group(1) + "-" + m.group(2) + "-" + m.group(3) + "-" + m.group(4) : "";
    }
    public static int level(String code) {
        return code.startsWith("KESZ-") ? CREATOR : code.startsWith("DEV-") || code.startsWith("ALFA-") ? DEV : code.startsWith("BETA-") ? BETA : STABLE;
    }
    /** Az alfa-jelző: csak az ALFA- kódú, DEV szintű tesztelőnek van. */
    public static boolean isAlpha(String code) { return code.startsWith("ALFA-"); }

    /** Szándékosan lassú lenyomat, hogy próbálgatással se lehessen kitalálni a kódot. */
    public static String hash(String code) throws GeneralSecurityException {
        byte[] b = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(new PBEKeySpec(code.toCharArray(), "SiliCool tester v1".getBytes(java.nio.charset.StandardCharsets.UTF_8), 30000, 128)).getEncoded();
        StringBuilder s = new StringBuilder();
        for (byte x : b) s.append(String.format(Locale.ROOT, "%02x", x & 255));
        return s.toString();
    }
    static boolean listed(String file, String hash) {
        if (!hash.matches("[0-9a-f]{32}")) return false;
        for (String l : file.split("\n")) if (l.trim().equals(hash)) return true;
        return false;
    }
}
