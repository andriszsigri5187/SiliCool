package hu.andris.silicool;

import java.util.*;

/** Appok letiltása és háttérfutásuk korlátozása: rooton és Shizukuval is megy, és visszavonható. */
final class AppTools {
    /** Ezek nélkül a telefon használhatatlan lehet, ezért soha nem nyúlunk hozzájuk. */
    private static final String CORE = "android|com\\.android\\.(systemui|settings|phone|shell|bluetooth|nfc|permissioncontroller|packageinstaller|server\\..*|providers\\..*|emergency|webview)"
        + "|com\\.google\\.android\\.(gms|gsf|permissioncontroller|packageinstaller|webview|providers\\..*|networkstack.*)"
        + "|com\\.miui\\.(home|securitycenter|securityadd|powerkeeper|packageinstaller|core.*|system.*|daemon)|com\\.lbe\\.security\\.miui|com\\.xiaomi\\.(account|finddevice|xmsf)|com\\.mi\\.android\\.globallauncher"
        + "|com\\.topjohnwu\\.magisk|me\\.weishu\\.kernelsu|me\\.bmax\\.apatch|moe\\.shizuku\\..*|hu\\.andris\\.silicool";

    /** inUse: a mostani launcher, tárcsázó, SMS-app és billentyűzetek. */
    static boolean locked(String pkg, Set<String> inUse) { return !Turbo.PKG.matcher(pkg).matches() || pkg.matches(CORE) || inUse.contains(pkg); }

    private static String ok(String pkg) { if (!Turbo.PKG.matcher(pkg).matches()) throw new IllegalArgumentException(pkg); return pkg; }
    static String disable(String pkg, boolean on) {
        return (on ? "pm disable-user --user 0 " : "pm enable --user 0 ") + ok(pkg) + " </dev/null 2>&1 | head -n 3; pm list packages -d --user 0 </dev/null | grep -qx 'package:" + pkg + "' && echo IS_OFF || echo IS_ON";
    }
    static String background(String pkg, boolean limit) {
        return "cmd appops set --user 0 " + ok(pkg) + " RUN_ANY_IN_BACKGROUND " + (limit ? "ignore" : "allow") + " </dev/null 2>&1 | head -n 3; cmd appops get --user 0 " + pkg + " RUN_ANY_IN_BACKGROUND </dev/null | grep -q ignore && echo IS_OFF || echo IS_ON";
    }
    /** Tényleg az lett-e, amit kértünk; a parancs saját üzenete önmagában nem elég. */
    static boolean done(List<String> out, boolean off) { return !out.isEmpty() && out.get(out.size() - 1).trim().equals(off ? "IS_OFF" : "IS_ON"); }
    static String reason(List<String> out) {
        for (String l : out) if (!l.startsWith("IS_") && l.trim().length() > 0) return l.trim().length() > 200 ? l.trim().substring(0, 200) : l.trim();
        return "";
    }
}
