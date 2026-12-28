package hu.andris.silicool;

import android.app.ActivityManager;
import android.content.*;
import android.os.*;
import android.view.View;
import android.widget.*;
import java.io.*;

/** Rendszerinformáció, Biztonság és Naplók. Csak a szokásos Android-felületeket olvassa; semmit nem küld el magától. */
public final class InfoPage extends ToolPage {
    static final String KIND = "kind";
    static final int SYSTEM = 0, SECURITY = 1, LOGS = 2, DIAG = 3;
    private TextView out;

    private int kind() { return getIntent().getIntExtra(KIND, SYSTEM); }
    @Override String title() { return kind() == DIAG ? L.s3("Diagnosztikai központ", "Diagnostics center", "Centro de diagnóstico") : kind() == SECURITY ? L.s("Biztonság", "Security") : kind() == LOGS ? L.s("Naplók", "Logs") : L.s("Rendszerinformáció", "System information"); }
    @Override String subtitle() { return kind() == LOGS ? L.s("Csak a telefonodon marad", "Stays on your phone") : L.s("Csak olvas, semmit nem állít át", "Read-only, changes nothing"); }
    @Override int icon() { return R.drawable.tool_monitor; }

    @Override void fill() {
        if (kind() == SECURITY) security(); else if (kind() == LOGS) logs(); else if (kind() == DIAG) diagnose(); else { system(); live(); }
    }

    private TextView line(LinearLayout box, String name, String value) {
        box.addView(text(name, 12, GRAY, false));
        TextView v = text(value == null || value.isEmpty() ? L.s("nincs adat", "no data") : value, 16, WHITE, true);
        v.setPadding(0, 0, 0, px(8));
        box.addView(v);
        return v;
    }

    private void live() {
        card(root).addView(out = text(L.s3("Root, SELinux és élő órajelek: nyomd meg a gombot.", "Root, SELinux and live clocks: press the button.", "Root, SELinux y frecuencias: pulsa el botón."), 13, WHITE, false));
        out.setTextIsSelectable(true);
        add(root, L.s3("Élő CPU/GPU és root adatok", "Live CPU/GPU and root info", "CPU/GPU en vivo y root"), true, new Runnable() { @Override public void run() {
            busy = true;
            go(new Work<String>() { @Override public String run(RootShell sh) throws Exception {
                sh.open();
                StringBuilder b = new StringBuilder();
                b.append(L.s3("Hozzáférés: ", "Access: ", "Acceso: ")).append(sh.uid == 0 ? "root" : sh.uid == 2000 ? "Shizuku / ADB" : L.s3("nincs", "none", "ninguno"));
                b.append("\nsu: ").append(orDash(sh.run("su -v 2>/dev/null", 5000)));
                b.append("\nSELinux: ").append(orDash(sh.run("getenforce 2>/dev/null", 5000)));
                Engine e = new Engine(sh, "");
                e.discover();
                e.read();
                for (Engine.Domain d : e.domains)
                    b.append("\n\n").append(d.title).append("\n").append(mhz(d, d.cur)).append("  (").append(mhz(d, d.min)).append(" – ").append(mhz(d, d.max)).append(")")
                     .append(d.governor.isEmpty() ? "" : "\ngovernor: " + d.governor);
                return b.toString();
            } }, shown(), shown());
        } });
    }

    private static String orDash(java.util.List<String> l) { return l.isEmpty() || l.get(0).trim().isEmpty() ? "–" : l.get(0).trim(); }
    private static String mhz(Engine.Domain d, long v) { return v < 0 || d.div <= 0 ? "–" : v / d.div + " MHz"; }

    private void system() {
        Device d = Device.get();
        LinearLayout a = card(root);
        line(a, L.s("Készülék", "Device"), d.phone);
        line(a, "Chip (SoC)", d.chip);
        line(a, L.s("CPU magok", "CPU cores"), String.valueOf(d.cores));
        line(a, "Android", Build.VERSION.RELEASE + "  (API " + Build.VERSION.SDK_INT + ")");
        line(a, L.s("Rendszer verziója", "System build"), Build.VERSION.INCREMENTAL);
        line(a, "Kernel", System.getProperty("os.version"));
        LinearLayout b = card(root);
        ActivityManager.MemoryInfo m = new ActivityManager.MemoryInfo();
        ((ActivityManager) getSystemService(ACTIVITY_SERVICE)).getMemoryInfo(m);
        line(b, "RAM", gb(m.totalMem - m.availMem) + " / " + gb(m.totalMem) + L.s(" használt", " used"));
        StatFs f = new StatFs(Environment.getDataDirectory().getPath());
        line(b, L.s("Tárhely", "Storage"), gb(f.getTotalBytes() - f.getAvailableBytes()) + " / " + gb(f.getTotalBytes()) + L.s(" használt", " used"));
        Intent bat = registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        if (bat != null) {
            int level = bat.getIntExtra("level", -1), scale = bat.getIntExtra("scale", 100), t = bat.getIntExtra("temperature", 0), v = bat.getIntExtra("voltage", 0);
            line(b, L.s("Akkumulátor", "Battery"), level < 0 || scale <= 0 ? "" : (level * 100 / scale) + "%"
                    + (t > 0 ? "  •  " + String.format(L.loc(), "%.1f °C", t / 10f) : "") + (v > 0 ? "  •  " + v + " mV" : ""));
        }
        android.util.DisplayMetrics dm = new android.util.DisplayMetrics();
        getWindowManager().getDefaultDisplay().getRealMetrics(dm);
        line(b, L.s("Kijelző", "Display"), dm.widthPixels + " × " + dm.heightPixels + ", " + dm.densityDpi + " dpi, " + Math.round(getWindowManager().getDefaultDisplay().getRefreshRate()) + " Hz");
        LinearLayout c = card(root);
        StringBuilder clusters = new StringBuilder();
        for (String x : d.clusters) clusters.append(clusters.length() > 0 ? "\n" : "").append(x);
        line(c, L.s3("CPU-csoportok", "CPU clusters", "Grupos de CPU"), clusters.toString());
        line(c, "ABI", android.text.TextUtils.join(", ", Build.SUPPORTED_ABIS));
        line(c, L.s3("Alaplap", "Board", "Placa"), Build.BOARD + " / " + Build.HARDWARE);
        line(c, "Bootloader", Build.BOOTLOADER);
        line(c, L.s3("Biztonsági javítás", "Security patch", "Parche de seguridad"), Build.VERSION.SECURITY_PATCH);
        line(c, "Build", Build.DISPLAY);
        long up = SystemClock.elapsedRealtime() / 60000;
        line(c, L.s3("Bekapcsolás óta", "Uptime", "Tiempo encendido"), up / 60 + " h " + up % 60 + " min");
    }

    private static String gb(long bytes) { return String.format(L.loc(), "%.1f GB", bytes / 1073741824.0); }

    private void security() {
        LinearLayout a = card(root);
        line(a, L.s("APK aláírása", "APK signature"), Integrity.genuine(this) ? L.s("✓ Hivatalos kiadás", "✓ Official release") : L.s("✗ Nem a hivatalos kulcs", "✗ Not the official key"));
        TextView vt = line(a, L.s("Verzió", "Version"), UpdateJob.version(this));
        final int[] taps = {0};
        vt.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            if (++taps[0] < 7) return;
            taps[0] = 0;
            SharedPreferences p = getSharedPreferences("cc", 0);
            boolean on = !p.getBoolean("secretColor", false);
            p.edit().putBoolean("secretColor", on).apply();
            Theme.load(p);
            toast(on ? L.s3("🎨 Titkos színséma bekapcsolva. Az app újraindítása után látszik.", "🎨 Secret colour scheme on. Shows after restarting the app.", "🎨 Esquema secreto activado. Se ve al reiniciar la app.")
                     : L.s3("Titkos színséma kikapcsolva.", "Secret colour scheme off.", "Esquema secreto desactivado."));
        } });
        line(a, L.s("Hozzáférés módja", "Access mode"), ctl.shizuku ? "Shizuku" : "Root");
        line(a, L.s("Kapcsolat", "Connection"), !ctl.engine.ready ? L.s("Nincs kapcsolat", "Not connected") : ctl.engine.canWrite() ? L.s("✓ Írás és olvasás", "✓ Read and write") : L.s("Csak olvasás", "Read only"));
        line(a, L.s("Gyári hővédelem", "Factory heat protection"), L.s("Az app nem nyúl hozzá", "The app does not touch it"));
        boolean debug = (getApplicationInfo().flags & android.content.pm.ApplicationInfo.FLAG_DEBUGGABLE) != 0;
        line(a, L.s3("Hibakereső build", "Debug build", "Versión de depuración"), debug ? L.s3("! Igen", "! Yes", "! Sí") : L.s3("✓ Nem", "✓ No", "✓ No"));
        LinearLayout p = card(root);
        p.addView(text(L.s3("Engedélyek", "Permissions", "Permisos"), 15, WHITE, true));
        try {
            android.content.pm.PackageInfo i = getPackageManager().getPackageInfo(getPackageName(), android.content.pm.PackageManager.GET_PERMISSIONS);
            for (String n : i.requestedPermissions)
                p.addView(text((checkSelfPermission(n) == 0 ? "✓ " : "✗ ") + n.substring(n.lastIndexOf('.') + 1), 13, GRAY, false));
        } catch (Exception e) { p.addView(text(e.getMessage(), 13, GRAY, false)); }
        card(root).addView(out = text(L.s3("Az APK-integritás még nincs ellenőrizve.", "APK integrity not checked yet.", "Integridad del APK sin comprobar."), 13, WHITE, false));
        out.setTextIsSelectable(true);
        add(root, L.s3("APK-integritás ellenőrzése", "Check APK integrity", "Comprobar integridad del APK"), true, new Runnable() { @Override public void run() { integrity(); } });
        add(root, L.s3("Modulütközések keresése", "Find module conflicts", "Buscar conflictos de módulos"), false, new Runnable() { @Override public void run() { conflicts(); } });
        add(root, L.s("Értesítési beállítások", "Notification settings"), false, new Runnable() { @Override public void run() {
            try { startActivity(new Intent("android.settings.APP_NOTIFICATION_SETTINGS").putExtra("android.provider.extra.APP_PACKAGE", getPackageName())); }
            catch (ActivityNotFoundException e) { toast(L.s("Nem tudtam megnyitni", "Could not open it")); }
        } });
    }

    /** A telepített APK lenyomatát a GitHub-kiadás fájljáéval veti össze. */
    private void integrity() {
        busy = true;
        out.setText(L.s3("Ellenőrzöm…", "Checking…", "Comprobando…"));
        final String path = getApplicationInfo().sourceDir, version = UpdateJob.version(this);
        go(new Work<String>() { @Override public String run(RootShell sh) throws Exception {
            String mine = ApkCheck.sha256(new File(path));
            String theirs = null;
            try { theirs = ApkCheck.published(Updater.get(Updater.API), version); } catch (Exception ignored) { /* nincs net: csak a saját lenyomat látszik */ }
            return "SHA-256:\n" + mine + "\n\n" + (theirs == null ? L.s3("? A GitHubon most nem találtam ehhez a verzióhoz összehasonlítható lenyomatot.", "? No published hash for this version could be read from GitHub.", "? No pude leer el hash publicado de esta versión en GitHub.")
                    : theirs.equals(mine) ? L.s3("✓ Egyezik a GitHubon lévő kiadással.", "✓ Matches the release on GitHub.", "✓ Coincide con la versión de GitHub.")
                    : L.s3("✗ NEM egyezik a GitHubon lévő kiadással.", "✗ Does NOT match the release on GitHub.", "✗ NO coincide con la versión de GitHub."));
        } }, shown(), shown());
    }

    private void conflicts() {
        busy = true;
        out.setText(L.s3("Keresem…", "Searching…", "Buscando…"));
        go(new Work<String>() { @Override public String run(RootShell sh) throws Exception { return findConflicts(sh); } }, shown(), shown());
    }

    private static String findConflicts(RootShell sh) throws Exception {
        sh.open();
        if (sh.uid != 0) return L.s3("A modulok átnézéséhez root kell.", "Root is needed to inspect modules.", "Se necesita root para revisar los módulos.");
        return Conflicts.describe(Conflicts.parse(sh.run(Conflicts.script(Modules.DIR), 20000)));
    }

    private Done<String> shown() { return new Done<String>() { @Override public void got(String r) { busy = false; out.setText(r); } }; }

    private void diagnose() {
        card(root).addView(out = text(L.s3("Válassz egy vizsgálatot.", "Pick a check.", "Elige una comprobación."), 13, WHITE, false));
        out.setTextIsSelectable(true);
        add(root, L.s3("Teljes rendszerellenőrzés", "Full system check", "Comprobación completa"), true, new Runnable() { @Override public void run() {
            busy = true;
            out.setText(L.s3("Ellenőrzöm, ez pár másodperc…", "Checking, this takes a few seconds…", "Comprobando, unos segundos…"));
            go(new Work<String>() { @Override public String run(RootShell sh) throws Exception {
                Engine e = new Engine(sh, "");
                e.discover();
                StringBuilder b = new StringBuilder();
                for (String l : SelfCheck.run(e, new Turbo(e), new Charge(e), getPackageName())) b.append(l.replace("\t", ": ")).append("\n\n");
                return b.append(findConflicts(sh)).toString();
            } }, shown(), shown());
        } });
        add(root, L.s3("Modulütközések keresése", "Find module conflicts", "Buscar conflictos de módulos"), false, new Runnable() { @Override public void run() { conflicts(); } });
        add(root, L.s3("Nyers CPU/GPU adatok", "Raw CPU/GPU data", "Datos CPU/GPU sin procesar"), false, new Runnable() { @Override public void run() {
            busy = true;
            go(new Work<String>() { @Override public String run(RootShell sh) throws Exception { Engine e = new Engine(sh, ""); e.discover(); return e.diagnostics(); } }, shown(), shown());
        } });
        add(root, L.s3("Eredmény mentése a Letöltésekbe", "Save result to Downloads", "Guardar en Descargas"), false, new Runnable() { @Override public void run() { save("silicool-diagnosztika", out.getText().toString()); } });
    }

    private void logs() {
        final String body = report();
        TextView t = text(body.length() > 6000 ? "…" + body.substring(body.length() - 6000) : body, 11, WHITE, false);
        t.setTextIsSelectable(true);
        add(root, L.s("Mentés a Letöltések mappába", "Save to Downloads"), true, new Runnable() { @Override public void run() { save("silicool-naplo", body); } });
        add(root, L.s("Másolás", "Copy"), false, new Runnable() { @Override public void run() {
            ((ClipboardManager) getSystemService(CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("SiliCool", body));
            toast(L.s("Vágólapra másolva", "Copied to clipboard"));
        } });
        card(root).addView(t);
    }

    private String report() {
        StringBuilder b = new StringBuilder("SiliCool " + UpdateJob.version(this) + "\n\n");
        b.append(L.s("== Műveletek és mérések ==\n", "== Actions and readings ==\n"));
        String ops = ctl.trace.operations();
        b.append(ops.isEmpty() ? "" : ops + "\n");
        String trace = ctl.trace.text();
        b.append(trace.isEmpty() ? L.s("Még nincs bejegyzés.\n", "No entries yet.\n") : trace);
        b.append(L.s("\n== Összeomlások ==\n", "\n== Crashes ==\n"));
        File f = Crash.file(this);
        if (!f.exists()) b.append(L.s("Nem volt.\n", "None.\n"));
        else try (BufferedReader r = new BufferedReader(new InputStreamReader(new FileInputStream(f), "UTF-8"))) {
            for (String l; (l = r.readLine()) != null; ) b.append(l).append('\n');
        } catch (IOException e) { b.append(e.getMessage()).append('\n'); }
        return b.toString();
    }

    private void save(String prefix, String body) {
        try { toast(L.s("Mentve: Download/SiliCool/", "Saved: Download/SiliCool/").replace("Download/SiliCool/", "") + Downloads.save(this, prefix, ".txt", "text/plain", body)); }
        catch (Exception e) { toast(L.s("Nem sikerült menteni: ", "Could not save: ") + e.getMessage()); }
    }
}
