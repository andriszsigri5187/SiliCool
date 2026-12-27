package hu.andris.silicool;

import java.util.Locale;

/**
 * Az APK telepítés előtti döntés és a letöltés tiszta részei: csomagnév, aláírás, verzió, haladás, folytatás.
 * Nincs Android-függősége, ezért a tesztek is futtatják.
 */
final class UpdatePolicy {
    private UpdatePolicy() {}

    /** null, ha az APK telepíthető; különben a hiba oka: "pkg", "sig" vagy "old". */
    static String judge(String pkg, String ourPkg, int sigCount, String sigHash, int newCode, int curCode) {
        if (ourPkg == null || !ourPkg.equals(pkg)) return "pkg";
        if (sigCount != 1 || sigHash == null || !Sig.trusted(sigHash)) return "sig";
        if (newCode <= curCode) return "old";
        return null;
    }

    /** Hány százalék kész: 0–100. Ismeretlen méretnél 0. */
    static int percent(long done, long total) {
        if (total <= 0) return 0;
        return (int) Math.max(0, Math.min(100, done * 100 / total));
    }

    /** A Range-fejléc a folytatáshoz, vagy null, ha nincs mit folytatni. */
    static String rangeFor(long have) {
        return have > 0 ? "bytes=" + have + "-" : null;
    }

    /** Folytatható-e a letöltés: csak 206-os válasznál, és ha már van részlet. */
    static boolean resumable(int code, long have) {
        return code == 206 && have > 0;
    }

    /** Sebesség kiírása, pontos tizedesponttal, hogy ne függjön a nyelvtől: "3.2 MB/s". */
    static String speed(long bytesPerSec) {
        return mb(bytesPerSec) + "/s";
    }

    /** Méret kiírása megabájtban: "12.3 MB". */
    static String mb(long bytes) {
        return String.format(Locale.ROOT, "%.1f MB", Math.max(0, bytes) / 1048576.0);
    }
}
