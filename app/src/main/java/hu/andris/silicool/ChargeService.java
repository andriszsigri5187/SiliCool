package hu.andris.silicool;

import android.app.*;
import android.content.*;
import android.os.*;
import android.service.notification.StatusBarNotification;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/**
 * Töltés-figyelő: töltés közben a töltési sebességet az értesítési sávba teszi (Android 16+ chip),
 * és Xiaomin (HyperOS) az Islandba is. Root nélkül csak a nyilvános akku-API-t olvassa.
 * Rootnál azt is látja, ha a telefon áramot ad egy másiknak (fordított töltés), és kiírja, mennyit ad.
 * Semmit nem állít át.
 *
 * Nem töltéskor nincs jel a sávban: a szolgáltatás csendes csatornán (minimális fontosság, nincs ikon)
 * fut tovább, mert az Android nem indít háttérből appot csatlakoztatáskor, a manifest-figyelő pedig
 * a régebbi szabályok óta nem kapja meg az ACTION_POWER_CONNECTED-et.
 */
public final class ChargeService extends Service {
    static final String PREF = "chargeOn";
    private static final int ID = 2;
    private static final String CH_ON = "charge", CH_QUIET = "charge_quiet";
    private static final long PERIOD_ACTIVE = 5000, PERIOD_IDLE = 30000, ROOT_RETRY = 5 * 60 * 1000L;
    private static final String POWER_ROLE = "/sys/class/typec/port0/power_role";

    private final Handler h = new Handler(Looper.getMainLooper());
    // A rootos olvasás (su-hívás) lassú lehet, ezért háttérszálon fut; egyszerre csak egy.
    private final ExecutorService poll = Executors.newSingleThreadExecutor(new ThreadFactory() {
        @Override public Thread newThread(Runnable r) {
            Thread t = new Thread(r, "charge-poll");
            t.setDaemon(true);
            return t;
        }
    });
    private RootShell root;              // csak a poll szálon használjuk
    private volatile long rootRetryAt;   // hiba után eddig nem próbáljuk újra a rootot
    private boolean active;              // az utolsó kör eredménye: van-e töltés vagy adás; csak a főszálon él
    private boolean alive = true;
    private final Runnable tick = new Runnable() { @Override public void run() {
        update();
        h.postDelayed(this, active ? PERIOD_ACTIVE : PERIOD_IDLE);
    } };

    /** Be- vagy kikapcsolja a figyelőt. A Monitor oldal kapcsolója hívja. */
    static void set(Context c, boolean on) {
        c.getSharedPreferences("cc", 0).edit().putBoolean(PREF, on).apply();
        Intent i = new Intent(c, ChargeService.class);
        try { if (on) c.startService(i); else c.stopService(i); }
        catch (IllegalStateException ignored) { /* háttérből nem indítható: az app megnyitásakor újra próbáljuk */ }
    }

    @Override public IBinder onBind(Intent i) { return null; }

    @Override public int onStartCommand(Intent intent, int flags, int startId) {
        Controller.get(this); // a nyelvet is ez tölti be
        if (!Integrity.genuine(this)) { Integrity.refuse(this); stopSelf(); return START_NOT_STICKY; }
        if (!getSharedPreferences("cc", 0).getBoolean(PREF, false)) { stopSelf(); return START_NOT_STICKY; }
        h.removeCallbacks(tick);
        h.post(tick);
        return START_STICKY;
    }

    @Override public void onDestroy() {
        alive = false;
        h.removeCallbacks(tick);
        stopForeground(true);
        // a root-kapcsolat lezárása a poll szálon történik, hogy a főszál ne várjon rá
        poll.execute(new Runnable() { @Override public void run() {
            if (root != null) root.close();
        } });
        poll.shutdown();
        super.onDestroy();
    }

    /** Egy frissítési kör: az adatokat háttérszálon gyűjti, a sávot a főszál rajzolja ki. */
    private void update() {
        poll.execute(new Runnable() { @Override public void run() {
            final Snap s = readSnapshot();
            if (s != null) h.post(new Runnable() { @Override public void run() { show(s); } });
        } });
    }

    /** Főszál: kirajzolja a sávot. Ha a szolgáltatás közben leállt, nem tesz semmit. */
    private void show(Snap s) {
        if (!alive) return;
        try {
            active = s.charging || s.giving;
            startForeground(ID, build(s));
        } catch (Exception ignored) { /* a következő körben újra próbáljuk */ }
    }

    private static final class Snap {
        boolean charging, giving;
        double w = -1;
        int percent = -1, milliVolt = -1;
        float tempC = Float.NaN;
    }

    /** Háttérszál: az adatok összegyűjtése; hiba esetén null, a következő körben újra próbáljuk. */
    private Snap readSnapshot() {
        try { return snapshot(); }
        catch (Exception e) { return null; }
    }

    private Snap snapshot() {
        Snap s = new Snap();
        int status = -1;
        Intent b = registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        if (b != null) {
            status = b.getIntExtra(BatteryManager.EXTRA_STATUS, -1);
            s.charging = status == BatteryManager.BATTERY_STATUS_CHARGING;
            int level = b.getIntExtra(BatteryManager.EXTRA_LEVEL, -1), scale = b.getIntExtra(BatteryManager.EXTRA_SCALE, -1);
            if (level >= 0 && scale > 0) s.percent = level * 100 / scale;
            s.milliVolt = b.getIntExtra(BatteryManager.EXTRA_VOLTAGE, -1);
            int t = b.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, Integer.MIN_VALUE);
            if (t != Integer.MIN_VALUE) s.tempC = t / 10f;
        }
        BatteryManager bm = (BatteryManager) getSystemService(BATTERY_SERVICE);
        int microAmp = bm == null ? Integer.MIN_VALUE : bm.getIntProperty(BatteryManager.BATTERY_PROPERTY_CURRENT_NOW);
        if (s.charging) {
            s.w = ChargeSpeed.watts(microAmp, s.milliVolt);
        } else if (status == BatteryManager.BATTERY_STATUS_DISCHARGING && givingNow()) {
            // Fordított töltés: a telefon merül, de áramot ad a másiknak. Az akku kimenő teljesítményét mutatjuk.
            s.giving = true;
            s.w = ChargeSpeed.watts(microAmp, s.milliVolt);
        }
        return s;
    }

    /** Root kell hozzá: a Type-C szerep "[source]", ha a telefon éppen áramot ad. Root nélkül vagy hibánál false. */
    private boolean givingNow() {
        if (System.currentTimeMillis() < rootRetryAt) return false;
        try {
            if (root == null) root = new RootShell("su", true);
            List<String> out = root.run("cat " + POWER_ROLE + " 2>/dev/null", 4000);
            return !out.isEmpty() && ChargeSpeed.giving(out.get(0));
        } catch (Exception e) {
            rootRetryAt = System.currentTimeMillis() + ROOT_RETRY; // nincs root: később próbáljuk újra
            return false;
        }
    }

    private Notification build(Snap s) throws Exception {
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        channel(nm, CH_ON, L.s("Töltés-figyelő", "Charge monitor"), 2);                       // alacsony: nem pittyeg
        channel(nm, CH_QUIET, L.s("Töltés-figyelő, nincs töltés", "Charge monitor, idle"), 1); // minimális: nincs ikon a sávban

        boolean live = s.charging || s.giving;
        Notification.Builder b = new Notification.Builder(this);
        Notification.Builder.class.getMethod("setChannelId", String.class).invoke(b, live ? CH_ON : CH_QUIET);
        tryCall(b, "setOnlyAlertOnce", boolean.class, true);

        String speed = s.w < 0 ? "–" : ChargeSpeed.text(s.w);
        String title = s.giving ? L.s3("Adás: ", "Giving: ", "Cediendo: ") + speed
                : s.charging ? L.s("Töltés: ", "Charging: ") + speed
                : L.s("Nincs töltés", "Not charging");
        String detail = ChargeSpeed.detail(s.percent, s.milliVolt, s.tempC);
        PendingIntent open = PendingIntent.getActivity(this, 0, new Intent(this, MainActivity.class), PendingIntent.FLAG_IMMUTABLE);
        b.setSmallIcon(R.drawable.ic_stat).setContentTitle(title).setContentText(detail)
         .setContentIntent(open).setOngoing(true).setShowWhen(false);
        if (live) {
            // Android 16+: a státuszsávban chipként látszik a sebesség (nem tölt -> nincs chip)
            tryCall(b, "setRequestPromotedOngoing", boolean.class, true);
            tryCall(b, "setShortCriticalText", String.class, speed); // a dokumentáció szerint String
        }
        Notification n = b.build();
        if (live) {
            // Xiaomi HyperOS: Super Island. Nem hivatalos külső appoknak, telefonon kell ellenőrizni.
            String what = s.giving ? L.s3("Adás", "Giving", "Cediendo") : L.s("Töltés", "Charging");
            n.extras.putString("miui.focus.param", ChargeSpeed.island(what, speed, detail));
        }
        return n;
    }

    /**
     * A Monitor oldalnak: engedi-e a rendszer a chipet, és ki is látszik-e a sávban.
     * Android 16 (API 36) alatt nincs ilyen funkció.
     */
    static String chipStatus(Context c) {
        if (Build.VERSION.SDK_INT < 36) return L.s("nincs chip ezen az Androidon (16 vagy újabb kell)", "no chip on this Android (16 or newer needed)");
        NotificationManager nm = (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
        try {
            boolean allowed = (Boolean) NotificationManager.class.getMethod("canPostPromotedNotifications").invoke(nm);
            if (!allowed) return L.s("tiltva az élő frissítések beállításában", "off in the live updates setting");
            int flag = Notification.class.getField("FLAG_PROMOTED_ONGOING").getInt(null);
            for (StatusBarNotification s : nm.getActiveNotifications()) {
                if (s.getId() != ID) continue;
                return (s.getNotification().flags & flag) != 0
                    ? L.s("látszik a sávban", "shown in the status bar")
                    : L.s("nincs a sávban; töltés közben kellene lennie, a gyártó szabálya is közrejátszhat", "not in the status bar; it should show while charging, the maker's rules may also apply");
            }
            return L.s("nincs aktív figyelő", "no active monitor");
        } catch (Exception e) {
            return L.s("ezen a telefonon nem ellenőrizhető", "cannot be checked on this phone");
        }
    }

    private static void channel(NotificationManager nm, String id, String name, int importance) throws Exception {
        Class<?> ch = Class.forName("android.app.NotificationChannel");
        Object c = ch.getConstructor(String.class, CharSequence.class, int.class).newInstance(id, name, importance);
        NotificationManager.class.getMethod("createNotificationChannel", ch).invoke(nm, c);
    }

    /** Akkor hívja, ha a gép az adott metódust ismeri; régebbi verzión csendben kimarad. */
    private static void tryCall(Object target, String name, Class<?> type, Object arg) {
        try { target.getClass().getMethod(name, type).invoke(target, arg); }
        catch (Exception ignored) { /* ez az Android-verzió nem ismeri */ }
    }
}
