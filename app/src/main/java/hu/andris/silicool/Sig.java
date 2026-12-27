package hu.andris.silicool;

import java.security.MessageDigest;

/** Az aláírókulcs-ellenőrzés tiszta része: hex-kódolás és egyezés. Nincs Android-függősége, ezért a tesztek is futtatják. */
final class Sig {
    /** A kiadási kulcs tanúsítványának SHA-256-ja (apksigner verify --print-certs). Kulcscserénél ezt is cserélni kell. */
    static final String TRUSTED = "7b83a3db6a824fe4528d61cf35f4c418d941bfd143701b5d5a1d2e770b46111c";

    private Sig() {}

    static String hex(byte[] d) {
        StringBuilder b = new StringBuilder(d.length * 2);
        for (byte x : d) b.append(String.format("%02x", x & 0xff));
        return b.toString();
    }

    static String sha256Hex(byte[] d) throws java.security.NoSuchAlgorithmException {
        return hex(MessageDigest.getInstance("SHA-256").digest(d));
    }

    static boolean trusted(String h) { return TRUSTED.equals(h); }
}
