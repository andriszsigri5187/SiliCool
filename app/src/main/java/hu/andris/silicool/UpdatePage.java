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
    private final Button main, pause, skip;
    private final LinearLayout notesCard, infoCard;
    private Updater.Release release;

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
        LinearLayout bottom = a.col();
        bottom.setPadding(a.px(16), a.px(8), a.px(16), a.px(12));
        view.addView(bottom, a.wide());

        ImageView logo = new ImageView(a);
        logo.setImageResource(R.drawable.icon);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(a.px(84), a.px(84));
        lp.gravity = Gravity.CENTER_HORIZONTAL;
        lp.topMargin = a.px(18);
        body.addView(logo, lp);

        body.addView(center(a.text("SiliCool", 26, WHITE, true)), a.wide());
        body.addView(center(a.text(a.version(), 17, GRAY, false)), a.wide());
        body.addView(center(a.text(Device.get().phone + " · " + Device.get().chip, 14, GRAY, false)), a.wide());
        status = center(a.text("", 17, Theme.accent(), true));
        body.addView(status, a.wide());
        meta = center(a.text("", 14, GRAY, false));
        body.addView(meta, a.wide());
        // Mi frissül: a verzió és a „Mi változott” rész a tetején, a letöltés alatta, a gomb lent.
        notesCard = a.card(body);
        notes = a.text("", 14, WHITE, false);
        notesCard.addView(notes);
        fixes = a.text("", 14, WHITE, false);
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

        main = a.button("");
        main.setTextSize(17);
        main.setPadding(a.px(16), a.px(16), a.px(16), a.px(16));
        main.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { onMain(); } });
        bottom.addView(main, a.wide());

        pause = a.button(L.s("Szünet", "Pause"));
        pause.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { togglePause(); } });
        bottom.addView(pause, a.wide());

        body.addView(a.label(L.s("Információ", "Information")), a.wide());
        infoCard = a.card(body);

        body.addView(center(a.text(L.s("Megnyitáskor és kb. 5 percenként a háttérben is megnézi a GitHubon, van-e új verzió, és értesítést küld róla. Alvó telefonnál a rendszer ritkíthatja. Adatot nem küld a telefonodról, és nem telepít magától.",
            "Looks for a new version on GitHub when you open the app and about every 5 minutes in the background, and notifies you. The system may do it less often while the phone sleeps. It sends no data from your phone and never installs by itself."), 13, GRAY, false)), a.wide());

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
        if (release != null) {
            status.setText(L.s("Új verzió érhető el: ", "New version available: ") + release.version);
            main.setText(L.s("Letöltés és telepítés", "Download and install"));
            String n = Updater.notes(release.notes, L.code());
            String[] parts = Updater.split(n);
            notes.setText(parts[0].isEmpty() ? "" : L.s("Újdonságok:", "New:") + "\n" + parts[0]);
            fixes.setText(parts[1].isEmpty() ? "" : "\n" + L.s("Hibajavítások:", "Fixes:") + "\n" + parts[1]);
            meta.setText((release.date.isEmpty() ? "" : L.s("Dátum: ", "Date: ") + release.date + "  ·  ")
                + (release.size > 0 ? L.s("Méret: ", "Size: ") + UpdatePolicy.mb(release.size) + "  ·  " : "")
                + L.s("Csatorna: ", "Channel: ") + chName());
        } else {
            meta.setText(L.s("Csatorna: ", "Channel: ") + chName());
            status.setText(L.s("Naprakész", "Up to date"));
            main.setText(L.s("Frissítések keresése", "Check for updates"));
        }
        a.paint(main, true);
        a.updateBadge(release != null);
        buildInfo();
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
                err = got[0] ? L.s("Nem sikerült elindítani a telepítést.", "Could not start the install.") : L.s("A letöltés nem sikerült. Van internet?", "The download failed. Are you online?");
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

    private void addRow(String label, String value, boolean arrow, View.OnClickListener click) {
        if (infoCard.getChildCount() > 0) {
            View line = new View(a);
            line.setBackgroundColor(LINE);
            infoCard.addView(line, new LinearLayout.LayoutParams(-1, a.px(1)));
        }
        LinearLayout r = new LinearLayout(a);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setPadding(0, a.px(12), 0, a.px(12));
        r.addView(a.text(label, 16, WHITE, false), new LinearLayout.LayoutParams(0, -2, 1));
        TextView v = a.text(value, 15, GRAY, false);
        v.setGravity(Gravity.END);
        r.addView(v);
        if (arrow) r.addView(a.text("›", 20, GRAY, false));
        if (click != null) r.setOnClickListener(click);
        infoCard.addView(r, new LinearLayout.LayoutParams(-1, -2));
    }
}
