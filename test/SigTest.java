package hu.andris.silicool;

import java.util.Locale;

/** Az aláírás-ellenőrzés tiszta része: hex-kódolás, egyezés, SHA-256. */
public final class SigTest {
    private static int ok, bad;

    private static void check(String name, boolean cond) {
        if (cond) ok++;
        else { bad++; System.out.println("FAIL: " + name); }
    }

    public static void main(String[] a) throws Exception {
        check("hex nulla, 255, 10", Sig.hex(new byte[]{0, (byte) 0xff, 0x0a}).equals("00ff0a"));
        check("kiadási kulcs 64 karakter", Sig.TRUSTED.length() == 64);
        check("kiadási kulcs egyezik", Sig.trusted(Sig.TRUSTED));
        check("más kulcs nem egyezik", !Sig.trusted("00"));
        check("üres nem egyezik", !Sig.trusted(""));
        check("nagybetűs nem egyezik", !Sig.trusted(Sig.TRUSTED.toUpperCase(Locale.ROOT)));
        check("SHA-256 üres bemenetre", Sig.sha256Hex(new byte[0])
            .equals("e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"));
        System.out.println("SigTest " + ok + "/" + (ok + bad) + " ok");
        if (bad > 0) System.exit(1);
    }
}
