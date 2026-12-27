package hu.andris.silicool;

import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;

/** Visszajelzés összeállítása. Semmit nem küld el magától: a felhasználó látja és maga küldi be. */
final class Feedback {
    static final String ISSUES = "https://github.com/andriszsigri5187/SiliCool-releases/issues/new";
    static final String TELEGRAM = "https://t.me/andriszsigri5187";
    static final String GROUP = "https://t.me/+5bXJJwuYVQM3YjJk";
    static final int MAX = 2000;

    static String title(boolean bug, String msg) {
        String t = msg.trim().replaceAll("\\s+", " ");
        if (t.length() > 60) t = t.substring(0, 57).trim() + "…";
        return (bug ? L.s("[Hiba] ", "[Bug] ") : L.s("[Ötlet] ", "[Idea] ")) + t;
    }
    static String body(String msg, String device) {
        String m = msg.trim();
        if (m.length() > MAX) m = m.substring(0, MAX) + "…";
        return device.isEmpty() ? m : m + "\n\n---\n" + device;
    }
    static String plain(boolean bug, String msg, String device) { return "SiliCool " + title(bug, msg) + "\n\n" + body(msg, device); }

    /** Telegram-chat megnyitása előre beírt szöveggel; elküldeni a felhasználó küldi el. */
    static String telegram(boolean bug, String msg, String device) {
        try { return TELEGRAM + "?text=" + URLEncoder.encode(plain(bug, msg, device), "UTF-8").replace("+", "%20"); }
        catch (UnsupportedEncodingException e) { return TELEGRAM; }
    }
    static String url(boolean bug, String msg, String device) {
        try { return ISSUES + "?title=" + URLEncoder.encode(title(bug, msg), "UTF-8") + "&body=" + URLEncoder.encode(body(msg, device), "UTF-8"); }
        catch (UnsupportedEncodingException e) { return ISSUES; }
    }
}
