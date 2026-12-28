package hu.andris.silicool;

import android.content.*;
import android.content.pm.*;
import android.graphics.drawable.GradientDrawable;
import android.view.*;
import android.widget.*;
import java.util.*;

/** Az Eszközök fül alján a kiválasztott többi app (korábban az oldalsávban volt). */
final class OtherApps {
    private static final String KEY = "drawer";
    private static final int WHITE = 0xFFFFFFFF;
    /** A beépített eszközök korábbi, különálló változatai: ne szerepeljenek kétszer. */
    private static final List<String> BUILT_IN = Arrays.asList("hu.sajat.torch", "hu.sajat.hoto", "hu.sajat.osb");

    private final MainActivity a;
    private final LinearLayout list;

    OtherApps(MainActivity act, LinearLayout parent) {
        a = act;
        parent.addView(a.label(L.s3("Más appok", "Other apps", "Otras apps")));
        parent.addView(list = a.col());
        Ui4.row(a, parent, R.drawable.i4_side, L.s3("Appok kiválasztása", "Choose apps", "Elegir apps"), L.s3("Melyik appjaid legyenek itt", "Which of your apps appear here", "Qué apps aparecen aquí"), new Runnable() { @Override public void run() { choose(); } });
        fill();
    }

    private void fill() {
        list.removeAllViews();
        PackageManager pm = a.getPackageManager();
        Set<String> sel = prefs().getStringSet(KEY, new HashSet<String>());
        for (Map.Entry<String, String> e : installed().entrySet()) {
            final String p = pkg(e.getKey());
            if (!sel.contains(p) || BUILT_IN.contains(p)) continue;
            android.graphics.drawable.Drawable d;
            try { d = pm.getApplicationIcon(p); } catch (PackageManager.NameNotFoundException x) { continue; }
            item(d, e.getValue(), new Runnable() { @Override public void run() { start(a.getPackageManager().getLaunchIntentForPackage(p)); } });
        }
    }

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

    private SharedPreferences prefs() { return a.getSharedPreferences("cc", 0); }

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

    private void start(Intent i) {
        try {
            if (i == null) throw new ActivityNotFoundException();
            a.startActivity(i);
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
                new android.app.AlertDialog.Builder(a).setTitle(L.s("Mely appok legyenek itt?", "Which apps should be here?"))
                    .setMultiChoiceItems(names, on, new DialogInterface.OnMultiChoiceClickListener() { @Override public void onClick(DialogInterface d, int w, boolean c) { if (c) sel.add(pk[w]); else sel.remove(pk[w]); } })
                    .setNegativeButton(L.s("Mégse", "Cancel"), null)
                    .setPositiveButton(L.s("Mentés", "Save"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
                        prefs().edit().putStringSet(KEY, sel).apply();
                        fill();
                    } }).show();
            } });
        } }.start();
    }
}
