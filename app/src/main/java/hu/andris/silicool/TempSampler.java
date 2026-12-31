package hu.andris.silicool;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.SystemClock;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;

/** Óránként megméri az akkumulátor hőmérsékletét és a telefonon tárolja. Root nem kell hozzá. */
final class TempSampler {
    static final String ACTION_SAMPLE = "hu.andris.silicool.TEMP_SAMPLE";
    private static final String FILE = "templog.csv";
    private static final int REQ = 77;

    private TempSampler() {}

    /** Egyszer ütemezi az órás mérést; ha már fut, nem indítja újra. */
    static void schedule(Context c) {
        Intent i = new Intent(c, Receiver.class).setAction(ACTION_SAMPLE);
        if (PendingIntent.getBroadcast(c, REQ, i, PendingIntent.FLAG_NO_CREATE | PendingIntent.FLAG_IMMUTABLE) != null) return;
        PendingIntent pi = PendingIntent.getBroadcast(c, REQ, i, PendingIntent.FLAG_IMMUTABLE);
        AlarmManager am = (AlarmManager) c.getSystemService(Context.ALARM_SERVICE);
        // Inexact: a rendszer összevonhatja, így az idő kicsit eltérhet az egész órától, de nem kell hozzá külön engedély.
        am.setInexactRepeating(AlarmManager.ELAPSED_REALTIME, SystemClock.elapsedRealtime() + TempLog.HOUR, TempLog.HOUR, pi);
    }

    /** Egy mérés: az akkumulátor hőmérséklete tizedfokban. Ha nincs adat, nem ír semmit. */
    static void sample(Context c) {
        Intent bat = c.registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        if (bat == null) return;
        int t = bat.getIntExtra("temperature", Integer.MIN_VALUE);
        if (t == Integer.MIN_VALUE) return;
        try {
            String old = read(c);
            write(c, TempLog.add(old, System.currentTimeMillis(), t));
        } catch (Exception e) {
            // a mérés nem kritikus, a következő órában újra próbáljuk
        }
    }

    static String read(Context c) throws Exception {
        File f = new File(c.getFilesDir(), FILE);
        if (!f.exists()) return "";
        try (InputStream in = new java.io.FileInputStream(f)) {
            java.io.ByteArrayOutputStream b = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            for (int n; (n = in.read(buf)) > 0; ) b.write(buf, 0, n);
            return b.toString("UTF-8");
        }
    }

    private static void write(Context c, String s) throws Exception {
        try (OutputStream o = new FileOutputStream(new File(c.getFilesDir(), FILE))) { o.write(s.getBytes("UTF-8")); }
    }

    /** Újraindulás után és az órás riasztáshoz. */
    static final class Receiver extends BroadcastReceiver {
        @Override public void onReceive(Context c, Intent i) {
            if (ACTION_SAMPLE.equals(i.getAction())) sample(c);
            else schedule(c);
        }
    }
}
