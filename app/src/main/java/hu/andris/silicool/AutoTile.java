package hu.andris.silicool;

import android.content.Intent;
import android.os.Handler;
import android.service.quicksettings.Tile;
import android.service.quicksettings.TileService;

/** Gyorsgomb a lehúzható sávban; hogy mit csinál, az appban választható. */
public final class AutoTile extends TileService {
    static final int AUTO = 0, PROFILE = 1, CLEAN = 2, HZ = 3, OPEN = 4;
    static String[] names() {
        return new String[]{L.s("Automata ki/be", "Auto mode on/off"), L.s("Profil léptetése", "Next profile"), L.s("Háttértakarítás", "Background cleanup"),
            L.s("60 Hz ki/be", "60 Hz on/off"), L.s("App megnyitása", "Open the app")};
    }
    private static final int[] CYCLE = {Engine.DAILY, Engine.REST, Engine.GAMING, Engine.BALANCED};

    private int action() { return Math.max(0, Math.min(OPEN, getSharedPreferences("cc", 0).getInt("tile", AUTO))); }

    private long cleaned;
    private final Handler h = new Handler();
    private boolean listening;

    /** Amíg a sáv nyitva van, a valódi állapotot követi. */
    private final Runnable follow = new Runnable() { @Override public void run() {
        show();
        if (listening) h.postDelayed(this, 700);
    } };

    @Override public void onStartListening() {
        listening = true;
        Controller c = Controller.get(this);
        if (c.turbo.autoRest && !c.shizuku && !c.engine.ready && !c.connecting && c.error == null) c.start();
        h.removeCallbacks(follow);
        follow.run();
    }
    @Override public void onStopListening() { listening = false; h.removeCallbacks(follow); }

    @Override public void onClick() {
        Controller c = Controller.get(this);
        int a = action();
        if (!c.seenIntro() || !c.hasAccess() || a == OPEN || (c.shizuku && a <= PROFILE) || (a == CLEAN && c.turbo.kill.isEmpty())) { // beállítás, root vagy lista kell hozzá
            startActivityAndCollapse(new Intent(this, MainActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            return;
        }
        if (c.connecting) return;
        boolean on = !c.turbo.autoRest;
        if (!c.engine.ready) c.start();
        if (a == AUTO) c.setAuto(on);
        else if (a == CLEAN) { c.cleanNow(); cleaned = android.os.SystemClock.elapsedRealtime(); }
        else if (a == HZ) c.setHz(c.hz() == 60 ? 0 : 60);
        else {
            int i = 0;
            while (i < CYCLE.length && CYCLE[i] != c.profile) i++;
            int next = CYCLE[(i + 1) % CYCLE.length];
            if (i == CYCLE.length) next = CYCLE[0];
            if (next == Engine.GAMING && !c.seenWarning()) next = Engine.BALANCED; // a melegítős profilt előbb az appban kell elfogadni
            c.applyProfile(next, null);
        }
        show();
    }

    private void show() {
        Tile t = getQsTile();
        if (t == null) return;
        Controller c = Controller.get(this);
        int a = action();
        boolean live = c.error == null, on = live && (a == AUTO ? c.turbo.autoRest : a == PROFILE ? c.profile != Engine.BALANCED : a == HZ && c.hz() == 60);
        t.setState(on ? Tile.STATE_ACTIVE : Tile.STATE_INACTIVE);
        t.setLabel("SiliCool");
        t.setSubtitle(a == OPEN ? L.s("Megnyitás", "Open") : c.shizuku && a <= PROFILE ? L.s("Root szükséges", "Root required") : c.error != null ? L.s("Nincs kapcsolat", "Not connected") : c.connecting ? L.s("Kapcsolódás…", "Connecting…")
            : a == PROFILE ? MainActivity.name(c.profile)
            : a == CLEAN ? (c.turbo.kill.isEmpty() ? L.s("Válassz appokat", "Select apps") : cleaned > 0 && android.os.SystemClock.elapsedRealtime() - cleaned < 3000 ? L.s("Takarítás…", "Cleaning…") : L.s("Takarítás", "Clean up"))
            : a == HZ ? (on ? "60 Hz" : L.s("Gyári Hz", "Stock Hz"))
            : !on ? L.s("Automata: KI", "Auto: OFF") : L.s("Automata: BE", "Auto: ON"));
        t.updateTile();
    }
}
