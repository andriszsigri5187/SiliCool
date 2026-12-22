package hu.andris.silicool;

import java.util.Locale;

/** Nyelv: minden szöveg egy helyen, párban áll (magyar, angol). */
final class L {
    static volatile boolean en;
    static String s(String hu, String english) { return en ? english : hu; }
    static Locale loc() { return en ? Locale.US : new Locale("hu"); }
}
