package hu.andris.silicool;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import java.io.*;
import java.net.*;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Letöltés, ellenőrzés, telepítés. Kétféle telepítés van:
 * kattintásos (a rendszer megerősítő ablakával) és csendes (root, pm install).
 */
final class UpdateInstaller {
    private UpdateInstaller() {}

    /** Az APK legnagyobb elfogadott mérete. */
    static final long MAX = 80L * 1024 * 1024;
    /** PendingIntent.FLAG_MUTABLE (API 31). A fordítás jarjában nincs meg, ezért literál. */
    private static final int MUTABLE = 0x02000000;
    /** Szünet: a letöltés a következő blokk előtt megáll, és a folytatásig vár. */
    static final AtomicBoolean paused = new AtomicBoolean(false);

    /** Haladás: a kész bájtok, az összes (vagy -1), és a sebesség bájt/másodpercben. */
    interface Progress { void on(long done, long total, long bytesPerSec); }

    /** HTTP-hiba: nem próbáljuk újra. */
    static final class HttpError extends IOException {
        HttpError(int code) { super("HTTP " + code); }
    }

    private static File dir(Context c) {
        File d = new File(c.getCacheDir(), "update");
        d.mkdirs();
        return d;
    }

    /** A kész APK helye. */
    static File finalFile(Context c, String version) { return new File(dir(c), "SiliCool-" + version + ".apk"); }
    /** A félbehagyott letöltés helye: itt folytatódik az újraindítás után is. */
    static File partFile(Context c, String version) { return new File(dir(c), "SiliCool-" + version + ".apk.part"); }

    /** Letöltés folytatható módon: szakadás után újrapróbálja, és a már letöltött részt megtartja. */
    static File download(Context c, String url, String version, Progress p) throws IOException {
        if (!url.startsWith("https://")) throw new IOException("nem https");
        File fin = finalFile(c, version);
        if (fin.isFile() && fin.length() > 0) { // már kész: fagyás a telepítés előtt, nem töltjük le újra
            p.on(fin.length(), fin.length(), 0);
            return fin;
        }
        int tries = 0;
        while (true) {
            try {
                return fetch(url, partFile(c, version), finalFile(c, version), p);
            } catch (HttpError e) {
                throw e;
            } catch (IOException e) {
                if (++tries >= 5) throw e;
                try { Thread.sleep(2000); } catch (InterruptedException ie) { throw new IOException("megszakítva"); }
            }
        }
    }

    private static File fetch(String url, File part, File dest, Progress p) throws IOException {
        long have = part.length();
        HttpURLConnection con = (HttpURLConnection) new URL(url).openConnection();
        try {
            con.setConnectTimeout(15000);
            con.setReadTimeout(20000);
            con.setRequestProperty("User-Agent", "SiliCool");
            String range = UpdatePolicy.rangeFor(have);
            if (range != null) con.setRequestProperty("Range", range);
            int code = con.getResponseCode();
            if (code == 416) { part.delete(); throw new IOException("újrakezdés"); } // a helyi rész nagyobb a szervernél: elölről
            if (code != 200 && code != 206) throw new HttpError(code);
            boolean resume = UpdatePolicy.resumable(code, have);
            if (!resume) have = 0;
            int len = con.getContentLength();
            long total = len >= 0 ? have + len : -1;
            if (total > MAX) throw new IOException("túl nagy");
            long done = have, t0 = System.currentTimeMillis();
            OutputStream out = new FileOutputStream(part, resume);
            InputStream in = con.getInputStream();
            try {
                byte[] buf = new byte[65536];
                for (int n; (n = in.read(buf)) > 0; ) {
                    while (paused.get()) Thread.sleep(200);
                    out.write(buf, 0, n);
                    done += n;
                    if (done > MAX) throw new IOException("túl nagy");
                    long secs = Math.max(1, (System.currentTimeMillis() - t0) / 1000);
                    p.on(done, total, (done - have) / secs);
                }
            } catch (InterruptedException ie) {
                throw new IOException("megszakítva");
            } finally { in.close(); out.close(); }
            if (total >= 0 && done != total) throw new IOException("megszakadt");
            if (dest.exists()) dest.delete();
            if (!part.renameTo(dest)) throw new IOException("átnevezés");
            return dest;
        } finally { con.disconnect(); }
    }

    /** null, ha az APK a mi kulcsunkkal van aláírva, a mi csomagunk, és újabb. Különben a felhasználónak szóló magyarázat. */
    static String check(Context c, File apk) throws Exception {
        PackageManager pm = c.getPackageManager();
        PackageInfo a = pm.getPackageArchiveInfo(apk.getAbsolutePath(), PackageManager.GET_SIGNATURES);
        if (a == null) return L.s("A letöltött fájl nem APK.", "The downloaded file is not an APK.");
        int n = a.signatures == null ? 0 : a.signatures.length;
        String h = n == 1 ? Sig.sha256Hex(a.signatures[0].toByteArray()) : "";
        int cur = pm.getPackageInfo(c.getPackageName(), 0).versionCode;
        String why = UpdatePolicy.judge(a.packageName, c.getPackageName(), n, h, a.versionCode, cur);
        if (why == null) return null;
        if ("old".equals(why)) return L.s("Ez nem újabb a telepítettnél, ezért nem telepítem.", "This is not newer than the installed version, so I won't install it.");
        return L.s("A letöltött fájl nem a hivatalos SiliCool-kiadás (rossz aláírás), ezért nem telepítem.", "The downloaded file is not the official SiliCool release (wrong signature), so I won't install it.");
    }

    /** Kattintásos telepítés: a rendszer megerősítő ablakát a UpdateReceiver nyitja meg. */
    static void install(Context c, File apk) throws IOException {
        PackageInstaller pi = c.getPackageManager().getPackageInstaller();
        PackageInstaller.SessionParams p = new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL);
        p.setAppPackageName(c.getPackageName());
        int id = pi.createSession(p);
        PackageInstaller.Session s = pi.openSession(id);
        try {
            OutputStream out = s.openWrite("silicool", 0, apk.length());
            InputStream in = new FileInputStream(apk);
            try {
                byte[] buf = new byte[65536];
                for (int n; (n = in.read(buf)) > 0; ) out.write(buf, 0, n);
                s.fsync(out);
            } finally { in.close(); out.close(); }
            Intent i = new Intent(c, UpdateReceiver.class);
            PendingIntent pe = PendingIntent.getBroadcast(c, id, i, PendingIntent.FLAG_UPDATE_CURRENT | MUTABLE);
            s.commit(pe.getIntentSender());
        } catch (IOException e) {
            s.abandon();
            throw e;
        } finally { s.close(); }
    }

    /**
     * Csendes telepítés rootal: a pm install egy háttérfolyamatban fut, mert az app a csere közben leáll.
     * Igaz, ha a parancs elindult. A végeredményt az app újraindulása mutatja, nem ez a visszatérési érték.
     */
    static boolean silent(Context c, File apk) {
        RootShell rs = new RootShell("su", true);
        try {
            String path = apk.getAbsolutePath();
            rs.run("nohup sh -c 'pm install -r \"" + path + "\" >/dev/null 2>&1; rm -f \"" + path + "\"' >/dev/null 2>&1 &", 8000);
            return true;
        } catch (RootShell.ShellException e) {
            return false;
        } finally { rs.close(); }
    }
}
