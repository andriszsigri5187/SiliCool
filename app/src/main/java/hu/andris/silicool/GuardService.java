package hu.andris.silicool;

import android.app.*;
import android.content.Context;
import android.content.Intent;
import android.os.IBinder;

/** Életben tartja a hővédelmi ciklust, amíg nem gyári profil aktív. */
public final class GuardService extends Service {
    @Override public IBinder onBind(Intent i) { return null; }

    @Override public int onStartCommand(Intent intent, int flags, int id) {
        Controller.get(this); // a nyelvet is ez tölti be
        try {
            NotificationManager nm = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
            Notification.Builder b = new Notification.Builder(this);
            // API 26+ hívások reflexióval, hogy régi platform-jarral is forduljon.
            Class<?> ch = Class.forName("android.app.NotificationChannel");
            Object c = ch.getConstructor(String.class, CharSequence.class, int.class).newInstance("guard", L.s("Hővédelem", "Heat guard"), 2);
            NotificationManager.class.getMethod("createNotificationChannel", ch).invoke(nm, c);
            Notification.Builder.class.getMethod("setChannelId", String.class).invoke(b, "guard");
            PendingIntent open = PendingIntent.getActivity(this, 0, new Intent(this, MainActivity.class), PendingIntent.FLAG_IMMUTABLE);
            b.setSmallIcon(R.drawable.ic_stat).setContentTitle(L.s("ChipControl fut", "SiliCool is running"))
             .setContentText(L.s("Hővédelem és játékfigyelés aktív", "Heat guard and game watch active")).setContentIntent(open).setOngoing(true);
            startForeground(1, b.build());
        } catch (Exception e) {
            stopSelf();
            return START_NOT_STICKY;
        }
        if (intent != null && intent.getBooleanExtra("boot", false)) {
            final android.os.Handler h = new android.os.Handler();
            Runnable go = new Runnable() { @Override public void run() { Controller c = Controller.get(GuardService.this); if (!c.engine.ready) c.start(); } };
            h.postDelayed(go, 30000); // előbb hadd fejezze be a telefon az indulást
            h.postDelayed(go, 90000); // ha a Magisk elsőre még nem volt kész
            h.postDelayed(new Runnable() { @Override public void run() { getSharedPreferences("cc", 0).edit().putInt(BootReceiver.TRY, 0).apply(); } }, 300000);
        }
        if (intent == null) Controller.get(this).start(); // a rendszer indította újra
        return START_STICKY;
    }
}
