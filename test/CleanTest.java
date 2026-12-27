package hu.andris.silicool;

import java.util.*;

/** A takarítás kihagyási szabályai: a kezdőképernyő és a rendszerappok sosem áll le. Telefon nélkül fut. */
public final class CleanTest {
    static int n;

    static void check(boolean ok, String what) {
        n++;
        if (!ok) throw new AssertionError("hiba: " + what);
        System.out.println("ok " + what);
    }

    public static void main(String[] args) {
        Set<String> games = new HashSet<String>(Arrays.asList("com.game.one"));
        Set<String> prot = new HashSet<String>(Arrays.asList("com.home.launcher", "com.android.settings"));
        check(Turbo.skipClean("com.home.launcher", "com.app.x", games, prot), "a kezdőképernyő kimarad a takarításból");
        check(Turbo.skipClean("com.android.settings", "com.app.x", games, prot), "a rendszerapp kimarad a takarításból");
        check(Turbo.skipClean("com.game.one", "com.app.x", games, prot), "a játék kimarad a takarításból");
        check(Turbo.skipClean("com.app.x", "com.app.x", games, prot), "a most nyitott app kimarad");
        check(Turbo.skipClean("bad name!", "com.app.x", games, prot), "hibás csomagnév kimarad");
        check(!Turbo.skipClean("com.user.chat", "com.app.x", games, prot), "a sima app takarítható marad");
        System.out.println("CleanTest: " + n + " ellenőrzés");
    }
}
