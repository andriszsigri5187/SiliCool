package hu.andris.silicool;

import android.app.AlertDialog;
import android.content.*;
import android.net.Uri;
import org.json.JSONObject;
import android.view.View;
import android.widget.*;
import java.io.*;
import java.util.*;

/** Magisk modulok kezelése és telepítése ZIP-ből. */
public final class ModulesPage extends ToolPage {
    private static final long MAX = 300L << 20;
    private TextView info;
    private LinearLayout list, tools;
    private List<Modules.Module> mods = new ArrayList<Modules.Module>();
    private boolean changed;
    private List<String[]> backups = new ArrayList<String[]>();

    @Override String title() { return L.s("Modulok", "Modules"); }
    @Override String subtitle() { return "Magisk / KernelSU"; }
    @Override int icon() { return R.drawable.tool_modules; }

    @Override void fill() {
        card(root).addView(info = text(L.s("Betöltés…", "Loading…"), 14, GRAY, false));
        root.addView(tools = col());
        root.addView(list = col());
        load();
    }

    /** Modulokhoz csak valódi root kell: a Shizuku (ADB-jog) nem éri el a modulok mappáját. Minden modulművelet ezt hívja. */
    private static void needRoot(RootShell sh) throws Exception {
        sh.open();
        if (sh.uid != 0) throw new IOException(L.s("🔒 Root szükséges. A modulok a rendszer zárt részében vannak, oda a Shizuku nem fér hozzá.", "🔒 Root required. Modules live in a protected part of the system that Shizuku cannot reach."));
    }
    private void load() {
        go(new Work<Object[]>() { @Override public Object[] run(RootShell sh) throws Exception {
            needRoot(sh);
            List<Modules.Module> m = Modules.parse(sh.run(Modules.list()));
            return new Object[]{m, Modules.parseBackups(sh.run(Modules.backups()))};
        } }, new Done<Object[]>() { @Override public void got(Object[] r) { mods = (List<Modules.Module>) r[0]; backups = (List<String[]>) r[1]; show(); } },
        new Done<String>() { @Override public void got(String e) { info.setText(e); info.setTextColor(WARN); tools.removeAllViews(); list.removeAllViews(); } });
    }

    private void show() {
        boolean wait = changed;
        for (Modules.Module m : mods) wait |= m.pending || m.removing;
        info.setText(wait ? L.s("A változások újraindítás után lépnek életbe.", "Changes take effect after a restart.") : mods.size() + L.s(" modul van telepítve.", " modules installed."));
        info.setTextColor(wait ? WARN : GOOD);
        tools.removeAllViews();
        add(tools, L.s("Modul telepítése ZIP-ből", "Install a module from ZIP"), true, new Runnable() { @Override public void run() { pick(); } });
        if (wait) add(tools, L.s("Telefon újraindítása", "Restart the phone"), false, new Runnable() { @Override public void run() {
            dialog(L.s("Újraindítás", "Restart"), L.s("Újraindítod most a telefont?", "Restart the phone now?"), L.s("Újraindítás", "Restart"), new Runnable() { @Override public void run() { cmd("svc power reboot || reboot", null); } });
        } });
        tools.addView(text(L.s3("Ha egy modul miatt nem indul el a telefon: tartsd nyomva a hangerő le gombot indulás közben. A csökkentett módban a root-kezelő (Magisk vagy KernelSU) kikapcsolja az összes modult.",
            "If a module stops the phone from starting: hold the volume down button while it boots. In safe mode the root manager (Magisk or KernelSU) turns all modules off.", "Si un módulo impide que el teléfono arranque, mantén pulsado el botón de bajar volumen durante el inicio. En modo seguro, el gestor de root (Magisk o KernelSU) desactiva todos los módulos."), 13, GRAY, false), wide());
        list.removeAllViews();
        for (final Modules.Module m : mods) {
            LinearLayout k = card(list);
            k.addView(text(m.title(), 16, m.off || m.removing ? GRAY : WHITE, true));
            k.addView(text((m.version + (m.author.isEmpty() ? "" : "  ·  " + m.author)).trim(), 13, GRAY, false));
            String s = m.removing ? L.s("Újraindításkor törlődik", "Removed at the next restart") : m.pending ? L.s("Újraindítás után él", "Active after a restart") : m.off ? L.s("Kikapcsolva", "Off") : L.s("Bekapcsolva", "On");
            k.addView(text(s, 13, m.removing || m.pending ? WARN : m.off ? GRAY : GOOD, false));
            if (!m.off && Modules.conflicts(m)) k.addView(text(L.s("⚠ A neve alapján ütközhet a SiliCool profiljaival", "⚠ Judging by its name, it may conflict with SiliCool's profiles"), 13, WARN, false));
            k.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { menu(m); } });
        }
        boolean header = false;
        for (final String[] b : backups) {
            boolean present = false;
            for (Modules.Module m : mods) if (m.id.equals(b[0]) && !m.removing) present = true;
            if (present) continue;
            if (!header) { list.addView(text(L.s("Visszaállítható modulok", "Restorable modules"), 13, GRAY, true)); header = true; }
            LinearLayout k = card(list);
            k.addView(text(b[1].isEmpty() ? b[0] : b[1], 16, WHITE, true));
            k.addView(text(L.s("Mentett másolat, törlés után is megvan", "Saved copy, kept after removal"), 13, GRAY, false));
            k.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
                dialog(L.s("Visszaállítás", "Restore"), L.s("Visszaállítod ezt a modult a mentett másolatból? Újraindítás után él.\n\n", "Restore this module from the saved copy? It takes effect after a restart.\n\n") + b[0], L.s("Visszaállítás", "Restore"), new Runnable() { @Override public void run() {
                    cmd(Modules.restore(b[0]), L.s("Nem sikerült visszaállítani.", "Could not restore it."));
                } });
            } });
        }
    }

    /** Frissítés-keresés a modul saját updateJson-jából. Csak https, és csak a verziót nézi; a telepítés a szokásos úton megy. */
    private void checkUpdate(final Modules.Module m) {
        if (!m.updateUrl.startsWith("https://")) { tell(L.s("Frissítés", "Update"), L.s("Ennek a modulnak nincs biztonságos frissítési forrása.", "This module has no secure update source.")); return; }
        busy = true;
        info.setText(L.s("Frissítés keresése…", "Checking for updates…"));
        go(new Work<String[]>() { @Override public String[] run(RootShell sh) throws Exception {
            JSONObject j = new JSONObject(Updater.get(m.updateUrl));
            return new String[]{j.optString("version"), j.optString("versionCode"), j.optString("zipUrl")};
        } }, new Done<String[]>() { @Override public void got(final String[] r) {
            busy = false; show();
            boolean newer;
            try { newer = Integer.parseInt(r[1]) > Integer.parseInt(m.code); }
            catch (NumberFormatException e) { newer = !r[0].isEmpty() && !r[0].equals(m.version); }
            if (!newer) { tell(L.s("Frissítés", "Update"), L.s("A modul naprakész.", "The module is up to date.")); return; }
            final String zip = r[2];
            dialog(L.s("Frissítés elérhető", "Update available"), m.title() + "  " + m.version + " → " + r[0] + "\n\n" + L.s("Megnyitom a letöltési linket? A telepítést a modul ZIP-jével, a szokásos ellenőrzéssel csinálod.", "Open the download link? You install the ZIP with the usual checks."), L.s("Megnyitom", "Open"), new Runnable() { @Override public void run() {
                if (zip.startsWith("https://")) startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(zip)));
                else toast(L.s("Nincs letöltési link.", "No download link."));
            } });
        } }, new Done<String>() { @Override public void got(String e) { busy = false; show(); tell(L.s("Frissítés", "Update"), L.s("Nem sikerült ellenőrizni: ", "Could not check: ") + e); } });
    }

    private void menu(final Modules.Module m) {
        final List<String> items = new ArrayList<String>();
        final List<Runnable> acts = new ArrayList<Runnable>();
        items.add(L.s("Részletek", "Details"));
        acts.add(new Runnable() { @Override public void run() { details(m); } });
        if (!m.removing) {
            items.add(m.off ? L.s("Bekapcsolás", "Turn on") : L.s("Kikapcsolás", "Turn off"));
            acts.add(new Runnable() { @Override public void run() { flag(m, false, !m.off); } });
        }
        if (!m.updateUrl.isEmpty()) {
            items.add(L.s("Frissítés keresése", "Check for updates"));
            acts.add(new Runnable() { @Override public void run() { checkUpdate(m); } });
        }
        if (m.removing) {
            items.add(L.s("Mégse, megtartom", "Keep it"));
            acts.add(new Runnable() { @Override public void run() { flag(m, true, false); } });
        } else {
            items.add(L.s("Törlés (visszaállítható)", "Remove (restorable)"));
            acts.add(new Runnable() { @Override public void run() {
                dialog(L.s("Törlés", "Remove"), L.s("Törlöd ezt a modult? Újraindításkor tűnik el. Másolatot készítek róla, így később visszaállítható.\n\n", "Remove this module? It disappears at the next restart. A copy is kept, so you can restore it later.\n\n") + m.title(), L.s("Törlés", "Remove"), new Runnable() { @Override public void run() { cmd(Modules.remove(m.id), L.s("Nem sikerült törölni.", "Could not remove it.")); } });
            } });
        }
        new AlertDialog.Builder(this).setTitle(m.title()).setItems(items.toArray(new String[0]), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { acts.get(w).run(); } })
            .setNegativeButton(L.s("Bezárás", "Close"), null).show();
    }
    private void details(final Modules.Module m) {
        new AlertDialog.Builder(this).setTitle(m.title()).setMessage((m.about.isEmpty() ? "" : m.about + "\n\n") + "ID: " + m.id + "\n" + m.effects().trim()).setNegativeButton(L.s("Bezárás", "Close"), null).show();
    }
    private void flag(final Modules.Module m, boolean remove, boolean on) { cmd(Modules.flag(m.id, remove, on), L.s("Nem sikerült módosítani a modult.", "Could not change the module.")); }
    private void cmd(final String c, final String fail) {
        go(new Work<List<String>>() { @Override public List<String> run(RootShell sh) throws Exception { needRoot(sh); return sh.run(c); } },
            new Done<List<String>>() { @Override public void got(List<String> r) { if (fail != null && !r.contains("OK")) tell(L.s("Hiba", "Error"), fail); else changed = true; load(); } },
            new Done<String>() { @Override public void got(String e) { if (fail != null) tell(L.s("Hiba", "Error"), e); } });
    }

    private void pick() {
        try { startActivityForResult(new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*").putExtra(Intent.EXTRA_MIME_TYPES, new String[]{"application/zip", "application/x-zip-compressed", "application/octet-stream"}), 1); }
        catch (ActivityNotFoundException e) { toast(L.s("Nincs fájlválasztó a telefonon", "There is no file picker on this phone")); }
    }
    @Override protected void onActivityResult(int req, int res, Intent d) {
        super.onActivityResult(req, res, d);
        if (req != 1 || res != RESULT_OK || d == null || d.getData() == null) return;
        final Uri u = d.getData();
        final File f = new File(getCacheDir(), "module-install.zip");
        busy = true;
        info.setText(L.s("A modul átnézése…", "Checking the module…"));
        go(new Work<Modules.Module>() { @Override public Modules.Module run(RootShell sh) throws Exception {
            InputStream in = getContentResolver().openInputStream(u);
            if (in == null) throw new IOException(L.s("Nem tudtam megnyitni a fájlt.", "Could not open the file."));
            OutputStream out = new FileOutputStream(f);
            try {
                byte[] b = new byte[65536];
                long all = 0;
                for (int n; (n = in.read(b)) > 0; ) { if ((all += n) > MAX) throw new IOException(L.s("Túl nagy fájl (300 MB felett).", "The file is too large (over 300 MB).")); out.write(b, 0, n); }
            } finally { out.close(); in.close(); }
            return Modules.inspect(f);
        } }, new Done<Modules.Module>() { @Override public void got(Modules.Module m) { busy = false; show(); ask(m, f); } },
        new Done<String>() { @Override public void got(String e) { busy = false; f.delete(); show(); tell(L.s("Ezt nem tudom telepíteni", "Cannot install this"), e); } });
    }
    private void ask(final Modules.Module m, final File f) {
        String old = null;
        for (Modules.Module x : mods) if (x.id.equals(m.id)) old = x.version;
        String s = (m.version + (m.author.isEmpty() ? "" : "\n" + L.s("Készítő (a modul szerint): ", "Author (as stated): ") + m.author)).trim() + (old == null ? "" : "\n" + L.s("Most fent van: ", "Installed now: ") + old)
            + (m.about.isEmpty() ? "" : "\n\n" + m.about) + "\n\n" + L.s("Mit csinál:\n", "What it does:\n") + m.effects()
            + (Modules.conflicts(m) ? "\n" + L.s("⚠ A neve alapján ütközhet a SiliCool profiljaival. Egyszerre csak az egyiket használd.\n", "⚠ Judging by its name, it may conflict with SiliCool's profiles. Use only one of them.\n") : "")
            + "\n" + L.s("Csak megbízható helyről származó modult telepíts. A modul teljes hozzáférést kap a telefonhoz, és ha hibás, a telefon nem indul el.", "Only install modules from a source you trust. A module gets full access to the phone, and a faulty one can stop it from starting.");
        new AlertDialog.Builder(this).setTitle(L.s("Telepíted? ", "Install? ") + m.title()).setMessage(s).setCancelable(false)
            .setNegativeButton(L.s("Mégse", "Cancel"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { f.delete(); } })
            .setPositiveButton(L.s("Telepítés", "Install"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { install(f); } }).show();
    }
    private void install(final File f) {
        busy = true;
        info.setText(L.s("Telepítés… ne zárd be", "Installing… do not close"));
        go(new Work<List<String>>() { @Override public List<String> run(RootShell sh) throws Exception {
            try { needRoot(sh); return sh.run(Modules.install(f.getAbsolutePath()), 300000); } finally { f.delete(); }
        } }, new Done<List<String>>() { @Override public void got(List<String> r) {
            busy = false;
            boolean ok = r.contains("RC=0");
            changed |= ok;
            StringBuilder s = new StringBuilder();
            for (String l : r.subList(Math.max(0, r.size() - 40), r.size())) if (!l.startsWith("RC=")) s.append(l).append('\n');
            tell(ok ? L.s("Telepítve. Indítsd újra a telefont", "Installed. Restart the phone") : L.s("Nem sikerült a telepítés", "Installation failed"), s.toString().trim());
            load();
        } }, new Done<String>() { @Override public void got(String e) { busy = false; tell(L.s("Nem sikerült a telepítés", "Installation failed"), e); load(); } });
    }
}
