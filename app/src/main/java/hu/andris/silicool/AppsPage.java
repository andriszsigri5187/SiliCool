package hu.andris.silicool;

import android.app.AlertDialog;
import android.content.*;
import android.content.pm.*;
import android.view.View;
import android.view.inputmethod.*;
import android.widget.*;
import java.util.*;

/** Appok letiltása és háttérfutásuk korlátozása. Csak azt vonja vissza, amit itt állítottál be. */
public final class AppsPage extends ToolPage {
    private static final String OFF = "toolOff", BG = "toolBg"; // elemek: csomagnév + sortörés + név
    private TextView info;
    private LinearLayout box;

    @Override String title() { return L.s("Appkezelő", "App control"); }
    @Override String subtitle() { return L.s("Root vagy Shizuku", "Root or Shizuku"); }
    @Override int icon() { return R.drawable.tool_apps; }
    private SharedPreferences prefs() { return getSharedPreferences("cc", 0); }

    @Override void fill() {
        card(root).addView(info = text(L.s("Kapcsolódás…", "Connecting…"), 14, GRAY, false));
        root.addView(box = col());
        show();
        go(new Work<Integer>() { @Override public Integer run(RootShell sh) throws Exception { sh.open(); return sh.uid; } },
            new Done<Integer>() { @Override public void got(Integer uid) { info.setText(uid == 0 ? L.s("Kapcsolódva: Root", "Connected: Root") : L.s("Kapcsolódva: Shizuku", "Connected: Shizuku")); info.setTextColor(GOOD); } },
            new Done<String>() { @Override public void got(String e) { info.setText(e); info.setTextColor(WARN); } });
    }

    private void show() {
        box.removeAllViews();
        section(OFF, L.s("Letiltott appok", "Disabled apps"), L.s("A letiltott app eltűnik és nem fut, de az adatai megmaradnak. Bármikor visszakapcsolhatod.", "A disabled app disappears and does not run, but its data stays. You can turn it back on any time."), L.s("App letiltása", "Disable an app"));
        section(BG, L.s("Háttérben korlátozott appok", "Apps limited in the background"), L.s("Csak akkor dolgozik, amikor megnyitod. Üzenetküldőnél, ébresztőnél és a Termuxnál ne használd, mert késhetnek az értesítések.", "It works only while you have it open. Do not use it for messengers, alarms or Termux, their notifications may be late."), L.s("Háttérfutás korlátozása", "Limit background use"));
        if (!get(OFF).isEmpty() || !get(BG).isEmpty()) {
            add(box, L.s("Minden visszaállítása", "Restore everything"), false, new Runnable() { @Override public void run() { restoreAll(); } });
            box.addView(text(L.s("Mielőtt törlöd a SiliCoolt, állíts vissza mindent, mert ezek a beállítások a telefonban maradnak.", "Restore everything before you uninstall SiliCool, because these settings stay on the phone."), 13, GRAY, false), wide());
        }
    }
    private void section(final String key, String title, String about, String button) {
        box.addView(label(title));
        LinearLayout k = card(box);
        k.addView(text(about, 13, GRAY, false));
        for (final String s : get(key)) add(k, name(s) + "   ↺", false, new Runnable() { @Override public void run() { set(key, s, false); } });
        add(k, button, true, new Runnable() { @Override public void run() { choose(key); } });
    }
    private TreeSet<String> get(String key) { return new TreeSet<String>(prefs().getStringSet(key, new HashSet<String>())); }
    private static String pkg(String s) { return s.substring(0, s.indexOf('\n')); }
    private static String name(String s) { return s.substring(s.indexOf('\n') + 1); }

    /** Ami most szerepet tölt be a telefonon: launcher, tárcsázó, SMS, billentyűzet. */
    private Set<String> inUse() {
        Set<String> r = new HashSet<String>();
        for (ResolveInfo i : getPackageManager().queryIntentActivities(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME), 0)) r.add(i.activityInfo.packageName);
        for (InputMethodInfo i : ((InputMethodManager) getSystemService(INPUT_METHOD_SERVICE)).getEnabledInputMethodList()) r.add(i.getPackageName());
        r.add(String.valueOf(((android.telecom.TelecomManager) getSystemService(TELECOM_SERVICE)).getDefaultDialerPackage()));
        r.add(String.valueOf(android.provider.Telephony.Sms.getDefaultSmsPackage(this)));
        return r;
    }

    private void choose(final String key) {
        busy = true;
        go(new Work<TreeMap<String, String>>() { @Override public TreeMap<String, String> run(RootShell sh) {
            TreeMap<String, String> m = new TreeMap<String, String>();
            Set<String> used = inUse(), done = new HashSet<String>();
            for (String s : get(key)) done.add(pkg(s));
            PackageManager pm = getPackageManager();
            for (ResolveInfo r : pm.queryIntentActivities(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER), 0)) {
                String p = r.activityInfo.packageName, n = r.activityInfo.applicationInfo.loadLabel(pm).toString().replace('\n', ' ');
                if (!done.contains(p) && !AppTools.locked(p, used)) m.put(n.toLowerCase(L.loc()) + "\n" + p, p + "\n" + n);
            }
            return m;
        } }, new Done<TreeMap<String, String>>() { @Override public void got(TreeMap<String, String> m) {
            busy = false;
            final String[] v = m.values().toArray(new String[0]);
            String[] n = new String[v.length];
            for (int i = 0; i < v.length; i++) n[i] = name(v[i]);
            new AlertDialog.Builder(AppsPage.this).setTitle(key.equals(OFF) ? L.s("Melyiket tiltod le?", "Which one to disable?") : L.s("Melyiket korlátozod?", "Which one to limit?"))
                .setItems(n, new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
                    final String s = v[w];
                    if (key.equals(BG)) { set(key, s, true); return; }
                    dialog(name(s), L.s("Letiltod? Eltűnik a kezdőképernyőről, és nem küld értesítést, amíg vissza nem kapcsolod. Az adatai megmaradnak.\n\n", "Disable it? It disappears from the home screen and sends no notifications until you turn it back on. Its data stays.\n\n") + pkg(s), L.s("Letiltom", "Disable"), new Runnable() { @Override public void run() { set(key, s, true); } });
                } }).setNegativeButton(L.s("Mégse", "Cancel"), null).show();
        } }, new Done<String>() { @Override public void got(String e) { busy = false; toast(e); } });
    }

    private static String command(String key, String p, boolean on) { return key.equals(OFF) ? AppTools.disable(p, on) : AppTools.background(p, on); }
    private void store(String key, String item, boolean on) {
        Set<String> s = new HashSet<String>(get(key));
        if (on) s.add(item); else s.remove(item);
        prefs().edit().putStringSet(key, s).commit();
    }
    private void set(final String key, final String item, final boolean on) {
        busy = true;
        go(new Work<List<String>>() { @Override public List<String> run(RootShell sh) throws Exception { return sh.run(command(key, pkg(item), on), 20000); } },
            new Done<List<String>>() { @Override public void got(List<String> r) {
                busy = false;
                boolean ok = AppTools.done(r, on);
                if (ok) store(key, item, on);
                show();
                if (ok) toast(name(item) + ": " + (on ? L.s("beállítva és ellenőrizve", "set and verified") : L.s("visszaállítva", "restored")));
                else tell(L.s("A rendszer nem engedte", "The system did not allow it"), name(item) + "\n\n" + AppTools.reason(r));
            } }, new Done<String>() { @Override public void got(String e) { busy = false; tell(L.s("Nem sikerült", "It did not work"), e); } });
    }
    private void restoreAll() {
        dialog(L.s("Visszaállítás", "Restore"), L.s("Visszakapcsolod az összes itt letiltott és korlátozott appot?", "Turn all apps disabled or limited here back on?"), L.s("Visszaállítás", "Restore"), new Runnable() { @Override public void run() {
            busy = true;
            go(new Work<String>() { @Override public String run(RootShell sh) throws Exception {
                StringBuilder bad = new StringBuilder();
                for (String key : new String[]{OFF, BG}) for (String s : get(key)) if (AppTools.done(sh.run(command(key, pkg(s), false), 20000), false)) store(key, s, false); else bad.append("•  ").append(name(s)).append('\n');
                return bad.toString();
            } }, new Done<String>() { @Override public void got(String bad) { busy = false; show(); if (bad.isEmpty()) toast(L.s("Minden visszaállítva", "Everything restored")); else tell(L.s("Ezeket nem sikerült", "These did not work"), bad); } },
            new Done<String>() { @Override public void got(String e) { busy = false; show(); tell(L.s("Nem sikerült", "It did not work"), e); } });
        } });
    }
}
