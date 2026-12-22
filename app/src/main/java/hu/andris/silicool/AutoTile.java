package hu.andris.silicool;

import android.content.Intent;
import android.os.Handler;
import android.service.quicksettings.Tile;
import android.service.quicksettings.TileService;

/** Gyorsgomb a lehúzható sávban: az Automata ki- és bekapcsolása. */
public final class AutoTile extends TileService {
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
        if (!c.seenIntro() || !c.hasAccess() || c.shizuku) { // beállítás vagy root kell hozzá: nyissuk meg az appot
            startActivityAndCollapse(new Intent(this, MainActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
            return;
        }
        if (c.connecting) return;
        boolean on = !c.turbo.autoRest;
        if (!c.engine.ready) c.start();
        c.setAuto(on);
        show();
    }

    private void show() {
        Tile t = getQsTile();
        if (t == null) return;
        Controller c = Controller.get(this);
        boolean on = c.turbo.autoRest && c.error == null;
        t.setState(on ? Tile.STATE_ACTIVE : Tile.STATE_INACTIVE);
        t.setLabel("SiliCool");
        t.setSubtitle(c.shizuku ? L.s("Root szükséges", "Root required") : c.error != null ? L.s("Nincs kapcsolat", "Not connected") : c.connecting ? L.s("Kapcsolódás…", "Connecting…")
            : !on ? L.s("Automata: KI", "Auto: OFF") : L.s("Automata: BE", "Auto: ON"));
        t.updateTile();
    }
}
