package hu.andris.silicool;

import android.content.*;
import android.os.*;
import java.io.*;
import java.util.Date;

/**
 * Összeomlás-napló. A hibát a crash.txt fájlba írja az app saját mappájába, az utolsó ~20 KB-ot tartja meg.
 * A főszál hibája a szokott módon leállítja az appot. Egy háttérszál hibája csak azt a szálat viszi el,
 * az app fut tovább.
 */
final class Crash {
    static final String FILE = "crash.txt";
    private static final int KEEP = 20000;
    private static boolean installed;

    /** Egyszer, az app első indulásakor. */
    static synchronized void install(Context c) {
        if (installed) return;
        installed = true;
        final Context app = c.getApplicationContext() != null ? c.getApplicationContext() : c;
        final Thread.UncaughtExceptionHandler system = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
            @Override public void uncaughtException(Thread t, Throwable e) {
                record(app, t, e);
                // a főszál hibáját a rendszer kezeli (leáll az app), a háttérszálét nem
                if (t == Looper.getMainLooper().getThread() && system != null) system.uncaughtException(t, e);
            }
        });
    }

    /** A naplófájl helye. */
    static File file(Context c) { return new File(c.getFilesDir(), FILE); }

    /** Naplózza a hibát. Nem dob kivételt, hogy a hibakezelő maga ne okozzon újabbat. */
    static synchronized void record(Context c, Thread t, Throwable e) {
        try {
            StringWriter sw = new StringWriter();
            e.printStackTrace(new PrintWriter(sw));
            String all = read(file(c)) + new Date() + " [" + t.getName() + "]\n" + sw + "\n";
            if (all.length() > KEEP) all = all.substring(all.length() - KEEP);
            FileOutputStream o = new FileOutputStream(file(c));
            try { o.write(all.getBytes("UTF-8")); } finally { o.close(); }
        } catch (Throwable ignored) { /* a napló írása nem dobhat hibát */ }
    }

    private static String read(File f) throws IOException {
        if (!f.exists()) return "";
        FileInputStream in = new FileInputStream(f);
        try {
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            for (int n; (n = in.read(buf)) > 0; ) b.write(buf, 0, n);
            return b.toString("UTF-8");
        } finally { in.close(); }
    }
}
