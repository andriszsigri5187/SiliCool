package hu.andris.silicool;

import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.widget.*;
import java.text.SimpleDateFormat;
import java.util.*;

/** Monitor: rendszerállapot egy helyen. Csak olvas; semmit nem állít át. Mindenkinek ingyenes. */
public final class MonitorPage extends ToolPage {
    private static final long PERIOD = 3000;

    /** A háttérszálról érkező nyers adat. */
    private static final class Raw {
        final int uid;
        final List<String> lines;
        Raw(int uid, List<String> lines) { this.uid = uid; this.lines = lines; }
    }

    private LinearLayout cards;
    private TextView info;
    private boolean pending; // előző lekérés még fut: ne torlódjon sor
    private final Handler h = new Handler(Looper.getMainLooper());
    private final Runnable tick = new Runnable() { @Override public void run() { load(); h.postDelayed(this, PERIOD); } };

    @Override String title() { return "Monitor"; }
    @Override String subtitle() { return L.s("Csak olvas, semmit nem állít át", "Read-only, changes nothing"); }
    @Override int icon() { return R.drawable.tool_monitor; }

    @Override void fill() {
        card(root).addView(info = text(L.s("Betöltés…", "Loading…"), 13, GRAY, false));
        root.addView(cards = col());
        add(root, L.s("Frissítés most", "Refresh now"), false, new Runnable() { @Override public void run() { load(); } });
        charge = add(root, chargeLabel(), false, new Runnable() { @Override public void run() { toggleCharge(); } });
        card(root).addView(chipInfo = text("", 13, GRAY, false));
        add(root, L.s("Élő frissítés beállítása", "Live updates setting"), false, new Runnable() { @Override public void run() { openChipSettings(); } });
        card(root).addView(text(L.s("Töltés közben a töltési sebességet mutatja az értesítési sávban, Xiaomin az Islandon is. Nem töltéskor nincs jel a sávban, csak egy csendes sor marad a lehúzható sávban. Root nem kell, csak olvas.",
            "While charging, it shows the charging speed in the status bar, and on Xiaomi in the Island too. When not charging, the status bar shows nothing; only a quiet line stays in the shade. No root needed; it only reads."), 13, GRAY, false));
    }

    private Button charge;
    private TextView chipInfo;

    private void updateChip() {
        chipInfo.setText("Chip: " + ChargeService.chipStatus(this));
    }

    /** Megnyitja az app "élő frissítés" beállítását. Ha a telefonon nincs ilyen képernyő, csak jelez. */
    private void openChipSettings() {
        try {
            String action = (String) android.provider.Settings.class.getField("ACTION_APP_NOTIFICATION_PROMOTION_SETTINGS").get(null);
            String extra = (String) android.provider.Settings.class.getField("EXTRA_APP_PACKAGE").get(null);
            startActivity(new Intent(action).putExtra(extra, getPackageName()));
        } catch (Exception e) {
            toast(L.s("Ezen a telefonon nincs ilyen beállítás.", "This phone has no such setting."));
        }
    }

    private boolean chargeOn() { return getSharedPreferences("cc", 0).getBoolean(ChargeService.PREF, false); }

    private String chargeLabel() {
        return L.s("Töltés-figyelő: ", "Charge monitor: ") + (chargeOn() ? L.s("BE", "ON") : L.s("KI", "OFF"));
    }

    private void toggleCharge() {
        ChargeService.set(this, !chargeOn());
        charge.setText(chargeLabel());
    }

    @Override protected void onResume() {
        super.onResume();
        h.removeCallbacks(tick);
        h.post(tick);
    }

    @Override protected void onPause() {
        h.removeCallbacks(tick);
        super.onPause();
    }

    private void load() {
        updateChip();
        if (pending) return;
        pending = true;
        go(new Work<Raw>() { @Override public Raw run(RootShell sh) throws Exception {
            sh.open();
            return new Raw(sh.uid, sh.run(Monitor.script()));
        } }, new Done<Raw>() { @Override public void got(Raw r) {
            pending = false;
            show(Monitor.parse(r.lines, r.uid));
            info.setText(L.s("Frissítve: ", "Updated: ") + new SimpleDateFormat("HH:mm:ss", Locale.US).format(new Date()));
            info.setTextColor(GOOD);
        } }, new Done<String>() { @Override public void got(String e) {
            pending = false;
            info.setText(e);
            info.setTextColor(WARN);
        } });
    }

    private void show(List<Monitor.Section> all) {
        cards.removeAllViews();
        for (Monitor.Section s : all) {
            LinearLayout k = card(cards);
            k.addView(text(s.title, 16, WHITE, true));
            for (String row : s.rows) k.addView(text(row, 13, GRAY, false));
        }
    }

    @Override protected void onDestroy() {
        h.removeCallbacks(tick);
        super.onDestroy();
    }
}
