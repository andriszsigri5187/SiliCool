package hu.andris.silicool;

import java.security.GeneralSecurityException;
import java.util.Locale;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

/** A készítő szerkesztő kulcsa. Az appban csak a lenyomat van; a kulcs maga nincs sehol a kódban. */
final class Owner {
    /** A szerkesztés csak ezzel a Firebase-fiókkal írhat (lásd firestore.rules). */
    static final String UID = "xtR32i8pJxTsiCHXizQsYke3yAp1";
    static final String HASH = "b59507990747d97c8d00c53d42dfb82f";

    private Owner() {}

    static boolean ok(String key) {
        try { return hash(key.trim().toUpperCase(Locale.ROOT)).equals(HASH); }
        catch (GeneralSecurityException e) { return false; }
    }

    static String hash(String key) throws GeneralSecurityException {
        byte[] b = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(new PBEKeySpec(key.toCharArray(), "SiliCool owner v1".getBytes(java.nio.charset.StandardCharsets.UTF_8), 30000, 128)).getEncoded();
        StringBuilder s = new StringBuilder();
        for (byte x : b) s.append(String.format(Locale.ROOT, "%02x", x & 255));
        return s.toString();
    }
}
