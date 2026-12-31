package hu.andris.silicool;

import java.io.File;
import java.nio.file.Files;
import org.json.JSONArray;
import org.json.JSONObject;

/** A közzétett SHA-256 kiolvasása és a fájl lenyomata. */
public final class ApkCheckTest {
    private static int ok, bad;

    private static void check(String name, boolean cond) {
        if (cond) ok++;
        else { bad++; System.out.println("FAIL: " + name); }
    }

    private static final String H = "a".repeat(64);

    public static void main(String[] a) throws Exception {
        JSONArray assets = new JSONArray()
            .put(new JSONObject().put("name", "SiliCool-4.200.2.13.PRE.apk").put("digest", "sha256:" + H))
            .put(new JSONObject().put("name", "SiliCool-4.200.2.14.BETA.apk").put("digest", "md5:xyz"))
            .put(new JSONObject().put("name", "SiliCool-4.200.2.15.BETA.apk"));
        check("közzétett lenyomat kiolvasása", ApkCheck.digest(assets, "4.200.2.13.PRE").equals(H));
        check("rossz formátumú digest elutasítva", ApkCheck.digest(assets, "4.200.2.14.BETA").isEmpty());
        check("digest nélküli asset üres", ApkCheck.digest(assets, "4.200.2.15.BETA").isEmpty());
        check("ismeretlen verzió üres", ApkCheck.digest(assets, "9.9.9.9").isEmpty());
        check("null lista üres", ApkCheck.digest(null, "4.200.2.13.PRE").isEmpty());

        File f = File.createTempFile("apk", ".bin");
        Files.write(f.toPath(), new byte[0]);
        check("üres fájl lenyomata", ApkCheck.sha256(f).equals("e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"));
        Files.write(f.toPath(), "abc".getBytes("UTF-8"));
        check("abc lenyomata", ApkCheck.sha256(f).equals("ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"));
        f.delete();

        System.out.println("ApkCheckTest " + ok + "/" + (ok + bad) + " ok");
        if (bad > 0) System.exit(1);
    }
}
