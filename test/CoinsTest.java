package hu.andris.silicool;

import java.util.HashMap;
import java.util.Map;

/** A coinok szabályai: napi, használat, visszajelzés, csatlakozás, vásárlás és a meglévő téma megtartása. Telefon nélkül fut. */
public final class CoinsTest {
    static int n;

    static void check(boolean ok, String what) {
        n++;
        if (!ok) throw new AssertionError("hiba: " + what);
        System.out.println("ok " + what);
    }

    /** Sima térkép, a valódi SharedPreferences helyett. */
    static final class Map2 implements Coins.Store {
        final Map<String, Object> m = new HashMap<String, Object>();
        public int getInt(String k, int d) { Object v = m.get(k); return v instanceof Integer ? (Integer) v : d; }
        public void putInt(String k, int v) { m.put(k, v); }
        public boolean getBool(String k, boolean d) { Object v = m.get(k); return v instanceof Boolean ? (Boolean) v : d; }
        public void putBool(String k, boolean v) { m.put(k, v); }
    }

    public static void main(String[] args) throws Exception {
        Map2 st = new Map2();
        Coins c = new Coins(st);

        check(c.daily(1), "napi jóváírás az első napon");
        check(!c.daily(1), "napi jóváírás másodszor ugyanazon a napon nincs");
        check(c.daily(2), "napi jóváírás a következő napon újra jár");
        check(c.balance() == Coins.DAILY * 2, "két napi jóváírás összege");

        Map2 u = new Map2();
        Coins cu = new Coins(u);
        check(cu.use(5) && cu.use(5) && cu.use(5), "használat napi " + Coins.USE_MAX + " alkalommal jár");
        check(!cu.use(5), "a negyedik használat ugyanazon a napon nem ad coint");
        check(cu.balance() == Coins.USE * Coins.USE_MAX, "a használat összege a napi limitig");
        check(cu.use(6) && cu.balance() == Coins.USE * (Coins.USE_MAX + 1), "a használati limit másnap újra indul");

        Map2 f = new Map2();
        Coins cf = new Coins(f);
        check(cf.feedback(3) && !cf.feedback(3), "visszajelzés-jóváírás naponta egyszer");
        check(cf.feedback(4), "visszajelzés-jóváírás másnap újra jár");
        check(cf.balance() == Coins.FEEDBACK * 2, "két visszajelzés összege");

        Map2 j = new Map2();
        Coins cj = new Coins(j);
        check(cj.join(), "csatlakozás jóváírás első alkalommal jár");
        check(!cj.join(), "csatlakozás jóváírás csak egyszer jár");
        check(cj.balance() == Coins.JOIN, "a csatlakozás összege egyszer");

        // Vásárlás
        Map2 b = new Map2();
        Coins cb = new Coins(b);
        check(!cb.buy(1), "vásárlás coin nélkül nem sikerül");
        b.putInt(Coins.BAL, Coins.PRICE);
        check(cb.buy(1), "vásárlás pontosan elég coinnal sikerül");
        check(cb.balance() == 0, "a vásárlás levonja az árat");
        check(cb.colorOwned(1), "a megvásárolt szín a tiéd");
        check(cb.buy(1) && cb.balance() == 0, "már meglévő tételt nem vonunk le újra");
        check(!cb.buy(3), "másik tétel nem vásárolható, ha nincs rá coin");

        // Ingyen és zárt témák
        Map2 t = new Map2();
        Coins ct = new Coins(t);
        check(ct.lookOwned(0, false) && ct.lookOwned(2, false), "piros és kék fekete háttérrel ingyen");
        check(ct.lookOwned(0, false) && !ct.lookOwned(0, true), "a szürke háttér zárt, még piros színnel is");
        check(!ct.lookOwned(1, false) && !ct.lookOwned(4, false), "lila és rózsaszín alapból zárt");
        check(ct.lookOwned(4, false) == false && ct.owned(0), "a piros mindig megvan");

        // Szürke háttér vásárlása
        t.putInt(Coins.BAL, Coins.PRICE);
        check(ct.buy(Coins.GRAY_BIT) && ct.grayOwned(), "szürke háttér megvásárolható");
        check(ct.lookOwned(0, true), "a megvett szürke háttér piros színnel is látszik");

        // A már kiválasztott téma megtartása
        Map2 a = new Map2();
        Coins ca = new Coins(a);
        ca.adopt(4, true);
        check(ca.colorOwned(4) && ca.grayOwned(), "a jelenlegi rózsaszín és szürke téma megmarad");
        check(ca.balance() == 0, "az örökölt téma nem von le coint");
        ca.adopt(4, true);
        check(ca.colorOwned(4), "az örökölés többször is ugyanazt adja");

        System.out.println("CoinsTest: " + n + " ellenőrzés");
    }
}
