package hu.andris.silicool;

import android.view.*;
import android.widget.*;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * A Frissítés fül, a rendszerfrissítő mintájára: fent a logó, a név, a verzió és az állapot,
 * középen a nagy gomb, letöltésnél a nagy százalék és a sáv, lent lekerekített információs kártya.
 */
final class UpdatePage {
    private static final int WHITE = 0xFFFFFFFF, GRAY = 0xFFA4A9B4, RED = 0xFFFF6B6B, LINE = 0x22FFFFFF;
    /** Egyszerre csak egy letöltés fut. */
    static boolean downloading;
    /** A most látható oldal. A háttérszál ide küldi a haladást, így rotáláskor is a friss oldal kapja. */
    private static UpdatePage current;
    private static long lastShown;

    final LinearLayout view;
    private final MainActivity a;
    private final Controller ctl;
    private final TextView status, percent, info, notes, fixes, meta;
    private final UpdateBar bar;
    private final Button main, pause, skip, topAction;
    private final LinearLayout notesCard, infoCard, bottom;
    private Updater.Release release;
    private TextView channelLine;
    private View infoLabel;
    private TextView detailNotes, detailFixes, detailOld, detailNew; // az Újdonságok ablak saját szövegei

    UpdatePage(MainActivity act, Controller c) {
        a = act;
        ctl = c;
        current = this;
        view = a.col();
        // Felül a görgethető tartalom (mi frissül, mi változott), alul a fix gomb sáv.
        LinearLayout body = a.col();
        body.setGravity(Gravity.CENTER_HORIZONTAL);
        ScrollView scroll = new ScrollView(a);
        scroll.addView(body);
        view.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        LinearLayout fixedBottom = a.col();
        fixedBottom.setPadding(a.px(16), a.px(8), a.px(16), a.px(12));
        view.addView(fixedBottom, a.wide());
        bottom = a.col();
        bottom.setPadding(a.px(16), a.px(8), a.px(16), a.px(12));
        // 5.0: a gomb és az újdonságok a részletes ablakban vannak (lásd detailView)

        // 5.0: appkártya felül: logó, név, csatorna és állapot
        LinearLayout appCard = a.card(body);
        appCard.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { a.openUpdateDetail(); } });
        LinearLayout ar = a.row(appCard);
        ar.setGravity(Gravity.CENTER_VERTICAL);
        android.widget.ImageView alogo = new android.widget.ImageView(a);
        alogo.setImageResource(R.drawable.icon);
        ar.addView(alogo, new LinearLayout.LayoutParams(a.px(64), a.px(64)));
        LinearLayout atxt = a.col();
        atxt.setPadding(a.px(14), 0, a.px(8), 0);
        atxt.addView(a.text("SiliCool", 20, WHITE, true));
        channelLine = a.text("", 13, GRAY, false);
        atxt.addView(channelLine);
        ar.addView(atxt, new LinearLayout.LayoutParams(0, -2, 1));
        status = a.text("", 14, Theme.accent(), true);
        status.setPadding(a.px(10), a.px(4), a.px(10), a.px(4));
        ar.addView(status);
        meta = center(a.text("", 14, GRAY, false));
        body.addView(meta, a.wide());
        // 5.0: témakörös változásnapló, ikonokkal és felsorolással
        boolean en0 = L.code().equals("en");
        boolean es0 = L.code().equals("es");
        LinearLayout sec = a.card(body);
        sec.addView(a.text(L.s3("Változásnapló", "Changelog", "Registro de cambios"), 18, WHITE, true));
        for (int i = 0; i < History.SECTIONS.length; i++) {
            String[] sr = History.SECTIONS[i];
            LinearLayout line = a.row(sec);
            line.setGravity(Gravity.TOP);
            line.setPadding(a.px(12), a.px(12), a.px(12), a.px(12));
            Ui4.frame(a, line, false);
            android.graphics.drawable.GradientDrawable tg = new android.graphics.drawable.GradientDrawable();
            tg.setCornerRadius(a.px(14));
            tg.setColor(History.SECTION_COLORS[i]);
            FrameLayout tile = new FrameLayout(a);
            tile.setBackground(tg);
            tile.addView(Ui4.icon(a, History.SECTION_ICONS[i], WHITE), new FrameLayout.LayoutParams(a.px(30), a.px(30), Gravity.CENTER));
            line.addView(tile, new LinearLayout.LayoutParams(a.px(44), a.px(44)));
            LinearLayout col = a.col();
            col.setPadding(a.px(12), 0, 0, 0);
            col.addView(a.text(sr[en0 ? 1 : es0 ? 2 : 0], 16, WHITE, true));
            for (String b : (en0 ? sr[4] : es0 ? sr[5] : sr[3]).split("\\|")) {
                col.addView(a.text("•  " + b, 13, GRAY, false));
            }
            line.addView(col, new LinearLayout.LayoutParams(0, -2, 1));
        }
        // Mi frissül: a verzió és a „Mi változott” rész a tetején, a letöltés alatta, a gomb lent.
        notesCard = a.card(body);
        body.removeView(notesCard);
        notes = a.text("", 14, WHITE, false);
        notesCard.addView(notes);
        fixes = a.text("", 14, WHITE, false);
        detailNotes = a.text("", 15, WHITE, false);
        detailFixes = a.text("", 15, WHITE, false);
        detailOld = a.text("", 16, WHITE, true);
        detailNew = a.text("", 16, WHITE, true);
        notesCard.addView(fixes);
        skip = a.button(L.s("Ezt a verziót kihagyom", "Skip this version"));
        skip.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { skipRelease(); } });
        notesCard.addView(skip, a.wide());
        percent = center(a.text("", 44, WHITE, true));
        body.addView(percent, a.wide());
        bar = new UpdateBar(a);
        body.addView(bar, a.wide());
        info = center(a.text("", 14, GRAY, false));
        body.addView(info, a.wide());
        // 5.0: a frissítés gomb a kártyák felett van, nem kell a kártyákra koppintani
        topAction = a.button("");
        topAction.setTextSize(17);
        topAction.setPadding(a.px(16), a.px(16), a.px(16), a.px(16));
        topAction.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { onMain(); } });
        fixedBottom.addView(topAction, a.wide());

        main = a.button("");
        main.setTextSize(17);
        main.setPadding(a.px(16), a.px(16), a.px(16), a.px(16));
        main.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { onMain(); } });
        bottom.addView(main, a.wide());

        pause = a.button(L.s("Szünet", "Pause"));
        pause.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { togglePause(); } });
        bottom.addView(pause, a.wide());

        infoLabel = a.label(L.s("Információ", "Information")); // a részletes ablakban lesz (detailView)
        infoCard = a.card(body);
        body.removeView(infoCard); // a részletes ablakban lesz (detailView)
        infoCard.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { a.openUpdateDetail(); } });


        refresh();
    }

    private static TextView center(TextView t) {
        t.setGravity(Gravity.CENTER_HORIZONTAL);
        return t;
    }

    /** Az ellenőrzés eredménye. A kihagyott verzió nem jelenik meg, a kézi keresés viszont mindig megmutatja. */
    void onChecked(Updater.Release found, boolean manual) {
        String skipped = a.prefs().getString("updSkip", "");
        release = found != null && (manual || !found.version.equals(skipped)) ? found : null;
        a.prefs().edit().putLong("updChecked", System.currentTimeMillis()).apply();
        refresh();
        if (release != null && release.version.equals(a.prefs().getString("updResume", ""))) startDownload(release); // fagyás utáni újraindítás
    }

    /** Felugró ablakból kihagyott verzió: a kártya eltűnik. */
    void clearRelease() {
        release = null;
        refresh();
    }

    private void skipRelease() {
        if (release == null) return;
        a.prefs().edit().putString("updSkip", release.version).apply();
        clearRelease();
    }

    /** Az állapot újrarajzolása: új verzió, naprakész, vagy a letöltés kártyája. */
    void refresh() {
        if (downloading) return; // a letöltés a saját állapotát mutatja
        showDownloading(false);
        status.setTextColor(Theme.accent());
        detailOld.setText(a.version());
        channelLine.setText(L.s("Csatorna: ", "Channel: ") + chName());
        if (release != null) {
            status.setText(L.s("Új verzió érhető el: ", "New version available: ") + release.version);
            detailNew.setText(release.version);
            main.setText(L.s("Letöltés és telepítés", "Download and install"));
            String n = Updater.notes(release.notes, L.code());
            String[] parts = Updater.split(n);
            setNotes(parts[0].isEmpty() ? "" : L.s("Újdonságok:", "New:") + "\n" + parts[0]);
            setFixes(parts[1].isEmpty() ? "" : "\n" + L.s("Hibajavítások:", "Fixes:") + "\n" + parts[1]);
            meta.setText((release.date.isEmpty() ? "" : L.s("Dátum: ", "Date: ") + release.date + "  ·  ")
                + (release.size > 0 ? L.s("Méret: ", "Size: ") + UpdatePolicy.mb(release.size) + "  ·  " : "")
                + L.s("Csatorna: ", "Channel: ") + chName());
        } else {
            meta.setText(L.s("Csatorna: ", "Channel: ") + chName());
            status.setText(L.s("Naprakész", "Up to date"));
            setNotes(L.s("Ez a legújabb verzió: ", "You have the latest version: ") + a.version());
            setFixes("");
            detailNew.setText(a.version());
            main.setText(L.s("Frissítések keresése", "Check for updates"));
        }
        a.paint(main, true);
        topAction.setText(main.getText());
        a.paint(topAction, true);
        a.updateBadge(release != null);
        buildInfo();
    }

    private LinearLayout versionBox(String caption, TextView value) {
        LinearLayout b = a.col();
        b.setGravity(Gravity.CENTER_HORIZONTAL);
        b.setPadding(a.px(12), a.px(12), a.px(12), a.px(12));
        Ui4.frame(a, b, false);
        b.addView(a.text(caption, 12, GRAY, false));
        if (value.getParent() != null) ((ViewGroup) value.getParent()).removeView(value);
        b.addView(value);
        return b;
    }

    private void setNotes(String s) { notes.setText(s); detailNotes.setText(s); }
    private void setFixes(String s) { fixes.setText(s); detailFixes.setText(s); }

    /** A részletes ablak tartalma: újdonságok, és alul a frissítés gomb. A fő ablakból nyílik. */
    LinearLayout detailView() {
        LinearLayout d = a.col();
        ScrollView sc = new ScrollView(a);
        LinearLayout inner = a.col();
        inner.setPadding(a.px(16), 0, a.px(16), 0);
        sc.addView(inner);
        // jelenlegi → új verzió, Xiaomi-szerűen
        LinearLayout pair = a.row(inner);
        pair.setGravity(Gravity.CENTER_VERTICAL);
        pair.addView(versionBox(L.s("Jelenlegi verzió", "Current version"), detailOld), new LinearLayout.LayoutParams(0, -2, 1));
        TextView arrow = a.text("→", 20, GRAY, false);
        arrow.setGravity(Gravity.CENTER);
        pair.addView(arrow, new LinearLayout.LayoutParams(a.px(36), -2));
        pair.addView(versionBox(L.s("Új verzió", "New version"), detailNew), new LinearLayout.LayoutParams(0, -2, 1));
        // ideiglenesen: az Információ rész a részletes ablakban van
        if (infoLabel.getParent() != null) ((ViewGroup) infoLabel.getParent()).removeView(infoLabel);
        if (infoCard.getParent() != null) ((ViewGroup) infoCard.getParent()).removeView(infoCard);
        LinearLayout card = a.card(inner);
        if (detailNotes.getParent() != null) ((ViewGroup) detailNotes.getParent()).removeView(detailNotes);
        if (detailFixes.getParent() != null) ((ViewGroup) detailFixes.getParent()).removeView(detailFixes);
        card.addView(detailNotes);
        card.addView(detailFixes);
        if (skip.getParent() != null) ((ViewGroup) skip.getParent()).removeView(skip);
        card.addView(skip, a.wide());
        inner.addView(infoLabel, a.wide());
        inner.addView(infoCard, a.wide());
        d.addView(sc, new LinearLayout.LayoutParams(-1, 0, 1));
        if (bottom.getParent() != null) ((ViewGroup) bottom.getParent()).removeView(bottom);
        d.addView(bottom, a.wide());
        return d;
    }

    /** Az aktív csatorna neve, a MainActivity szerint. */
    private String chName() { int c = a.channel(); return c >= Pass.DEV ? "PRE-BETA" : c >= Pass.BETA ? "BETA" : "STABLE"; }

    private void onMain() {
        if (downloading) return;
        if (release == null) {
            a.checkUpdate(true);
            return;
        }
        startDownload(release);
    }

    private void togglePause() {
        boolean now = !UpdateInstaller.paused.get();
        UpdateInstaller.paused.set(now);
        pause.setText(now ? L.s("Folytatás", "Resume") : L.s("Szünet", "Pause"));
        info.setText(now ? L.s("Szüneteltetve", "Paused") : L.s("Letöltés folytatódik…", "Download continues…"));
    }

    /** Letöltés, ellenőrzés, telepítés háttérszálon. Szakadás után a .part fájlból folytatja. */
    void startDownload(final Updater.Release r) {
        if (downloading || r.apk.isEmpty()) return;
        downloading = true;
        a.prefs().edit().remove("updResume").apply();
        UpdateInstaller.paused.set(false);
        pause.setText(L.s("Szünet", "Pause"));
        lastShown = 0;
        showDownloading(true);
        UpdateWatchdog.start(a, r.version);
        final UpdateInstaller.Progress p = new UpdateInstaller.Progress() { @Override public void on(final long done, final long total, final long bps) {
            long now = System.currentTimeMillis();
            boolean end = total > 0 && done >= total;
            if (!end && now - lastShown < 120) return;
            lastShown = now;
            a.runOnUiThread(new Runnable() { @Override public void run() {
                if (current != null) current.showProgress(done, total, bps);
            } });
        } };
        new Thread(new Runnable() { @Override public void run() {
            final boolean[] got = {false};
            String err;
            try {
                java.io.File f = UpdateInstaller.download(a, r.apk, r.version, p);
                got[0] = true;
                if (!r.digest.matches("[0-9a-f]{64}")) {
                    err = L.s("Ehhez a kiadáshoz nincs közzétett SHA-256, ezért nem telepítem.", "This release has no published SHA-256, so I won't install it.");
                } else if (!r.digest.equals(ApkCheck.sha256(f))) {
                    err = L.s("A letöltött fájl SHA-256 lenyomata nem egyezik a kiadásével, ezért nem telepítem.", "The downloaded file's SHA-256 does not match the release, so I won't install it.");
                } else {
                    err = UpdateInstaller.check(a, f);
                }
                if (err != null) f.delete(); // rossz fájl ne maradjon meg a következő próbánál
                else if (!(a.prefs().getBoolean("updSilent", false) && !ctl.shizuku && UpdateInstaller.silent(a, f))) {
                    UpdateInstaller.install(a, f); // a telepítő a teljes fájlt már megkapta (fsync), törölhető
                    f.delete();
                }
            } catch (Exception e) {
                err = got[0] ? L.s("Nem sikerült elindítani a telepítést.", "Could not start the install.") : downloadError(e);
            }
            UpdateWatchdog.stop(a, true);
            final String result = err;
            final boolean fetched = got[0];
            a.runOnUiThread(new Runnable() { @Override public void run() {
                downloading = false;
                if (current != null) current.finish(r, result, fetched);
            } });
        } }).start();
    }

    /** A letöltési hiba okának szöveges magyarázata: idő, internet, szerver, hely, vagy a nyers üzenet. */
    private String downloadError(Exception e) {
        String m = e.getMessage() == null ? "" : e.getMessage();
        if (e instanceof java.net.SocketTimeoutException) return L.s("A letöltés időtúllépés miatt megszakadt. Próbáld újra.", "The download timed out. Try again.");
        if (e instanceof java.net.UnknownHostException) return L.s("Nincs internetkapcsolat, vagy a letöltési szerver nem érhető el.", "No internet connection, or the download server is unreachable.");
        if (m.startsWith("HTTP ")) return L.s("A letöltési szerver hibát adott (" + m + "). Később próbáld újra.", "The download server returned an error (" + m + "). Try again later.");
        if (m.contains("ENOSPC") || m.toLowerCase(java.util.Locale.ROOT).contains("no space")) return L.s("Nincs elég szabad hely a letöltéshez.", "Not enough free space to download.");
        return L.s("A letöltés nem sikerült: ", "The download failed: ") + (m.isEmpty() ? e.getClass().getSimpleName() : m);
    }

    /** A letöltés nézete: nagy százalék, sáv, és a szünet gomb. A nagy gomb ilyenkor eltűnik. */
    private void showDownloading(boolean on) {
        main.setVisibility(on ? View.GONE : View.VISIBLE);
        percent.setVisibility(on ? View.VISIBLE : View.GONE);
        bar.setVisibility(on ? View.VISIBLE : View.GONE);
        info.setVisibility(on ? View.VISIBLE : View.GONE);
        pause.setVisibility(on ? View.VISIBLE : View.GONE);
        notesCard.setVisibility(!on && release != null ? View.VISIBLE : View.GONE);
        if (on) {
            status.setText(L.s("Letöltés…", "Downloading…"));
            status.setTextColor(Theme.accent());
            percent.setText("0%");
            bar.setPercent(0);
            info.setText("");
        }
    }

    private void showProgress(long done, long total, long bps) {
        if (total > 0) {
            int pc = UpdatePolicy.percent(done, total);
            bar.setPercent(pc);
            percent.setText(pc + "%");
            info.setText(UpdatePolicy.mb(done) + " / " + UpdatePolicy.mb(total) + " · " + UpdatePolicy.speed(bps));
        } else {
            info.setText(UpdatePolicy.mb(done) + " · " + UpdatePolicy.speed(bps));
        }
    }

    private void finish(Updater.Release r, String err, boolean got) {
        if (err == null) {
            pause.setVisibility(View.GONE);
            percent.setText("100%");
            bar.setPercent(100);
            info.setText("");
            status.setText(L.s("Telepítés elindítva", "Install started"));
            status.setTextColor(Theme.accent());
            return;
        }
        showDownloading(false);
        status.setText(err);
        status.setTextColor(RED);
        main.setText(L.s("Újrapróbálás", "Try again"));
        Toast.makeText(a, err, Toast.LENGTH_LONG).show();
        if (!got) a.link(r.url); // a letöltés sem sikerült: a kiadási oldal nyílik meg
    }

    /** Információs kártya: lekerekített sorok, címke balra, érték jobbra. */
    private void buildInfo() {
        infoCard.removeAllViews();
        long checked = a.prefs().getLong("updChecked", 0);
        String when = checked == 0 ? L.s("még nem", "not yet")
            : new SimpleDateFormat("yyyy.MM.dd. HH:mm", Locale.getDefault()).format(new Date(checked));
        addRow(L.s("Készülék", "Device"), Device.get().phone, false, null);
        addRow(L.s("Chip", "Chip"), Device.get().chip, false, null);
        addRow(L.s("Verzió", "Version"), a.version(), false, null);
        addRow(L.s("Csatorna", "Channel"), chName(), false, null);
        addRow(L.s("Utolsó keresés", "Last check"), when, false, null);
        final boolean auto = a.prefs().getBoolean("updAuto", true);
        addRow(L.s("Automatikus keresés", "Automatic check"), auto ? L.s("BE", "ON") : L.s("KI", "OFF"), false, new View.OnClickListener() { @Override public void onClick(View v) {
            a.prefs().edit().putBoolean("updAuto", !auto).apply();
            UpdateJob.sync(a);
            if (!auto) a.askNotifications();
            buildInfo();
        } });
        final boolean silent = a.prefs().getBoolean("updSilent", false);
        if (ctl.shizuku) { // root nélkül a csendes telepítés nem megy, ezért nincs kapcsoló
            addRow(L.s("Csendes telepítés", "Silent install"), L.s("csak rootnál", "root only"), false, null);
        } else {
            addRow(L.s("Csendes telepítés (root)", "Silent install (root)"), silent ? L.s("BE", "ON") : L.s("KI", "OFF"), false, new View.OnClickListener() { @Override public void onClick(View v) {
                a.prefs().edit().putBoolean("updSilent", !silent).apply();
                buildInfo();
            } });
        }
        if (release != null) {
            addRow(L.s("Kiadás a GitHubon", "Release on GitHub"), "", true, new View.OnClickListener() { @Override public void onClick(View v) { a.link(release.url); } });
        }
    }

    /** A sor ikonja a címke alapján. */
    private int iconFor(String label) {
        if (label.equals(L.s("Készülék", "Device"))) return R.drawable.i4_modules;
        if (label.equals(L.s("Chip", "Chip"))) return R.drawable.i4_cpu;
        if (label.equals(L.s("Verzió", "Version"))) return R.drawable.i4_info;
        if (label.equals(L.s("Csatorna", "Channel"))) return R.drawable.i4_pulse;
        if (label.equals(L.s("Utolsó keresés", "Last check"))) return R.drawable.i4_reset;
        if (label.startsWith(L.s("Automatikus", "Automatic"))) return R.drawable.i4_bell;
        if (label.startsWith(L.s("Csendes", "Silent"))) return R.drawable.i4_shield;
        if (label.startsWith(L.s("Kiadás", "Release"))) return R.drawable.i4_globe;
        return R.drawable.i4_info;
    }

    private void addRow(String label, String value, boolean arrow, View.OnClickListener click) {
        // 5.0: minden sor külön kártya (Xiaomi-szerű), nincs közös elválasztó vonal
        LinearLayout r = new LinearLayout(a);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(a.px(16), a.px(14), a.px(16), a.px(14));
        Ui4.frame(a, r, false);
        android.widget.ImageView ic = Ui4.icon(a, iconFor(label), GRAY);
        ic.setPadding(0, 0, a.px(12), 0);
        r.addView(ic, new LinearLayout.LayoutParams(a.px(34), a.px(28)));
        r.addView(a.text(label, 16, WHITE, false), new LinearLayout.LayoutParams(0, -2, 1));
        TextView v = a.text(value, 15, GRAY, false);
        v.setGravity(Gravity.END);
        r.addView(v);
        r.addView(a.text("›", 20, GRAY, false));
        r.setOnClickListener(click != null ? click : new View.OnClickListener() { @Override public void onClick(View v) { a.openUpdateDetail(); } });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
        lp.bottomMargin = a.px(8);
        infoCard.addView(r, lp);
    }
}
