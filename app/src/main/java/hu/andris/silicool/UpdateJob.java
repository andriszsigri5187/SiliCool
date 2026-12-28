package hu.andris.silicool;

import android.app.*;
import android.app.job.*;
import android.content.*;

/** Háttérben is megnézi, van-e új verzió, és értesítést küld. Csak lekérdez, semmit nem tölt le és nem telepít. */
public final class UpdateJob extends JobService {
    private static final int JOB = 7001, QUICK = 7002, NOTE = 3;
    /** Az Android 15 percnél sűrűbb ismétlést nem enged; a kettő között egy 5 perces, magát újraindító munka dolgozik. */
    private static final long PERIOD = 15 * 60000L, STEP = 5 * 60000L;
    private static final Object LOCK = new Object();

    /** Az automatikus keresés kapcsolójához igazítja az ütemezést; a már futó időzítést nem kezdi újra. */
    static void sync(Context c) {
        JobScheduler s = (JobScheduler) c.getSystemService(JOB_SCHEDULER_SERVICE);
        if (!c.getSharedPreferences("cc", 0).getBoolean("updAuto", true)) { s.cancel(JOB); s.cancel(QUICK); return; }
        boolean slow = false, quick = false;
        for (JobInfo j : s.getAllPendingJobs()) {
            slow |= j.getId() == JOB && j.getIntervalMillis() == PERIOD;
            quick |= j.getId() == QUICK;
        }
        if (!slow) s.schedule(job(c, JOB).setPeriodic(PERIOD).build());
        if (!quick) quick(c, s);
    }
    private static JobInfo.Builder job(Context c, int id) {
        return new JobInfo.Builder(id, new ComponentName(c, UpdateJob.class)).setRequiredNetworkType(JobInfo.NETWORK_TYPE_ANY).setPersisted(true);
    }
    private static void quick(Context c, JobScheduler s) { s.schedule(job(c, QUICK).setMinimumLatency(STEP).build()); }

    @Override public boolean onStartJob(final JobParameters p) {
        final Controller ctl = Controller.get(this); // nyelv és szint; rootot nem kér
        new Thread("update-job") { @Override public void run() {
            synchronized (LOCK) {
                try { check(getSharedPreferences("cc", 0), Math.min(ctl.level(), getSharedPreferences("cc", 0).getInt("channel", ctl.level()))); }
                catch (java.io.IOException e) { /* nincs net: pár perc múlva újra */ }
                catch (org.json.JSONException e) { /* legközelebb */ }
            }
            jobFinished(p, false);
            if (p.getJobId() == QUICK && getSharedPreferences("cc", 0).getBoolean("updAuto", true)) quick(getApplicationContext(), (JobScheduler) getSystemService(JOB_SCHEDULER_SERVICE));
            else sync(getApplicationContext()); // ha az 5 perces lánc megszakadt volna, itt újraindul
        } }.start();
        return true;
    }
    @Override public boolean onStopJob(JobParameters p) { return p.getJobId() == QUICK; }

    private void check(SharedPreferences prefs, int level) throws java.io.IOException, org.json.JSONException {
        long now = System.currentTimeMillis();
        long probe = now - prefs.getLong("updProbe", 0);
        if (probe >= 0 && probe < STEP - 60000L) return; // a két munka ne kérdezzen egymás után
        String current = version(this), latest = "";
        try { latest = Updater.latest(Updater.get(Updater.LATEST)); }
        catch (java.io.IOException e) { if (!String.valueOf(e.getMessage()).startsWith("HTTP")) throw e; }
        prefs.edit().putLong("updProbe", now).apply();
        // a „-dev” kiadás nem feltétlenül írja át a latest.txt-t: PRE-BETA-n félóránként a listát is megnézi
        boolean dev = level >= Pass.DEV && now - prefs.getLong("updApi", 0) >= 30 * 60000L;
        if (!dev && !Updater.needApi(latest, current, prefs.getString("updNoted", ""), prefs.getString("updSkip", ""), prefs.getString("updMiss", ""), now - prefs.getLong("updMissAt", 0), now - prefs.getLong("updApi", 0))) return;
        prefs.edit().putString("updMiss", latest).putLong("updMissAt", now).apply(); // hiba esetén se kérdezgesse 5 percenként
        Updater.Release r = Updater.check(current, level);
        prefs.edit().putLong("updApi", now).putLong("updLast", r == null ? now : 0).apply(); // ha van új, megnyitáskor rögtön jöjjön az ablak
        if (Updater.worthNotice(r, prefs.getString("updSkip", ""), prefs.getString("updNoted", "")) && show(this, r)) prefs.edit().putString("updNoted", r.version).apply();
    }

    static String version(Context c) {
        try { return c.getPackageManager().getPackageInfo(c.getPackageName(), 0).versionName; }
        catch (android.content.pm.PackageManager.NameNotFoundException e) { return "0"; }
    }

    /** Hamis, ha a telefon nem engedi az értesítést; ilyenkor később újra megpróbálja. */
    static boolean show(Context c, Updater.Release r) {
        try {
            NotificationManager nm = (NotificationManager) c.getSystemService(NOTIFICATION_SERVICE);
            if (!(Boolean) NotificationManager.class.getMethod("areNotificationsEnabled").invoke(nm)) return false;
            Class<?> ch = Class.forName("android.app.NotificationChannel");
            NotificationManager.class.getMethod("createNotificationChannel", ch).invoke(nm, ch.getConstructor(String.class, CharSequence.class, int.class).newInstance("update", L.s("Frissítések", "Updates"), 3));
            Notification.Builder b = new Notification.Builder(c);
            Notification.Builder.class.getMethod("setChannelId", String.class).invoke(b, "update");
            Intent i = new Intent(c, MainActivity.class).putExtra("update", true).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            String n = Updater.notes(r.notes, L.code());
            b.setSmallIcon(R.drawable.ic_stat).setContentTitle(L.s("Új SiliCool-frissítés: ", "New SiliCool update: ") + r.version)
             .setContentText(L.s("Koppints, és megnézheted, mi változott", "Tap to see what changed"))
             .setStyle(new Notification.BigTextStyle().bigText(n.isEmpty() ? L.s("Koppints a részletekért", "Tap for details") : n))
             .setContentIntent(PendingIntent.getActivity(c, 3, i, PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT)).setAutoCancel(true);
            nm.notify(NOTE, b.build());
            return true;
        } catch (Exception e) { return false; }
    }
    static void clear(Context c) { ((NotificationManager) c.getSystemService(NOTIFICATION_SERVICE)).cancel(NOTE); }
}
