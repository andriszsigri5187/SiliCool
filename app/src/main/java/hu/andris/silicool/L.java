package hu.andris.silicool;

import java.util.Locale;

/** Nyelv: magyar, angol vagy spanyol. A magyar és az angol szöveg a hívás helyén áll, a spanyol az Es szótárból jön. */
final class L {
    static volatile boolean en, es;
    /** A mentett nyelvkód: hu, en vagy es. */
    static void set(String code) { es = "es".equals(code); en = "en".equals(code); }
    static String code() { return es ? "es" : en ? "en" : "hu"; }
    /** A telefon nyelve alapján, ha még nincs mentett választás. */
    static String defaultCode() { String g = java.util.Locale.getDefault().getLanguage(); return g.equals("hu") ? "hu" : g.equals("es") ? "es" : "en"; }
    /** Ha a spanyol szótárban nincs meg a szöveg, angolul marad. */
    static String s(String hu, String english) {
        if (es) { String t = Es.get(hu); return t != null ? t : english; }
        return en ? english : hu;
    }
    /** Összerakott szöveg három nyelven, mert a szótárba nem fér. */
    static String s3(String hu, String english, String spanish) { return es ? spanish : en ? english : hu; }
    static Locale loc() { return es ? new Locale("es") : en ? Locale.US : new Locale("hu"); }
}
