package hu.andris.silicool;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;

/**
 * Frissítés közben figyeli, hogy a felület él-e. Ha a fő szál 10 másodpercig nem válaszol,
 * az app újraindul, és a félbemaradt letöltést (.part fájl) folytatja.
 * Legfeljebb háromszor indítja újra egymás után, hogy ne legyen végtelen ciklus.
 */
final class UpdateWatchdog {
    private static final long LIMIT = 10000;
    private static final int MAX_RESTARTS = 3;
    private static volatile boolean running;
    private static volatile long beat;
    private static volatile String version = "";
    private static Thread thread;

    private UpdateWatchdog() {}

    static synchronized void start(Context c, String ver) {
        if (running) return;
        if (prefs(c).getInt("updRestarts", 0) >= MAX_RESTARTS) return;
        running = true;
        version = ver;
        beat = System.currentTimeMillis();
        final Context app = c.getApplicationContext();
        final Handler main = new Handler(Looper.getMainLooper());
        thread = new Thread(new Runnable() { @Override public void run() {
            while (running) {
                main.post(new Runnable() { @Override public void run() { beat = System.currentTimeMillis(); } });
                long t = System.currentTimeMillis();
                try { Thread.sleep(2000); } catch (InterruptedException e) { return; }
                if (System.currentTimeMillis() - t > 4000) { beat = System.currentTimeMillis(); continue; } // altatásból ébredt, nem fagyás
                if (running && System.currentTimeMillis() - beat > LIMIT) { restart(app); return; }
            }
        } }, "update-watchdog");
        thread.setDaemon(true);
        thread.start();
    }

    /** Leállítás. ok = true esetén a újraindítási számláló nullázódik. */
    static synchronized void stop(Context c, boolean ok) {
        running = false;
        if (thread != null) thread.interrupt();
        thread = null;
        if (ok) prefs(c).edit().putInt("updRestarts", 0).apply();
    }

    /** Újraindítás: a folytatás jelzése a beállításokban, egy riasztás 1 másodperc múlva indítja az appot, utána az app leáll. */
    private static void restart(Context c) {
        SharedPreferences p = prefs(c);
        p.edit().putInt("updRestarts", p.getInt("updRestarts", 0) + 1)
            .putString("updResume", version).putLong("updLast", 0).commit();
        try {
            Intent i = new Intent(c, MainActivity.class).putExtra("update", true).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            PendingIntent pi = PendingIntent.getActivity(c, 7, i, PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
            ((AlarmManager) c.getSystemService(Context.ALARM_SERVICE)).set(AlarmManager.RTC, System.currentTimeMillis() + 1000, pi);
        } catch (Exception e) { /* ha a riasztás sem megy, az app kézzel indul, a .part fájl megmarad */ }
        Process.killProcess(Process.myPid());
    }

    private static SharedPreferences prefs(Context c) { return c.getSharedPreferences("cc", 0); }
}
