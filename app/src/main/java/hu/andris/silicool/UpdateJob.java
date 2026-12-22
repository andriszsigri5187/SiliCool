package hu.andris.silicool;

import android.app.*;
import android.app.job.*;
import android.content.*;

/** Háttérben is megnézi, van-e új verzió, és értesítést küld. Csak lekérdez, semmit nem tölt le és nem telepít. */
public final class UpdateJob extends JobService {
    private static final int JOB = 7001, NOTE = 3;
    private static final long PERIOD = 6 * 3600000L;

    /** Az automatikus keresés kapcsolójához igazítja az ütemezést; a már futó időzítést nem kezdi újra. */
    static void sync(Context c) {
        JobScheduler s = (JobScheduler) c.getSystemService(JOB_SCHEDULER_SERVICE);
        if (!c.getSharedPreferences("cc", 0).getBoolean("updAuto", true)) { s.cancel(JOB); return; }
        for (JobInfo j : s.getAllPendingJobs()) if (j.getId() == JOB && j.getIntervalMillis() == PERIOD) return;
        s.schedule(new JobInfo.Builder(JOB, new ComponentName(c, UpdateJob.class)).setPeriodic(PERIOD).setRequiredNetworkType(JobInfo.NETWORK_TYPE_ANY).setPersisted(true).build());
    }

    @Override public boolean onStartJob(final JobParameters p) {
        final Controller ctl = Controller.get(this); // nyelv és szint; rootot nem kér
        final SharedPreferences prefs = getSharedPreferences("cc", 0);
        new Thread("update-job") { @Override public void run() {
            boolean retry = false;
            try {
                Updater.Release r = Updater.check(version(UpdateJob.this), ctl.level());
                if (r == null) prefs.edit().putLong("updLast", System.currentTimeMillis()).apply();
                else {
                    prefs.edit().putLong("updLast", 0).apply(); // megnyitáskor rögtön jöjjön az ablak
                    if (Updater.worthNotice(r, prefs.getString("updSkip", ""), prefs.getString("updNoted", "")) && show(UpdateJob.this, r)) prefs.edit().putString("updNoted", r.version).apply();
                }
            } catch (java.io.IOException e) { retry = true; }
            catch (org.json.JSONException e) { /* legközelebb */ }
            jobFinished(p, retry);
        } }.start();
        return true;
    }
    @Override public boolean onStopJob(JobParameters p) { return true; }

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
            String n = Updater.notes(r.notes, L.en);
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
