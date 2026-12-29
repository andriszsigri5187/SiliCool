package hu.andris.silicool;

import java.util.Calendar;

/**
 * Coinok: játékon belüli pénz, pénzes rész nincs. Témákra költhető.
 * Ingyen: piros, kék és a fekete háttér. Zárt: lila, zöld, rózsaszín, sárga és a szürke háttér.
 * Az app nem tudja ellenőrizni a visszajelzés elküldését és a Telegram-csatlakozást, a felhasználó jelzi.
 */
final class Coins {
    /** Ahol a coin tárolódik. Az app a SharedPreferences-t adja át, a teszt egy sima térképet. */
    interface Store {
        int getInt(String k, int d);
        void putInt(String k, int v);
        boolean getBool(String k, boolean d);
        void putBool(String k, boolean v);
    }

    /** Ideiglenesen minden téma ingyenes: a zárat csak a felület oldja fel, a vásárlás logikája változatlan. */
    static final boolean ALL_FREE = true;
    static final int DAILY = 2, USE = 1, USE_MAX = 3, FEEDBACK = 5, JOIN = 10, PRICE = 10;
    /** Bit a zárt tételekhez: 1..5 a színek, 6 a szürke háttér. A 0-s bit a piros, az ingyen. */
    static final int GRAY_BIT = 6;
    static final String BAL = "coins", OWN = "coinOwned", DAY = "coinDay", USE_DAY = "coinUseDay", USE_N = "coinUseN", FB_DAY = "coinFbDay", JOINED = "coinJoined";

    private final Store s;

    Coins(Store s) { this.s = s; }

    /** Helyi nap, éééémmnn formában, hogy egy napon belül egyszer jöjjön. */
    static int today() {
        Calendar c = Calendar.getInstance();
        return c.get(Calendar.YEAR) * 10000 + (c.get(Calendar.MONTH) + 1) * 100 + c.get(Calendar.DAY_OF_MONTH);
    }

    int balance() { return s.getInt(BAL, 0); }

    static boolean freeColor(int c) { return c == 0 || c == 2; }

    private boolean bit(int b) { return (s.getInt(OWN, 0) & (1 << b)) != 0; }
    private void setBit(int b) { s.putInt(OWN, s.getInt(OWN, 0) | (1 << b)); }

    boolean colorOwned(int c) { return freeColor(c) || bit(c); }
    boolean grayOwned() { return bit(GRAY_BIT); }

    /** Fekete (gray = false) mindig szabad, mert az az alapértelmezett. */
    boolean lookOwned(int color, boolean gray) { return colorOwned(color) && (!gray || grayOwned()); }

    /** Egy zárt tétel megvan-e. A GRAY_BIT a szürke háttér, a többi a színek. */
    boolean owned(int b) { return b == GRAY_BIT ? grayOwned() : colorOwned(b); }

    /** Megvásárolja a tételt. Ha már megvan, nem von le. False, ha nincs elég coin. */
    boolean buy(int b) {
        if (owned(b)) return true;
        if (balance() < PRICE) return false;
        s.putInt(BAL, balance() - PRICE);
        setBit(b);
        return true;
    }

    /** A most kiválasztott témát megtartja, ha már zárt, hogy a meglévő beállítás ne vesszen el. */
    void adopt(int color, boolean gray) {
        if (!colorOwned(color)) setBit(color);
        if (gray && !grayOwned()) setBit(GRAY_BIT);
    }

    /** Naponta egyszer. */
    boolean daily(int day) {
        if (s.getInt(DAY, -1) == day) return false;
        s.putInt(DAY, day);
        add(DAILY);
        return true;
    }

    /** Naponta legfeljebb USE_MAX alkalommal, például profilváltásnál. */
    boolean use(int day) {
        if (s.getInt(USE_DAY, -1) != day) { s.putInt(USE_DAY, day); s.putInt(USE_N, 0); }
        int n = s.getInt(USE_N, 0);
        if (n >= USE_MAX) return false;
        s.putInt(USE_N, n + 1);
        add(USE);
        return true;
    }

    /** Naponta egyszer, a "Visszajelzés elküldve" gombra. */
    boolean feedback(int day) {
        if (s.getInt(FB_DAY, -1) == day) return false;
        s.putInt(FB_DAY, day);
        add(FEEDBACK);
        return true;
    }

    /** Egyszer életben. */
    boolean join() {
        if (s.getBool(JOINED, false)) return false;
        s.putBool(JOINED, true);
        add(JOIN);
        return true;
    }

    private void add(int n) { s.putInt(BAL, balance() + n); }
}
