package hu.andris.silicool;

import org.json.*;

/** A frissítés tiszta része: az APK-cím kiválasztása és a telepítés előtti döntés. */
public final class UpdateTest {
    private static int ok, bad;

    private static void check(String name, boolean cond) {
        if (cond) ok++;
        else { bad++; System.out.println("FAIL: " + name); }
    }

    private static final String GOOD = "https://github.com/andriszsigri5187/SiliCool-releases/releases/download/v2.0.2.8/SiliCool-2.0.2.8.apk";

    public static void main(String[] a) throws Exception {
        JSONArray assets = new JSONArray("[{\"name\":\"notes.md\",\"browser_download_url\":\"https://github.com/andriszsigri5187/SiliCool-releases/releases/download/v2.0.2.8/notes.md\"},"
            + "{\"name\":\"SiliCool-2.0.2.8.apk\",\"browser_download_url\":\"" + GOOD + "\"}]");
        check("a megfelelő APK-cím kiválasztódik", GOOD.equals(Updater.apkUrl(assets, "2.0.2.8")));
        check("más verziójú APK nem kell", Updater.apkUrl(assets, "2.0.2.9").isEmpty());
        check("csak a saját tárolóból", Updater.apkUrl(new JSONArray("[{\"name\":\"SiliCool-2.0.2.8.apk\",\"browser_download_url\":\"https://github.com/evil/SiliCool-releases/releases/download/v2.0.2.8/SiliCool-2.0.2.8.apk\"}]"), "2.0.2.8").isEmpty());
        check("http nem elég", Updater.apkUrl(new JSONArray("[{\"name\":\"SiliCool-2.0.2.8.apk\",\"browser_download_url\":\"http://github.com/andriszsigri5187/SiliCool-releases/releases/download/v2.0.2.8/SiliCool-2.0.2.8.apk\"}]"), "2.0.2.8").isEmpty());
        check("hiányzó assets: üres", Updater.apkUrl(null, "2.0.2.8").isEmpty());

        String rel = "[{\"tag_name\":\"v2.0.2.8\",\"html_url\":\"https://github.com/andriszsigri5187/SiliCool-releases/releases/tag/v2.0.2.8\",\"prerelease\":false,\"draft\":false,\"body\":\"\",\"assets\":"
            + assets.toString() + "}]";
        Updater.Release r = Updater.newest(rel, "2.0.2.7", Pass.STABLE);
        check("newest() a kiadást adja", r != null && "2.0.2.8".equals(r.version));
        check("newest() az APK-címet is adja", r != null && GOOD.equals(r.apk));

        String beta = "{\"tag_name\":\"v2.0.3.1.BETA\",\"html_url\":\"https://github.com/andriszsigri5187/SiliCool-releases/releases/tag/v2.0.3.1.BETA\",\"prerelease\":true,\"draft\":false,\"body\":\"\",\"assets\":[]}";
        String stable = "{\"tag_name\":\"v2.0.3.0\",\"html_url\":\"https://github.com/andriszsigri5187/SiliCool-releases/releases/tag/v2.0.3.0\",\"prerelease\":false,\"draft\":false,\"body\":\"\",\"assets\":[]}";
        check("béta verziószám elfogadott", Updater.latest("2.0.3.1.BETA\n").equals("2.0.3.1.BETA"));
        check("béta kiadás béta-tagnak látszik", "2.0.3.1.BETA".equals(Updater.newest("[" + beta + "]", "2.0.3.0", Pass.BETA).version));
        check("stabil van: a béta nem jön", "2.0.3.0".equals(Updater.newest("[" + stable + "," + beta + "]", "2.0.2.9", Pass.STABLE).version));
        check("béta után nincs visszalépés", Updater.newest("[" + beta + "]", "2.0.3.1.BETA", Pass.BETA) == null);
        check("béta és kiadás azonos számsor: nem frissítés", Updater.compare("2.0.3.1", "2.0.3.1.BETA") == 0);
        String alpha = "{\"tag_name\":\"v5.0.0.1.ALPHA\",\"html_url\":\"https://github.com/andriszsigri5187/SiliCool-releases/releases/tag/v5.0.0.1.ALPHA\",\"prerelease\":true,\"draft\":false,\"body\":\"\",\"assets\":[]}";
        check("alfa verziószám elfogadott", Updater.latest("5.0.0.1.ALPHA\n").equals("5.0.0.1.ALPHA"));
        check("alfa kiadás a fejlesztői csatornán", "5.0.0.1.ALPHA".equals(Updater.newest("[" + alpha + "]", "5.0.0.0.BETA", Pass.DEV).version));
        check("alfa nem látszik a béta csatornán", Updater.newest("[" + alpha + "]", "5.0.0.0.BETA", Pass.BETA) == null);
        check("alfa nem látszik a stabil csatornán", Updater.newest("[" + alpha + "]", "4.200.4.2", Pass.STABLE) == null);
        check("béta > előző kiadás", Updater.compare("2.0.3.1.BETA", "2.0.3.0") > 0);
        check("azonos béta: egyenlő", Updater.compare("2.0.3.1.BETA", "2.0.3.1.BETA") == 0);

        check("jó APK: nincs hiba", UpdatePolicy.judge("hu.andris.silicool", "hu.andris.silicool", 1, Sig.TRUSTED, 53, 52) == null);
        check("más csomagnév: pkg", "pkg".equals(UpdatePolicy.judge("hu.evil", "hu.andris.silicool", 1, Sig.TRUSTED, 53, 52)));
        check("két aláírás: sig", "sig".equals(UpdatePolicy.judge("hu.andris.silicool", "hu.andris.silicool", 2, Sig.TRUSTED, 53, 52)));
        check("más kulcs: sig", "sig".equals(UpdatePolicy.judge("hu.andris.silicool", "hu.andris.silicool", 1, "00", 53, 52)));
        check("azonos verzió: old", "old".equals(UpdatePolicy.judge("hu.andris.silicool", "hu.andris.silicool", 1, Sig.TRUSTED, 52, 52)));
        check("régebbi verzió: old", "old".equals(UpdatePolicy.judge("hu.andris.silicool", "hu.andris.silicool", 1, Sig.TRUSTED, 51, 52)));

        check("haladás: 0 ismeretlen méretnél", UpdatePolicy.percent(10, 0) == 0);
        check("haladás: felezés", UpdatePolicy.percent(50, 100) == 50);
        check("haladás: 100 fölött 100", UpdatePolicy.percent(150, 100) == 100);
        check("haladás: negatív nulla", UpdatePolicy.percent(-5, 100) == 0);
        check("folytatás: nincs részlet, nincs fejléc", UpdatePolicy.rangeFor(0) == null);
        check("folytatás: a részlet után", "bytes=1024-".equals(UpdatePolicy.rangeFor(1024)));
        check("206 és van részlet: folytatható", UpdatePolicy.resumable(206, 10));
        check("200: újrakezdés", !UpdatePolicy.resumable(200, 10));
        check("206 részlet nélkül: nem folytatható", !UpdatePolicy.resumable(206, 0));
        check("méret: 1 MB", "1.0 MB".equals(UpdatePolicy.mb(1048576)));
        check("méret: 0", "0.0 MB".equals(UpdatePolicy.mb(0)));
        check("sebesség: 2 MB/s", "2.0 MB/s".equals(UpdatePolicy.speed(2 * 1048576)));

        String[] sp = Updater.split("• Új gomb\n• Javítás: összeomlás indulásnál\n• Hiba a naplóban javítva\n• Nagyobb ikon");
        check("változás: a javítás külön szakasz", sp[1].equals("• Javítás: összeomlás indulásnál\n• Hiba a naplóban javítva") && sp[0].equals("• Új gomb\n• Nagyobb ikon"));
        check("változás: fix/bug szó is javítás", Updater.split("• Fix: kamera\n• Bug: fagyás")[1].split("\n").length == 2);
        System.out.println("UpdateTest " + ok + "/" + (ok + bad) + " ok");
        if (bad > 0) System.exit(1);
    }
}
