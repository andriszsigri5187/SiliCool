package hu.andris.silicool;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.BatteryManager;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Set;
import java.util.Map;
import java.util.concurrent.*;

/** Egyetlen háttérszál és egyetlen mérési ciklus az egész appnak. */
final class Controller {
    interface Listener { void onUpdate(String message); }
    private static Controller instance;
    static synchronized Controller get(Context c) {
        if (instance == null) { Crash.install(c); instance = new Controller(c.getApplicationContext()); }
        return instance;
    }

    final Engine engine = new Engine(new RootShell("su", true), "");
    final Turbo turbo = new Turbo(engine);
    final Charge charge = new Charge(engine);
    final Tweaks tweaks = new Tweaks(engine);
    final Trace trace = new Trace();
    private final Context app;
    private final SharedPreferences prefs;
    private final ScheduledExecutorService exec = Executors.newSingleThreadScheduledExecutor();
    private final Handler main = new Handler(Looper.getMainLooper());
    private Listener listener;          // csak főszálon
    private volatile boolean visible;
    private ScheduledFuture<?> next;    // csak az exec szálon
    volatile int profile = Engine.BALANCED;
    volatile String error;
    volatile boolean connecting;
    volatile boolean shizuku;

    static RootShell shell(boolean shizuku) {
        return shizuku ? new RootShell(new RootShell.Launcher() { @Override public Process open() throws RootShell.ShellException { return Shizuku.openShell(); } })
                : new RootShell("su", true);
    }
    boolean hasLang() { return prefs.contains("lang"); }
    void setLang(String code) {
        L.set(code);
        prefs.edit().putString("lang", code).apply();
        submit(new Job() { @Override public String run() { engine.relabel(); if (engine.ready) syncService(); return null; } });
    }
    boolean hasAccess() { return prefs.contains("access"); }

    /** Egy mag ki- vagy bekapcsolása; a többi mag és a beállított profil marad. */
    void setCore(final Engine.Core k, final boolean on) {
        submit(new Job() { @Override public String run() throws Exception { return engine.setCore(k, on); } });
    }

    /** Root és Shizuku közti váltás. Előbb mindent visszaállít, amit a régi móddal írtunk. */
    void setAccess(final boolean sz) {
        hold = false;
        final boolean same = sz == shizuku;
        prefs.edit().putString("access", sz ? "shizuku" : "root").apply();
        if (same) return;
        shizuku = sz;
        prefs.edit().putBoolean("auto", false).putBoolean("turbo", false).apply();
        submit(new Job() { @Override public String run() {
            try {
                if (engine.ready) { turbo.endRest(); turbo.leave(); engine.restore(); saveTurboState(); }
            } catch (RootShell.ShellException ignored) { /* a régi kapcsolat már nem él; újraindítás úgyis töröl mindent */ }
            turbo.enabled = turbo.autoRest = false;
            saveProfile(Engine.BALANCED);
            engine.reset();
            engine.sh.use(shell(sz));
            syncService();
            return null;
        } });
    }

    void setHz(final int hz) {
        submit(new Job() { @Override public String run() throws Exception {
            String saved = prefs.getString("hzSaved", "");
            if (hz == 0) {
                if (saved.isEmpty()) return L.s("A képfrissítés eddig is a gyári volt", "The refresh rate was already stock");
                tweaks.restoreHz(saved);
                prefs.edit().remove("hzSaved").putInt("hz", 0).commit();
                return L.s("Gyári képfrissítés visszaállítva", "Stock refresh rate restored");
            }
            if (saved.isEmpty()) { saved = tweaks.snapshot(); prefs.edit().putString("hzSaved", saved).commit(); }
            boolean ok = tweaks.setHz(hz, saved);
            prefs.edit().putInt("hz", hz).apply();
            return ok ? L.s("Elküldve. A kártyán látod, tényleg átváltott-e", "Sent. The card shows whether it really switched") : L.s("A telefon nem fogadta el mindet, nézd a kártyát", "The phone did not accept everything, check the card");
        } });
    }
    int hz() { return prefs.getInt("hz", 0); }
    void setLowPower(final boolean on) {
        submit(new Job() { @Override public String run() throws Exception {
            return tweaks.setLowPower(on) ? (on ? L.s("Energiatakarékos mód bekapcsolva", "Battery saver turned on") : L.s("Energiatakarékos mód kikapcsolva", "Battery saver turned off"))
                : on ? L.s("Nem kapcsolt be. Töltőn a rendszer nem engedi", "It did not turn on. The system blocks it while charging") : L.s("Nem sikerült kikapcsolni", "Could not turn it off");
        } });
    }

    boolean hold; // első indításkor a bemutató kéri majd a rootot

    private Controller(Context c) {
        trace.file = new java.io.File(c.getApplicationContext().getFilesDir(), "oplog.txt");
        app = c;
        prefs = c.getSharedPreferences("cc", 0);
        L.set(prefs.getString("lang", L.defaultCode()));
        shizuku = "shizuku".equals(prefs.getString("access", ""));
        if (shizuku) engine.sh.use(shell(true));
        engine.threshold = prefs.getInt("threshold", 80);
        loadCloud();
        engine.early = prefs.getBoolean("early", false) && level() >= Pass.DEV;
        loadOver();
        Set<String> def = new HashSet<String>();
        def.add("com.mojang.minecraftpe");
        def.add("com.roblox.client");
        turbo.games = new HashSet<String>(prefs.getStringSet("games", def));
        if (!prefs.getBoolean("robloxAdded", false)) { // egyszeri: a Roblox hűvös módban bekerül a listába
            turbo.games.add("com.roblox.client");
            prefs.edit().putBoolean("robloxAdded", true).putStringSet("games", new HashSet<String>(turbo.games)).apply();
        }
        for (String g : turbo.games) if (prefs.contains("mode_" + g)) turbo.modes.put(g, prefs.getInt("mode_" + g, Engine.MEDIUM));
        turbo.kill = new HashSet<String>(prefs.getStringSet("kill", new HashSet<String>()));
        turbo.protectedApps = protectedApps();
        turbo.enabled = prefs.getBoolean("turbo", false);
        turbo.autoRest = prefs.getBoolean("auto", false);
        turbo.loadOn = prefs.getBoolean("autoLoad", false);
        IntentFilter f = new IntentFilter(Intent.ACTION_SCREEN_ON);
        f.addAction(Intent.ACTION_SCREEN_OFF);
        f.addAction(Intent.ACTION_POWER_CONNECTED);
        f.addAction(Intent.ACTION_POWER_DISCONNECTED);
        c.registerReceiver(new BroadcastReceiver() { @Override public void onReceive(Context x, Intent i) {
            // Azonnali váltás, hogy ébresztéskor ne maradjon lassú a telefon.
            if (turbo.autoRest && engine.ready && error == null)
                submit(new Job() { @Override public String run() throws Exception { cycle(); return null; } });
        } }, f);
        turbo.boost = prefs.getBoolean("boost", true);
        turbo.autoClean = prefs.getBoolean("autoClean", false);
    }

    private interface Job { String run() throws Exception; }

    private void submit(final Job j) {
        exec.execute(new Runnable() { @Override public void run() { step(j); } });
    }

    private void step(Job j) {
        String msg = null;
        try { msg = j.run(); error = null; }
        catch (RootShell.ShellException e) { error = e.getMessage(); }
        catch (Exception e) { error = L.s("Hiba: ", "Error: ") + e; }
        connecting = false;
        notifyUi(msg);
        schedule();
    }

    private void schedule() {
        if (next != null) next.cancel(false);
        next = null;
        boolean active = engine.desired != null || turbo.enabled || turbo.autoRest;
        if (!engine.ready || !(visible || active) || (error != null && !active)) return;
        next = exec.schedule(new Runnable() { @Override public void run() {
            step(new Job() { @Override public String run() throws Exception { cycle(); return null; } });
        } }, error != null || (!visible && !screenOn() && (engine.desired == null || turbo.resting)) ? 10000 : visible ? 1500 : 4000, TimeUnit.MILLISECONDS);
    }

    private boolean screenOn() { return ((PowerManager) app.getSystemService(Context.POWER_SERVICE)).isInteractive(); }

    private boolean plugged() {
        Intent b = app.registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        return b != null && b.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) != 0;
    }

    /** Terhelés-alapú automatikus profil be- és kikapcsolása. */
    void setAutoLoad(final boolean on) {
        prefs.edit().putBoolean("autoLoad", on).apply();
        turbo.loadHold = false;
        turbo.loadOn = on;
        submit(new Job() { @Override public String run() throws Exception { if (!on) turbo.stopLoad(); return null; } });
    }

    private void cycle() throws RootShell.ShellException {
        if (visible || engine.desired != null) engine.tick();
        if (visible) charge.read();
        if (!turbo.watching()) return;
        // Ha a saját képernyőnk látszik, nem kell a rendszert kérdezni.
        boolean on = screenOn();
        if (turbo.backToDaily(on, profile)) {
            turbo.endRest();
            turbo.leave();
            if (engine.apply(engine.profile(Engine.DAILY)) == null) saveProfile(Engine.DAILY);
        }
        turbo.poll(visible ? app.getPackageName() : on && turbo.enabled ? turbo.foreground() : "", on, plugged());
        turbo.pollLoad(on);
        saveTurboState();
    }

    /** Ha az app menet közben leállna, a következő indulás ebből tudja, mit kell visszaállítani. */
    private void saveTurboState() {
        String mark = turbo.active || turbo.resting ? engine.bootId : "";
        String val = turbo.original == null ? "" : turbo.original;
        if (mark.equals(prefs.getString("turboBoot", "")) && val.equals(prefs.getString("uclamp", ""))) return;
        prefs.edit().putString("turboBoot", mark).putString("uclamp", val).commit();
    }

    private void notifyUi(final String msg) {
        trace.add(engine, MainActivity.name(profile), error != null ? "! " + error : msg == null || msg.startsWith("DIAG") || msg.startsWith("CHECK") ? null : msg);
        main.post(new Runnable() { @Override public void run() { if (listener != null) listener.onUpdate(msg); } });
        toStatusBar();
        toStatistics();
    }
    private long playAt;
    /** Játék közben fél percenként egy mérés a Pro statisztikának; a telefonon marad. */
    private void toStatistics() {
        long now = android.os.SystemClock.elapsedRealtime();
        String g = turbo.game();
        if (g.isEmpty() || error != null || (playAt != 0 && now - playAt < 30000)) return;
        playAt = now;
        app.sendBroadcast(new Intent("hu.andris.silicool.PLAY").setClassName(app, "hu.andris.silicool.pro.Feed").putExtra("game", g).putExtra("profile", MainActivity.name(turbo.mode))
            .putExtra("temp", Float.isNaN(engine.cpuTemp) ? -1 : Math.round(engine.cpuTemp)).putExtra("gpu", Float.isNaN(engine.gpuTemp) ? -1 : Math.round(engine.gpuTemp)));
    }

    private String sent = "";
    private long sentAt, askedAt;
    private boolean module;
    /** A külön telepíthető SiliCool Status LSPosed-modulnak adja át a hőfokot és a profilt; nélküle nem küld semmit. */
    private void toStatusBar() {
        long now = android.os.SystemClock.elapsedRealtime();
        if (askedAt == 0 || now - askedAt > 60000) {
            askedAt = now;
            try { app.getPackageManager().getPackageInfo("io.github.andriszsigri5187.silicoolstatus", 0); module = true; }
            catch (android.content.pm.PackageManager.NameNotFoundException e) { module = false; }
        }
        if (!module || error != null || !engine.ready) return;
        boolean live = (visible || engine.desired != null) && !Float.isNaN(engine.cpuTemp); // különben régi mérés
        int t = live ? Math.round(engine.cpuTemp) : -1;
        String p = turbo.active ? L.s("Turbó", "Turbo") : MainActivity.name(profile), key = t + p;
        if (key.equals(sent) && now - sentAt < 20000) return;
        sent = key;
        sentAt = now;
        app.sendBroadcast(new Intent("hu.andris.silicool.STATUS").setPackage("com.android.systemui").putExtra("temp", t).putExtra("profile", p));
    }

    void attach(Listener l) { listener = l; visible = true;
        // Megtagadás után ne ugráljon fel újra és újra a Magisk; arra ott az Újrapróbálás gomb.
        if (!hold && !connecting && error == null) start();
    }
    void detach() { listener = null; visible = false; }

    void start() {
        if (!engine.ready) connecting = true;
        submit(new Job() { @Override public String run() throws Exception {
            if (engine.ready) { cycle(); return null; }
            engine.discover();
            tweaks.read();
            String mark = prefs.getString("turboBoot", "");
            if (mark.length() > 0 && engine.canWrite()) {
                if (mark.equals(engine.bootId)) { turbo.recover(prefs.getString("uclamp", "")); engine.restore(); }
                saveTurboState();
            }
            if (turbo.enabled || turbo.autoRest) syncService();
            // Ugyanazon bekapcsoláson belül folytatjuk a beállított profilt; újraindítás után minden gyári.
            int p = prefs.getInt("profile", Engine.BALANCED);
            if (turbo.autoRest && p == Engine.REST) p = Engine.DAILY;
            if (engine.canWrite() && p != Engine.BALANCED && (turbo.autoRest || (engine.bootId.length() > 0 && engine.bootId.equals(prefs.getString("boot", ""))))) {
                profile = p;
                Map<String, Engine.Limit> m = p == Engine.CUSTOM ? custom() : engine.profile(p);
                String err = engine.apply(m);
                if (err != null) { engine.restore(); saveProfile(Engine.BALANCED); syncService(); return err; }
                syncService();
            }
            return null;
        } });
    }

    /** A kezdőképernyő és a rendszerappok: a takarítás ezeket nem állítja le. */
    private Set<String> protectedApps() {
        Set<String> s = new HashSet<String>();
        s.add(app.getPackageName());
        PackageManager pm = app.getPackageManager();
        try {
            ResolveInfo home = pm.resolveActivity(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME), PackageManager.MATCH_DEFAULT_ONLY);
            if (home != null && home.activityInfo != null) s.add(home.activityInfo.packageName);
        } catch (RuntimeException ignored) { /* ilyenkor a kezdőképernyő nincs védve, de a rendszerappok igen */ }
        try {
            for (ApplicationInfo ai : pm.getInstalledApplications(0)) if ((ai.flags & ApplicationInfo.FLAG_SYSTEM) != 0) s.add(ai.packageName);
        } catch (RuntimeException ignored) { /* ha a telefon nem ad listát, a rendszerappok nincsenek védve */ }
        return s;
    }

    void applyProfile(final int p, final Map<String, Engine.Limit> values) {
        submit(new Job() { @Override public String run() throws Exception {
            turbo.endRest();
            turbo.picked();
            turbo.holdLoad();
            if (turbo.active) turbo.leave();
            saveTurboState();
            if (p == Engine.BALANCED) {
                if (!engine.canWrite()) return Engine.needRoot();
                engine.restore();
                saveProfile(p);
                syncService();
                return L.s("Gyári tartomány visszaállítva", "Stock range restored");
            }
            String err = engine.apply(values != null ? values : engine.profile(p));
            if (err != null) return err;
            if (values != null) {
                SharedPreferences.Editor e = prefs.edit();
                for (Map.Entry<String, Engine.Limit> x : values.entrySet())
                    e.putLong("min_" + x.getKey(), x.getValue().min).putLong("max_" + x.getKey(), x.getValue().max);
                e.apply();
            }
            saveProfile(p);
            syncService();
            CoinStore.of(prefs).use(Coins.today());
            for (Engine.Domain d : engine.domains) if (d.status.startsWith("✗")) return L.s("Beírva, de nem minden maradt meg – nézd a kártyákat", "Applied, but not everything stuck. Check the cards");
            if (p == Engine.REST && turbo.autoRest) return L.s("Töltő beállítva. Az Automata a következő feloldáskor visszavált Napira", "Charging profile set. Auto mode returns to Daily at the next unlock");
            return L.s("Beállítva és visszaolvasva", "Applied and verified");
        } });
    }

    void setThreshold(final int t) {
        prefs.edit().putInt("threshold", t).apply();
        submit(new Job() { @Override public String run() { engine.threshold = t; return null; } });
    }

    volatile Cloud cloud = new Cloud();
    int code() { return prefs.getInt("passLevel", Pass.STABLE); }
    /** Van tesztelői kód, de még nincs belépve: addig a tesztelői rész zárva. */
    boolean pending() { return code() > Pass.STABLE && !cloud.signedIn(); }
    int level() { return pending() ? Pass.STABLE : code(); }
    /** Alfa-tesztelő: ALFA- kóddal és most is belépve. */
    boolean alpha() { return !pending() && prefs.getBoolean("passAlpha", false) && code() >= Pass.DEV; }

    private void loadCloud() {
        Cloud c = new Cloud();
        c.uid = prefs.getString("cloudUid", ""); c.email = prefs.getString("cloudMail", ""); c.refresh = prefs.getString("cloudToken", "");
        cloud = c;
    }
    /** Háttérszálról. A szintet a beírt vagy a fiókban mentett kód adja, a nyilvános listával ellenőrizve. */
    void signIn(Cloud c, String saved) throws Exception {
        String list = Updater.get(Updater.TESTERS), h = prefs.getString("passHash", "");
        int lv = code();
        if (!Pass.listed(list, h)) lv = Pass.STABLE;
        if (saved != null) {
            Map<String, Object> m = Backup.read(saved);
            if (Backup.takePass(lv, m) && Pass.listed(list, (String) m.get("passHash"))) { h = (String) m.get("passHash"); lv = (Integer) m.get("passLevel"); }
        }
        if (lv == Pass.STABLE) throw new Cloud.CloudException("NO_CODE");
        cloud = c;
        prefs.edit().putString("passHash", h).putInt("passLevel", lv).putString("cloudUid", c.uid).putString("cloudMail", c.email).putString("cloudToken", c.refresh).putLong("updLast", 0).commit();
        loadOver();
    }
    void signOut() {
        prefs.edit().remove("cloudUid").remove("cloudMail").remove("cloudToken").remove("cloudBase").remove("cloudAt").remove("early").commit();
        cloud = new Cloud();
        engine.early = false;
        loadOver();
    }
    String snapshot() { try { return Backup.make(prefs.getAll()); } catch (org.json.JSONException e) { return "{\"v\":1}"; } }
    String base() { return prefs.getString("cloudBase", ""); }
    long syncedAt() { return prefs.getLong("cloudAt", 0); }
    boolean hasOwnData() {
        if (!own().isEmpty()) return true;
        for (String k : prefs.getAll().keySet()) if (k.startsWith("over_")) return true;
        return false;
    }
    void synced(String data) {
        SharedPreferences.Editor e = prefs.edit().putString("cloudBase", data).putLong("cloudAt", System.currentTimeMillis());
        if (cloud.signedIn()) e.putString("cloudToken", cloud.refresh);
        e.commit();
    }
    /** A mentett beállítások átvétele. Órajelet nem ír és semmit nem kapcsol be. */
    void restore(String data) {
        Map<String, Object> m;
        try { m = Backup.read(data); } catch (org.json.JSONException x) { return; }
        SharedPreferences.Editor e = prefs.edit();
        for (String k : prefs.getAll().keySet()) if (Backup.managed(k) && !k.startsWith("pass") && !k.equals("lang")) e.remove(k);
        boolean pass = Backup.takePass(code(), m); // magasabb szintet átvesz, alacsonyabbra nem vált vissza
        for (Map.Entry<String, Object> x : m.entrySet()) {
            Object v = x.getValue();
            if (x.getKey().startsWith("pass") && !pass) continue;
            if (v instanceof Integer) e.putInt(x.getKey(), (Integer) v);
            else if (v instanceof Boolean) e.putBoolean(x.getKey(), (Boolean) v);
            else if (v instanceof String) e.putString(x.getKey(), (String) v);
            else { Set<String> s = new HashSet<String>(); for (Object o : (Set<?>) v) s.add((String) o); e.putStringSet(x.getKey(), s); }
        }
        e.commit();
        loadOver();
        final Set<String> games = new HashSet<String>(prefs.getStringSet("games", new HashSet<String>())), kill = new HashSet<String>(prefs.getStringSet("kill", new HashSet<String>()));
        final Map<String, Integer> modes = new HashMap<String, Integer>();
        for (String g : games) if (prefs.contains("mode_" + g)) modes.put(g, prefs.getInt("mode_" + g, Engine.MEDIUM));
        final int t = prefs.getInt("threshold", 80);
        submit(new Job() { @Override public String run() { turbo.games = games; turbo.kill = kill; turbo.modes = modes; engine.threshold = t; return null; } });
        if (m.containsKey("lang") && !L.code().equals(String.valueOf(m.get("lang")))) setLang(String.valueOf(m.get("lang")));
        synced(data);
    }
    /** Hálózatot használ, háttérszálról hívandó. Visszaadja a szintet, vagy STABLE-t, ha a kód nem érvényes. */
    int enter(String text) throws Exception {
        String c = Pass.clean(text);
        if (c.isEmpty()) return Pass.STABLE;
        String list = Updater.get(Updater.TESTERS), h = Pass.hash(c);
        if (!Pass.listed(list, h)) return Pass.STABLE;
        prefs.edit().putString("passHash", h).putInt("passLevel", Pass.level(c)).putBoolean("passAlpha", Pass.isAlpha(c)).putLong("updLast", 0).apply();
        if (Pass.level(c) < Pass.DEV) engine.early = false;
        loadOver();
        return Pass.level(c);
    }
    /** Igaz, ha a készítő visszavonta a kódot. Net nélkül nem vesz el semmit. */
    boolean revoked() {
        if (code() == Pass.STABLE) return false;
        try { return !Pass.listed(Updater.get(Updater.TESTERS), prefs.getString("passHash", "")); } catch (Exception e) { return false; }
    }
    void leave() { signOut(); prefs.edit().remove("passHash").remove("passLevel").remove("passAlpha").remove("early").putLong("updLast", 0).apply(); engine.early = false; loadOver(); }

    /** Az átírt profilok csak fejlesztői szinten élnek; kilépéskor megmaradnak, de nem hatnak. */
    private void loadOver() {
        Map<Integer, Map<String, Engine.Limit>> m = new HashMap<Integer, Map<String, Engine.Limit>>();
        if (level() >= Pass.DEV) for (int p = Engine.GAMING; p <= Engine.MEDIUM; p++) {
            Presets.Preset x = Presets.read(prefs.getString("over_" + p, ""));
            if (x != null) m.put(p, x.values);
        }
        engine.over = m;
    }
    /** null visszaadja az eredeti értékeket. Ha épp ez a profil él, rögtön újra beállítja. */
    void setOver(int p, Map<String, Engine.Limit> v) {
        if (v == null) prefs.edit().remove("over_" + p).commit(); else prefs.edit().putString("over_" + p, Presets.write("", v)).commit();
        loadOver();
        if (profile == p && engine.ready) applyProfile(p, null);
    }
    java.util.List<Presets.Preset> own() { return Presets.all(prefs.getString("own", "")); }
    /** oldName törlése és/vagy új mentése; azonos nevűt felülír. */
    void saveOwn(String oldName, String name, Map<String, Engine.Limit> v) {
        StringBuilder s = new StringBuilder();
        for (Presets.Preset x : own()) if (!x.name.equals(oldName) && !x.name.equals(name)) s.append(Presets.write(x.name, x.values)).append('\n');
        if (name != null) s.append(Presets.write(name, v)).append('\n');
        prefs.edit().putString("own", s.toString()).apply();
    }
    void setEarly(boolean on) { prefs.edit().putBoolean("early", on).apply(); engine.early = on; }

    void setTurbo(final boolean on) {
        prefs.edit().putBoolean("turbo", on).apply();
        submit(new Job() { @Override public String run() throws Exception {
            turbo.enabled = on;
            if (!on) turbo.leave(); else turbo.poll(app.getPackageName());
            saveTurboState();
            syncService();
            return on ? L.s("Turbó figyelés bekapcsolva", "Turbo watch turned on") : L.s("Turbó kikapcsolva", "Turbo turned off");
        } });
    }
    /** Napi profil alapnak, játékfigyelés és letéve-töltőn figyelés egyben. */
    void setAuto(final boolean on) {
        prefs.edit().putBoolean("auto", on).putBoolean("turbo", on).apply();
        submit(new Job() { @Override public String run() throws Exception {
            if (on && !engine.canWrite()) { // kapcsolat vagy root nélkül ne látszódjon bekapcsoltnak
                prefs.edit().putBoolean("auto", false).putBoolean("turbo", false).apply();
                turbo.autoRest = turbo.enabled = false;
                if (!engine.ready) throw new RootShell.ShellException(error != null ? error : L.s("Nem sikerült kapcsolódni.", "Could not connect."));
                return Engine.needRoot();
            }
            turbo.endRest();
            turbo.leave();
            turbo.autoRest = turbo.enabled = on;
            String err = null;
            if (on) {
                err = engine.apply(engine.profile(Engine.DAILY));
                if (err == null) saveProfile(Engine.DAILY);
                turbo.poll(app.getPackageName());
            }
            saveTurboState();
            syncService();
            return err != null ? err : on ? L.s("Automata bekapcsolva", "Auto mode turned on") : L.s("Automata kikapcsolva, a mostani profil marad", "Auto mode turned off, the current profile stays");
        } });
    }
    void setBoost(final boolean on) {
        prefs.edit().putBoolean("boost", on).apply();
        submit(new Job() { @Override public String run() { turbo.boost = on; return null; } });
    }
    void setAutoClean(final boolean on) {
        prefs.edit().putBoolean("autoClean", on).apply();
        submit(new Job() { @Override public String run() { turbo.autoClean = on; return null; } });
    }
    void setMode(final String pkg, final int mode) {
        prefs.edit().putInt("mode_" + pkg, mode).apply();
        final Map<String, Integer> m = new HashMap<String, Integer>(turbo.modes);
        m.put(pkg, mode);
        turbo.modes = m;
    }
    void setApps(final boolean gameList, final Set<String> s) {
        prefs.edit().putStringSet(gameList ? "games" : "kill", new HashSet<String>(s)).apply();
        submit(new Job() { @Override public String run() { if (gameList) turbo.games = s; else turbo.kill = s; return null; } });
    }
    void cleanNow() {
        submit(new Job() { @Override public String run() throws Exception { return turbo.clean("") + L.s(" app leállítva", " apps stopped"); } });
    }

    boolean seenIntro() { return prefs.getBoolean("intro", false); }
    void setSeenIntro() { prefs.edit().putBoolean("intro", true).apply(); }

    void selfCheck() {
        hold = false;
        start();
        submit(new Job() { @Override public String run() throws Exception {
            if (!engine.ready) throw new RootShell.ShellException(error != null ? error : L.s("Nem sikerült kapcsolódni.", "Could not connect."));
            StringBuilder s = new StringBuilder("CHECK");
            for (String l : SelfCheck.run(engine, turbo, charge, app.getPackageName())) s.append(l).append('\n');
            return s.toString();
        } });
    }

    void pin(final int[] tids) {
        submit(new Job() { @Override public String run() throws Exception { engine.pin(tids); return null; } });
    }
    /** Elmenti az eredményt, és visszaadja az eddigi legjobbat ugyanebből a tesztből (0 = még nem volt). */
    long best(String key, long points) {
        long b = prefs.getLong("best_" + key, 0);
        if (points > b) prefs.edit().putLong("best_" + key, points).apply();
        return b;
    }

    void diagnostics() {
        submit(new Job() { @Override public String run() throws Exception { charge.read(); return "DIAG" + engine.diagnostics() + charge.diagnostics(); } });
    }

    boolean seenWarning() { return prefs.getBoolean("warned", false); }
    void setSeenWarning() { prefs.edit().putBoolean("warned", true).apply(); }

    private Map<String, Engine.Limit> custom() {
        Map<String, Engine.Limit> m = new HashMap<String, Engine.Limit>();
        for (Engine.Domain d : engine.domains)
            if (d.controllable()) m.put(d.id, new Engine.Limit(prefs.getLong("min_" + d.id, d.lo()), prefs.getLong("max_" + d.id, d.hi())));
        return m;
    }

    private void saveProfile(int p) {
        profile = p;
        prefs.edit().putInt("profile", p).putString("boot", engine.bootId).apply();
    }

    private void syncService() {
        boolean on = engine.desired != null || turbo.enabled || turbo.autoRest;
        Intent i = new Intent(app, GuardService.class);
        try { if (on) app.startService(i); else app.stopService(i); }
        catch (IllegalStateException ignored) { /* háttérből nem indítható; a ciklus így is fut, míg az app él */ }
    }
}
