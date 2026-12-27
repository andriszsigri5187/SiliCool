package hu.andris.silicool;

import android.content.*;

/** Bekapcsolás után újraindítja az Automatát, ha be volt kapcsolva és root módban vagyunk. */
public final class BootReceiver extends BroadcastReceiver {
    static final String TRY = "bootTry";
    @Override public void onReceive(Context c, Intent i) {
        if (i == null || !Intent.ACTION_BOOT_COMPLETED.equals(i.getAction())) return;
        SharedPreferences p = c.getSharedPreferences("cc", 0);
        if (p.getBoolean(ChargeService.PREF, false)) { // a töltés-figyelő is újraindul, ha be volt kapcsolva
            try { Context.class.getMethod("startForegroundService", Intent.class).invoke(c, new Intent(c, ChargeService.class)); }
            catch (Exception ignored) { /* a Monitor oldalon újra be lehet kapcsolni */ }
        }
        if (!p.getBoolean("auto", false) || !"root".equals(p.getString("access", ""))) return;
        // Biztonsági fék: ha a telefon kétszer is gyorsan újraindult utána, nem próbálkozunk tovább.
        int n = p.getInt(TRY, 0);
        if (n >= 2) return;
        p.edit().putInt(TRY, n + 1).commit();
        try { // API 26+ hívás reflexióval, hogy régi platform-jarral is forduljon
            Context.class.getMethod("startForegroundService", Intent.class).invoke(c, new Intent(c, GuardService.class).putExtra("boot", true));
        } catch (Exception ignored) { /* a rendszer nem engedte: az app megnyitásakor úgyis elindul */ }
    }
}
