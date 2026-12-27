package hu.andris.silicool;

import android.content.*;
import android.content.pm.*;
import android.graphics.drawable.GradientDrawable;
import android.view.*;
import android.widget.*;
import java.util.*;

/** Bal oldalról becsúszó oszlop: felül a beépített eszközök, alattuk a kiválasztott appok. Alapból rejtve van. */
final class Drawer {
    private static final String KEY = "drawer";
    private static final int WHITE = 0xFFFFFFFF, GRAY = 0xFFA4A9B4;
    /** A beépített eszközök korábbi, különálló változatai: ne szerepeljenek kétszer. */
    private static final List<String> BUILT_IN = Arrays.asList("hu.sajat.torch", "hu.sajat.hoto", "hu.sajat.osb");

    private final MainActivity a;
    private final View scrim;
    private final LinearLayout panel, list;
    private final int width;
    private boolean open;

    Drawer(MainActivity act, FrameLayout frame) {
        a = act;
        width = a.px(272);
        scrim = new View(a);
        scrim.setBackgroundColor(0x99000000);
        scrim.setVisibility(View.GONE);
        scrim.setContentDescription(L.s("Oldalsáv bezárása", "Close side panel"));
        scrim.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { close(); } });
        frame.addView(scrim, new FrameLayout.LayoutParams(-1, -1));

        panel = a.col();
        panel.setClickable(true); // a mögötte lévő tartalom ne kapjon érintést
        panel.setPadding(a.px(14), a.px(18), a.px(14), a.px(14));
        GradientDrawable g = new GradientDrawable();
        g.setColor(Theme.gray ? 0xFF23262F : 0xFF121215);
        float r = a.px(28);
        g.setCornerRadii(new float[]{0, 0, r, r, r, r, 0, 0});
        g.setStroke(a.px(1), (Theme.accent() & 0x00FFFFFF) | 0x66000000);
        panel.setBackground(g);
        panel.setVisibility(View.GONE);
        frame.addView(panel, new FrameLayout.LayoutParams(width, -1, Gravity.START));

        LinearLayout top = a.row(panel);
        top.setGravity(Gravity.CENTER_VERTICAL);
        top.addView(a.text(L.s("Eszközök", "Tools"), 20, WHITE, true), new LinearLayout.LayoutParams(0, -2, 1));
        Button x = a.button("✕");
        x.setContentDescription(L.s("Bezárás", "Close"));
        x.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { close(); } });
        top.addView(x, new LinearLayout.LayoutParams(a.px(44), a.px(44)));

        ScrollView sv = new ScrollView(a);
        sv.addView(list = a.col());
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, 0, 1);
        lp.topMargin = a.px(10);
        panel.addView(sv, lp);
        Button edit = a.button(L.s("Más appok hozzáadása", "Add other apps"));
        edit.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { choose(); } });
        panel.addView(edit, a.wide());
    }

    private SharedPreferences prefs() { return a.getSharedPreferences("cc", 0); }

    /** Név szerint rendezve: címke + sortörés + csomagnév. */
    private TreeMap<String, String> installed() {
        TreeMap<String, String> m = new TreeMap<String, String>();
        PackageManager pm = a.getPackageManager();
        for (ResolveInfo r : pm.queryIntentActivities(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER), 0)) {
            String p = r.activityInfo.packageName, n = r.loadLabel(pm).toString();
            if (!p.equals(a.getPackageName())) m.put(n.toLowerCase(L.loc()) + "\n" + p, n);
        }
        return m;
    }
    private static String pkg(String key) { return key.substring(key.lastIndexOf('\n') + 1); }

    boolean isOpen() { return open; }

    void open() {
        if (open) return;
        open = true;
        fill();
        scrim.setAlpha(0);
        scrim.setVisibility(View.VISIBLE);
        scrim.animate().alpha(1).setDuration(200).withEndAction(null);
        panel.setTranslationX(-width);
        panel.setVisibility(View.VISIBLE);
        panel.animate().translationX(0).setDuration(220).withEndAction(null);
    }

    void close() {
        if (!open) return;
        open = false;
        scrim.animate().alpha(0).setDuration(180).withEndAction(new Runnable() { @Override public void run() { if (!open) scrim.setVisibility(View.GONE); } });
        panel.animate().translationX(-width).setDuration(180).withEndAction(new Runnable() { @Override public void run() { if (!open) panel.setVisibility(View.GONE); } });
    }

    private void fill() {
        TreeMap<String, String> all = installed();
        Set<String> sel = prefs().getStringSet(KEY, null);
        sel = sel == null ? new HashSet<String>() : new HashSet<String>(sel);
        if (!prefs().getBoolean("drawerTools", false)) {
            sel.removeAll(BUILT_IN);
            prefs().edit().putStringSet(KEY, sel).putBoolean("drawerTools", true).apply();
        }
        list.removeAllViews();
        PackageManager pm = a.getPackageManager();
        item(a.getDrawable(R.drawable.icon), L.s3("Visszajelzés", "Feedback", "Comentarios"), new Runnable() { @Override public void run() { start(new Intent(a, FeedbackPage.class).putExtra("device", a.deviceInfo())); } });
        own(R.drawable.tool_torch, "Torch Level", "hu.sajat.torch.MainActivity");
        own(R.drawable.tool_charge, "Töltés Hő", "hu.sajat.hoto.MainActivity");
        own(R.drawable.icon, "DSU Váltó", "hu.sajat.osb.MainActivity");
        own(R.drawable.tool_stats, L.s("Játékstatisztika", "Game statistics") + "  ·  Pro", "hu.andris.silicool.pro.MainActivity");
        item(a.getDrawable(R.drawable.tool_monitor), "Monitor", new Runnable() { @Override public void run() { start(new Intent(a, MonitorPage.class)); } });
        int lv = Controller.get(a).level();
        if (lv >= Pass.BETA) item(a.getDrawable(R.drawable.tool_apps), L.s("Appkezelő", "App control"), new Runnable() { @Override public void run() { start(new Intent(a, AppsPage.class)); } });
        if (lv >= Pass.DEV) item(a.getDrawable(R.drawable.tool_modules), L.s("Modulok", "Modules"), new Runnable() { @Override public void run() { start(new Intent(a, ModulesPage.class)); } });
        boolean first = true;
        for (Map.Entry<String, String> e : all.entrySet()) {
            final String p = pkg(e.getKey());
            if (!sel.contains(p)) continue;
            android.graphics.drawable.Drawable d;
            try { d = pm.getApplicationIcon(p); } catch (PackageManager.NameNotFoundException x) { continue; }
            if (first) list.addView(a.label(L.s("Más appok", "Other apps")));
            first = false;
            item(d, e.getValue(), new Runnable() { @Override public void run() { start(a.getPackageManager().getLaunchIntentForPackage(p)); } });
        }
    }

    private void item(android.graphics.drawable.Drawable icon, String name, final Runnable tap) {
        LinearLayout r = a.row(list);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(a.px(10), a.px(9), a.px(10), a.px(9));
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(a.px(18));
        g.setColor(0x14FFFFFF);
        r.setBackground(g);
        ImageView i = new ImageView(a);
        i.setImageDrawable(icon);
        r.addView(i, new LinearLayout.LayoutParams(a.px(40), a.px(40)));
        TextView t = a.text(name, 16, WHITE, false);
        t.setPadding(a.px(14), 0, 0, 0);
        r.addView(t);
        r.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tap.run(); } });
    }

    /** Beépített app: az eredeti programkód, külön feladatban, ahogy önálló appként is futott. */
    private void own(int icon, String name, final String cls) {
        item(a.getDrawable(icon), name, new Runnable() { @Override public void run() { start(new Intent().setClassName(a, cls).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)); } });
    }

    private void start(Intent i) {
        try {
            if (i == null) throw new ActivityNotFoundException();
            a.startActivity(i);
            close();
        } catch (ActivityNotFoundException e) { Toast.makeText(a, L.s("Nem tudtam megnyitni", "Could not open it"), Toast.LENGTH_LONG).show(); }
    }

    private void choose() {
        new Thread("drawer") { @Override public void run() {
            final TreeMap<String, String> all = installed();
            a.runOnUiThread(new Runnable() { @Override public void run() {
                if (a.isFinishing()) return;
                final String[] pk = new String[all.size()];
                String[] names = new String[pk.length];
                boolean[] on = new boolean[pk.length];
                final Set<String> old = prefs().getStringSet(KEY, new HashSet<String>()), sel = new HashSet<String>();
                int i = 0;
                for (Map.Entry<String, String> e : all.entrySet()) {
                    pk[i] = pkg(e.getKey());
                    names[i] = e.getValue();
                    if (on[i] = old.contains(pk[i])) sel.add(pk[i]);
                    i++;
                }
                new android.app.AlertDialog.Builder(a).setTitle(L.s("Mi legyen az oldalsávban?", "What should the side panel show?"))
                    .setMultiChoiceItems(names, on, new DialogInterface.OnMultiChoiceClickListener() { @Override public void onClick(DialogInterface d, int w, boolean c) { if (c) sel.add(pk[w]); else sel.remove(pk[w]); } })
                    .setNegativeButton(L.s("Mégse", "Cancel"), null)
                    .setPositiveButton(L.s("Mentés", "Save"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
                        prefs().edit().putStringSet(KEY, sel).apply();
                        if (open) fill();
                    } }).show();
            } });
        } }.start();
    }
}
