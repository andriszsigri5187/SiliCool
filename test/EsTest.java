package hu.andris.silicool;

import java.util.HashSet;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** A spanyol szótár és a nyelvkapcsoló: páros tömbök, nincs üres vagy duplikált kulcs, a formázási jelek megmaradnak, a hiányzó szöveg angolra esik. Telefon nélkül fut. */
public final class EsTest {
    static int n;

    static void check(boolean ok, String what) {
        n++;
        if (!ok) throw new AssertionError("hiba: " + what);
        System.out.println("ok " + what);
    }

    static String fmt(String s) {
        Matcher m = Pattern.compile("%[0-9]*[dsf]").matcher(s);
        StringBuilder b = new StringBuilder();
        while (m.find()) b.append(m.group()).append(' ');
        return b.toString();
    }

    public static void main(String[] args) {
        String[][] all = {EsA.P, EsB.P, EsC.P};
        Set<String> keys = new HashSet<String>();
        int pairs = 0;
        boolean even = true, unique = true, filled = true, fmtOk = true;
        for (String[] p : all) {
            even &= p.length % 2 == 0;
            for (int i = 0; i + 1 < p.length; i += 2) {
                pairs++;
                unique &= keys.add(p[i]);
                filled &= p[i + 1] != null && !p[i + 1].trim().isEmpty();
                fmtOk &= fmt(p[i]).equals(fmt(p[i + 1]));
            }
        }
        check(even, "minden tömb páros hosszú");
        check(unique, "nincs duplikált magyar kulcs");
        check(filled, "minden spanyol érték ki van töltve");
        check(fmtOk, "a formázási jelek (%d, %02d) megmaradtak a fordításban");
        check(pairs == 751, "751 pár van (" + pairs + ")");

        check("Iniciar sesión".equals(Es.get("Belépés")), "a szótár visszaadja a Belépés fordítását");
        check(Es.get("ilyen kulcs nincs") == null, "ismeretlen kulcsra null a válasz");

        L.set("hu");
        check("hu".equals(L.code()) && "Mentés".equals(L.s("Mentés", "Save")), "magyar módban a magyar szöveg jön");
        L.set("en");
        check("en".equals(L.code()) && "Save".equals(L.s("Mentés", "Save")), "angol módban az angol szöveg jön");
        L.set("es");
        check("es".equals(L.code()) && "Guardar".equals(L.s("Mentés", "Save")), "spanyol módban a spanyol szöveg jön");
        check("English fallback".equals(L.s("nincs ilyen szöveg a szótárban", "English fallback")), "hiányzó szöveg spanyolban angolra esik vissza");
        check("es".equals(L.loc().getLanguage()), "spanyol módban a spanyol locale");
        check("otro".equals(L.s3("más", "other", "otro")), "s3 spanyol módban a harmadik szöveget adja");
        L.set("en");
        check("other".equals(L.s3("más", "other", "otro")), "s3 angol módban a másodikat adja");
        L.set("hu");
        check("más".equals(L.s3("más", "other", "otro")), "s3 magyar módban az elsőt adja");
        L.set("zz");
        check("hu".equals(L.code()), "ismeretlen nyelvkód magyarra esik");
        L.set("hu");

        System.out.println("EsTest: " + n + " ok");
    }
}
