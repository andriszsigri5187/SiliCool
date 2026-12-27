package hu.andris.silicool;

import android.content.SharedPreferences;

/** A coinok az app beállításaiba mentődnek. A számítás a Coins osztályban van, így a teszt Android nélkül fut. */
final class CoinStore {
    static Coins of(final SharedPreferences p) {
        return new Coins(new Coins.Store() {
            @Override public int getInt(String k, int d) { return p.getInt(k, d); }
            @Override public void putInt(String k, int v) { p.edit().putInt(k, v).apply(); }
            @Override public boolean getBool(String k, boolean d) { return p.getBoolean(k, d); }
            @Override public void putBool(String k, boolean v) { p.edit().putBoolean(k, v).apply(); }
        });
    }
}
