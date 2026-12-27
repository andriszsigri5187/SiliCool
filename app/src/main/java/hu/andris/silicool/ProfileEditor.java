package hu.andris.silicool;

import android.app.AlertDialog;
import android.content.*;
import android.text.InputType;
import android.view.View;
import android.widget.*;
import java.util.*;

/** Fejlesztői szint: a beépített profilok átírása, saját profilok készítése és megosztása. */
final class ProfileEditor {
    private static final int GRAY = 0xFFA4A9B4, WHITE = 0xFFFFFFFF;
    private static final int[] BUILT_IN = {Engine.DAILY, Engine.REST, Engine.MEDIUM, Engine.GAMING};
    private final MainActivity a;
    private final Controller ctl;
    private final LinearLayout box;

    ProfileEditor(MainActivity a, Controller ctl, LinearLayout box) { this.a = a; this.ctl = ctl; this.box = box; show(); }

    private static String title(int p) {
        return p == Engine.DAILY ? L.s("Napi", "Daily") : p == Engine.REST ? L.s("Töltő és Hűvös játék", "Charging and Cool game") : p == Engine.MEDIUM ? L.s("Közepes játék", "Medium game") : L.s("Játék (Erős)", "Game (Strong)");
    }

    private void show() {
        box.removeAllViews();
        box.addView(a.text(L.s("Írd át a beépített profilokat, vagy készíts sajátot. A gyári maximum és a hővédelem itt is megmarad.", "Change the built-in profiles or make your own. The factory maximum and the heat guard still apply."), 14, GRAY, false));
        for (final int p : BUILT_IN) {
            final boolean changed = ctl.engine.over.containsKey(p);
            add(title(p) + (changed ? L.s("  •  átírva", "  •  changed") : ""), changed, new Runnable() { @Override public void run() {
                if (ok()) edit(title(p), null, ctl.engine.profile(p), p);
            } });
        }
        box.addView(a.text(L.s("Saját profilok", "Your profiles"), 15, WHITE, true), a.wide());
        List<Presets.Preset> own = ctl.own();
        if (own.isEmpty()) box.addView(a.text(L.s("Még nincs egy sem.", "None yet."), 13, GRAY, false));
        for (final Presets.Preset x : own) add(x.name, false, new Runnable() { @Override public void run() { menu(x); } });
        add(L.s("+ Új saját profil", "+ New profile"), true, new Runnable() { @Override public void run() {
            if (ok()) edit(L.s("Új profil", "New profile"), "", ctl.engine.profile(Engine.DAILY), -1);
        } });
        add(L.s("Megosztott profil beillesztése", "Paste a shared profile"), false, new Runnable() { @Override public void run() { paste(); } });
    }
    private void add(String s, boolean on, final Runnable r) {
        Button b = a.button(s);
        a.paint(b, on);
        box.addView(b, a.wide());
        b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { r.run(); } });
    }
    private void toast(String s) { Toast.makeText(a, s, Toast.LENGTH_LONG).show(); }
    private boolean ok() {
        if (ctl.engine.ready && ctl.engine.canWrite()) return true;
        toast(L.s("Ehhez működő root-kapcsolat kell", "This needs a working root connection"));
        return false;
    }

    private void menu(final Presets.Preset x) {
        String[] items = {L.s("Bekapcsolás", "Turn on"), L.s("Szerkesztés", "Edit"), L.s("Megosztás", "Share"), L.s("Törlés", "Delete")};
        new AlertDialog.Builder(a).setTitle(x.name).setItems(items, new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
            if (w == 0) { if (ok()) ctl.applyProfile(Engine.CUSTOM, Presets.fit(ctl.engine.domains, stock(), x.values)); }
            else if (w == 1) { if (ok()) edit(x.name, x.name, Presets.fit(ctl.engine.domains, stock(), x.values), -1); }
            else if (w == 2) a.startActivity(Intent.createChooser(new Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT,
                L.s("SiliCool-profil (", "SiliCool profile (") + android.os.Build.MODEL + "): " + x.name + "\n" + Presets.write(x.name, x.values)), L.s("Profil megosztása", "Share profile")));
            else a.dialog(L.s("Törlés", "Delete"), L.s("Törlöd ezt a profilt: ", "Delete this profile: ") + x.name + "?", L.s("Törlés", "Delete"), new Runnable() { @Override public void run() { ctl.saveOwn(x.name, null, null); show(); } });
        } }).show();
    }
    private Map<String, Engine.Limit> stock() { return ctl.engine.profile(Engine.BALANCED); }

    private void paste() {
        if (!ok()) return;
        ClipData c = ((ClipboardManager) a.getSystemService(Context.CLIPBOARD_SERVICE)).getPrimaryClip();
        Presets.Preset p = c == null || c.getItemCount() == 0 ? null : Presets.read(String.valueOf(c.getItemAt(0).coerceToText(a)));
        if (p == null) { toast(L.s("Másold ki előbb a megosztott profilt (SCP1-gyel kezdődik)", "Copy the shared profile first (it starts with SCP1)")); return; }
        toast(L.s("A te telefonod lépéseihez igazítottam, nézd át mentés előtt", "Adjusted to your phone's steps, check it before saving"));
        edit(p.name, p.name.isEmpty() ? L.s("Kapott profil", "Shared profile") : p.name, Presets.fit(ctl.engine.domains, stock(), p.values), -1);
    }

    /** builtIn: a beépített profil száma, vagy -1 sajátnál; ekkor oldName a régi (vagy javasolt) név. */
    private void edit(String title, final String oldName, Map<String, Engine.Limit> v, final int builtIn) {
        LinearLayout l = a.col();
        l.setPadding(a.px(20), a.px(8), a.px(20), a.px(8));
        final EditText name = new EditText(a);
        if (builtIn < 0) {
            name.setHint(L.s("Profil neve", "Profile name"));
            name.setText(oldName);
            name.setSingleLine(true);
            name.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_SENTENCES);
            l.addView(name);
        }
        final Map<Engine.Domain, RangeBar> bars = new LinkedHashMap<Engine.Domain, RangeBar>();
        for (final Engine.Domain d : ctl.engine.domains) {
            if (!d.controllable()) continue;
            final RangeBar b = new RangeBar(a);
            b.setup(d.freqs.length, d.maxFloorIndex());
            Engine.Limit x = Presets.fit(d, v.get(d.id));
            b.set(d.indexOf(x.min), d.indexOf(x.max));
            b.setContentDescription(d.title);
            l.addView(a.text(d.title, 14, Theme.accent(), true), a.wide());
            final TextView t = a.text("", 14, WHITE, false);
            b.listener = new RangeBar.OnChange() { @Override public void changed() { t.setText(MainActivity.ghz(d, d.freqs[b.lo]) + " – " + MainActivity.ghz(d, d.freqs[b.hi])); } };
            b.listener.changed();
            l.addView(t);
            l.addView(b);
            bars.put(d, b);
        }
        l.addView(a.text(L.s("A megemelt minimum (bal pötty) mindig melegít, akkor is, ha épp nem csinál semmit a telefon.", "A raised minimum (left dot) always adds heat, even when the phone is idle."), 13, GRAY, false), a.wide());
        ScrollView sv = new ScrollView(a);
        sv.addView(l);
        AlertDialog.Builder q = new AlertDialog.Builder(a).setTitle(title).setView(sv).setNegativeButton(L.s("Mégse", "Cancel"), null)
            .setPositiveButton(L.s("Mentés", "Save"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface g, int w) {
                Map<String, Engine.Limit> m = new LinkedHashMap<String, Engine.Limit>();
                for (Map.Entry<Engine.Domain, RangeBar> e : bars.entrySet()) m.put(e.getKey().id, new Engine.Limit(e.getKey().freqs[e.getValue().lo], e.getKey().freqs[e.getValue().hi]));
                if (builtIn >= 0) ctl.setOver(builtIn, m);
                else {
                    String n = Presets.name(name.getText().toString());
                    ctl.saveOwn(oldName, n.isEmpty() ? L.s("Névtelen", "Unnamed") : n, m);
                }
                toast(L.s("Mentve", "Saved"));
                show();
            } });
        if (builtIn >= 0 && ctl.engine.over.containsKey(builtIn)) q.setNeutralButton(L.s("Eredeti vissza", "Reset"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface g, int w) { ctl.setOver(builtIn, null); show(); } });
        AlertDialog dlg = q.create();
        dlg.setCanceledOnTouchOutside(false); // félrekoppintás ne dobja el a beállítást
        dlg.show();
    }
}
