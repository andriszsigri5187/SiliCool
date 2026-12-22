package hu.andris.silicool;

import android.app.*;
import android.content.*;
import android.content.pm.ApplicationInfo;
import android.content.pm.ResolveInfo;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.util.*;

public final class MainActivity extends Activity implements Controller.Listener {
    private static final int RED = 0xFFFF3B3B, GRAY = 0xFFA4A9B4, WHITE = 0xFFFFFFFF;
    static String name(int p) {
        String[] hu = {"Eco", "Gyári", "Játék", "Egyéni", "Napi", "Töltő", "Közepes"}, en = {"Eco", "Stock", "Game", "Custom", "Daily", "Charging", "Medium"}; //L
        return (L.en ? en : hu)[p];
    }
    private static final int[] LIMITS = {70, 75, 80, 85};

    private static final class Card { boolean dirty; Button apply; TextView freq, use, clock, range, status; Button minBtn, maxBtn; RangeBar bar; ProgressBar load; ClockBar live; }

    private Controller ctl;
    private float dp;
    private LinearLayout cards;
    private TextView state, temps, note;
    private Button retry, applyBtn;
    private final Button[] profiles = new Button[6];
    private final Button[] limits = new Button[LIMITS.length];
    private final Map<String, Card> views = new HashMap<String, Card>();
    private List<Engine.Domain> shown;
    private Button turboBtn, gamesBtn, modesBtn, boostBtn, killBtn, autoBtn, cleanBtn;
    private TextView turboText, chargeState, chargeText;
    private Button autoMode;
    private TextView autoText;
    private LinearLayout page1, updateBox;
    private Button updateToggle;
    private boolean checking;
    private StressPage stress;
    private Button tab1, tab2;
    private TextView profileLabel, limitLabel, hzText;
    private final Button[] hzBtn = new Button[3];
    private static final int[] HZ = {0, 60, 120};
    private Button powerBtn, accessBtn, resetBtn;
    private ScrollView mainView;
    private Wizard wizard;

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        dp = getResources().getDisplayMetrics().density;
        ctl = Controller.get(this);
        getSharedPreferences("cc", 0).edit().putInt(BootReceiver.TRY, 0).apply();
        ScrollView sv = new ScrollView(this);
        sv.setFitsSystemWindows(true);
        LinearLayout root = col();
        root.setPadding(px(16), px(16), px(16), px(32));
        sv.addView(root);

        root.addView(text("SiliCool", 26, WHITE, true));
        LinearLayout tabs = row(root);
        tabs.addView(tab1 = button(L.s("Vezérlés", "Control")), weight());
        tabs.addView(tab2 = button(L.s("Terhelésteszt", "Stress test")), weight());
        tab1.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tab(false); } });
        tab2.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tab(true); } });
        root.addView(updateBox = col());
        LinearLayout head = card(root);
        head.addView(state = text("", 15, WHITE, true));
        head.addView(temps = text("", 15, GRAY, false));
        temps.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            final String s = ctl.engine.sensors;
            dialog(L.s("Hőszenzorok – nyers értékek", "Heat sensors, raw values"), s.isEmpty() ? L.s("Nincs olvasható szenzor.", "No readable sensors.") : s, L.s("Másolás", "Copy"), new Runnable() { @Override public void run() {
                ((ClipboardManager) getSystemService(CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("SiliCool", s));
            } });
        } });
        head.addView(note = text("", 14, RED, false));
        head.addView(retry = button(L.s("Kapcsolódás újra", "Reconnect")));
        retry.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { ctl.start(); refresh(); } });

        root.addView(page1 = col());
        stress = new StressPage(this, ctl);
        root.addView(stress.view);
        tab(false);
        root = page1; // innentől minden a Vezérlés fülre kerül
        root.addView(label(L.s("Automata mód", "Auto mode")));
        LinearLayout ac = card(root);
        ac.addView(autoText = text("", 14, WHITE, false));
        ac.addView(autoMode = button(""), wide());
        ac.addView(text(L.s("Napi: böngésző, TikTok, chat – hűvösen\nJáték: magától, játékonként állítható erősséggel\nTöltő: ha a kijelző ki van kapcsolva és töltőn van\nÚjraindítás után kb. fél perccel magától folytatja", "Daily: browsing, TikTok, chat, kept cool\nGame: automatic, strength set per game\nCharging: when the screen is off and it is plugged in\nResumes by itself about 30 seconds after a reboot"), 13, GRAY, false));
        Button autoStart = button(L.s("Automatikus indítás engedélye (Xiaomi)", "Autostart permission (Xiaomi)"));
        ac.addView(autoStart, wide());
        autoStart.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { openAutoStart(); } });
        autoMode.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (locked()) return; clean(); ctl.setAuto(!ctl.turbo.autoRest); } });
        root.addView(profileLabel = label(L.s("Profil kézzel", "Manual profile")));
        LinearLayout row = null;
        int[] order = {Engine.DAILY, Engine.GAMING, Engine.REST, Engine.BALANCED, Engine.ECO, Engine.CUSTOM};
        for (int k = 0; k < order.length; k++) {
            if (k % 3 == 0) row = row(root);
            final int p = order[k], i = p;
            row.addView(profiles[i] = button(name(i)), weight());
            profiles[i].setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { choose(p); } });
        }
        buildTurbo(root);
        buildTweaks(root);
        root.addView(label(L.s("Töltés (csak olvasás)", "Charging (read only)")));
        LinearLayout ck = card(root);
        ck.addView(chargeState = text(L.s("Betöltés…", "Loading…"), 20, WHITE, true));
        ck.addView(chargeText = text("", 14, GRAY, false));
        root.addView(cards = col());
        root.addView(applyBtn = button(L.s("Összes csúszka alkalmazása", "Apply all sliders")), wide());
        applyBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { confirmCustom(); } });
        Button reset = resetBtn = button(L.s("Gyári visszaállítás", "Restore stock"));
        root.addView(reset, wide());
        reset.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (locked()) return; clean(); ctl.applyProfile(Engine.BALANCED, null); } });

        root.addView(limitLabel = label(L.s("Hővédelem: ennél a chiphőfoknál visszavesz", "Heat guard: slows down at this chip temperature")));
        LinearLayout lr = row(root);
        for (int i = 0; i < LIMITS.length; i++) {
            final int t = LIMITS[i];
            lr.addView(limits[i] = button(t + " °C"), weight());
            limits[i].setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (!locked()) ctl.setThreshold(t); } });
        }
        root.addView(text(L.s("Ez az app saját küszöbe, nem a gyári határ. A telefon gyári hővédelme ettől függetlenül mindig működik, az app nem nyúl hozzá.", "This is the app's own limit, not the factory one. The phone's built-in heat protection always works, the app never touches it."), 13, GRAY, false));
        Button diag = button(L.s("Diagnosztika", "Diagnostics"));
        root.addView(diag, wide());
        diag.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { ctl.diagnostics(); } });
        root.addView(accessBtn = button(""), wide());
        accessBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { openWizard(); } });
        Button intro = button(L.s("Bemutató és ellenőrzés", "Tutorial and check"));
        root.addView(intro, wide());
        intro.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { openWizard(); } });
        Button upd = button(L.s("Frissítés keresése most", "Check for updates now"));
        root.addView(upd, wide());
        upd.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { checkUpdate(true); } });
        root.addView(updateToggle = button(""), wide());
        updateToggle.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            prefs().edit().putBoolean("updAuto", !prefs().getBoolean("updAuto", true)).apply();
            updateLabel();
        } });
        updateLabel();
        root.addView(text(L.s("Naponta legfeljebb egyszer megnézi a GitHubon, van-e új verzió. Adatot nem küld a telefonodról, és nem telepít magától.", "Looks for a new version on GitHub at most once a day. It sends no data from your phone and never installs by itself."), 13, GRAY, false));
        Button lang = button(L.en ? "Language: English  •  change" : "Nyelv: magyar  •  váltás"); //L
        root.addView(lang, wide());
        lang.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { stress.stop(""); chooseLang(); } });
        mainView = sv;
        if (!ctl.hasLang()) { ctl.hold = !ctl.engine.ready; chooseLang(); }
        else if (ctl.seenIntro() && ctl.hasAccess()) { ctl.hold = false; setContentView(sv); askNotifications(); }
        else { ctl.hold = !ctl.engine.ready; openWizard(); }
    }

    private SharedPreferences prefs() { return getSharedPreferences("cc", 0); }
    private void updateLabel() {
        boolean on = prefs().getBoolean("updAuto", true);
        updateToggle.setText(on ? L.s("Automatikus frissítéskeresés: BE", "Automatic update check: ON") : L.s("Automatikus frissítéskeresés: KI", "Automatic update check: OFF"));
        paint(updateToggle, on);
    }
    private String version() {
        try { return getPackageManager().getPackageInfo(getPackageName(), 0).versionName; }
        catch (android.content.pm.PackageManager.NameNotFoundException e) { return "0"; }
    }

    private void checkUpdate(final boolean manual) {
        long last = prefs().getLong("updLast", 0), now = System.currentTimeMillis();
        if (checking || (!manual && (!ctl.hasLang() || !prefs().getBoolean("updAuto", true) || (now >= last && now - last < 24 * 3600000L)))) return;
        checking = true;
        new Thread("update") { @Override public void run() {
            Updater.Release r = null;
            boolean ok = false;
            try { r = Updater.check(version()); ok = true; } catch (Exception ignored) { /* nincs net vagy a GitHub nem válaszolt */ }
            final Updater.Release found = r;
            final boolean done = ok;
            runOnUiThread(new Runnable() { @Override public void run() {
                checking = false;
                if (isFinishing()) return;
                if (done) prefs().edit().putLong("updLast", found == null ? System.currentTimeMillis() : 0).apply(); // amíg van új verzió, minden nyitáskor szól
                if (found != null && (manual || !found.version.equals(prefs().getString("updSkip", "")))) showUpdate(found);
                else if (manual) Toast.makeText(MainActivity.this, done ? L.s("Ez a legújabb verzió: ", "You have the latest version: ") + version()
                    : L.s("Nem értem el a GitHubot. Van internet?", "Could not reach GitHub. Are you online?"), Toast.LENGTH_LONG).show();
            } });
        } }.start();
    }

    private void showUpdate(final Updater.Release r) {
        updateBox.removeAllViews();
        LinearLayout k = card(updateBox);
        k.addView(text(L.s("Új frissítés: ", "Update available: ") + r.version, 20, RED, true));
        k.addView(text(L.s("Nálad most: ", "You have: ") + version(), 13, GRAY, false));
        String n = Updater.notes(r.notes, L.en);
        if (!n.isEmpty()) {
            k.addView(text(L.s("Mi változott:", "What changed:"), 15, WHITE, true));
            k.addView(text(n, 14, WHITE, false));
        }
        Button get = button(L.s("Letöltés megnyitása", "Open download"));
        paint(get, true);
        k.addView(get, wide());
        get.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            try { startActivity(new Intent(Intent.ACTION_VIEW, android.net.Uri.parse(r.url))); }
            catch (ActivityNotFoundException e) { Toast.makeText(MainActivity.this, L.s("Nem tudtam megnyitni", "Could not open it"), Toast.LENGTH_LONG).show(); }
        } });
        Button skip = button(L.s("Ezt a verziót kihagyom", "Skip this version"));
        k.addView(skip, wide());
        skip.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { prefs().edit().putString("updSkip", r.version).apply(); updateBox.removeAllViews(); } });
        mainView.smoothScrollTo(0, 0);
    }

    /** Legelső képernyő: nyelv. Szándékosan mindkét nyelven szól. */
    private void chooseLang() {
        LinearLayout k = col();
        k.setFitsSystemWindows(true);
        k.setGravity(Gravity.CENTER);
        k.setPadding(px(28), px(28), px(28), px(28));
        ImageView i = new ImageView(this);
        i.setImageResource(R.mipmap.ic_launcher);
        k.addView(i, new LinearLayout.LayoutParams(px(112), px(112)));
        TextView t = text("SiliCool", 32, WHITE, true);
        t.setGravity(Gravity.CENTER);
        k.addView(t, wide());
        TextView q = text("Válassz nyelvet\nChoose your language", 17, GRAY, false); //L
        q.setGravity(Gravity.CENTER);
        k.addView(q, wide());
        String[] n = {"Magyar", "English"};
        for (int j = 0; j < 2; j++) {
            final boolean en = j == 1;
            Button b = button(n[j]);
            b.setTextSize(18);
            paint(b, L.en == en);
            LinearLayout.LayoutParams p = wide();
            p.topMargin = px(14);
            p.height = px(58);
            k.addView(b, p);
            b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { ctl.setLang(en); recreate(); } });
        }
        setContentView(k);
    }

    private void openWizard() { wizard = new Wizard(this, ctl); setContentView(wizard.view); }

    void closeWizard() {
        wizard = null;
        ctl.setSeenIntro();
        setContentView(mainView);
        if (ctl.hold) { ctl.hold = false; ctl.start(); }
        askNotifications();
        refresh();
    }

    @Override public void onBackPressed() {
        if (wizard == null) super.onBackPressed();
        else if (!wizard.back()) { if (ctl.seenIntro() && ctl.hasAccess()) closeWizard(); else super.onBackPressed(); }
    }

    private void askNotifications() {
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0)
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 1);
    }

    private void tab(boolean second) {
        if (!second) stress.stop(L.s("Leállítva: elhagytad a fület", "Stopped: you left the tab"));
        page1.setVisibility(second ? View.GONE : View.VISIBLE);
        stress.view.setVisibility(second ? View.VISIBLE : View.GONE);
        paint(tab1, !second);
        paint(tab2, second);
    }

    /** Shizuku-módban üzen, és true-t ad: ez a funkció zárolt. */
    private boolean locked() {
        if (!ctl.engine.ready || ctl.engine.canWrite()) return false;
        Toast.makeText(this, L.s("🔒 Root szükséges ehhez a funkcióhoz", "🔒 This feature requires root"), Toast.LENGTH_SHORT).show();
        return true;
    }

    void openShizuku() {
        Intent i = getPackageManager().getLaunchIntentForPackage("moe.shizuku.privileged.api");
        if (i == null) {
            Toast.makeText(this, L.s("Nincs telepítve a Shizuku, megnyitom a letöltését", "Shizuku is not installed, opening its download page"), Toast.LENGTH_LONG).show();
            i = new Intent(Intent.ACTION_VIEW, android.net.Uri.parse("https://shizuku.rikka.app/download/"));
        }
        try { startActivity(i); } catch (ActivityNotFoundException e) { Toast.makeText(this, L.s("Nem tudtam megnyitni", "Could not open it"), Toast.LENGTH_LONG).show(); }
    }

    /** A HyperOS/MIUI külön engedélyhez köti az újraindítás utáni indulást. */
    private void openAutoStart() {
        try { startActivity(new Intent().setComponent(new ComponentName("com.miui.securitycenter", "com.miui.permcenter.autostart.AutoStartManagementActivity"))); return; }
        catch (ActivityNotFoundException ignored) { } catch (SecurityException ignored) { }
        try { startActivity(new Intent(android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS, android.net.Uri.parse("package:" + getPackageName()))); }
        catch (ActivityNotFoundException e) { Toast.makeText(this, L.s("Nem tudtam megnyitni", "Could not open it"), Toast.LENGTH_LONG).show(); }
    }

    private void buildTweaks(LinearLayout root) {
        root.addView(label(L.s("Kijelző és energia", "Display and power")));
        LinearLayout k = card(root);
        k.addView(hzText = text("", 15, WHITE, false));
        LinearLayout r = row(k);
        for (int i = 0; i < HZ.length; i++) {
            final int hz = HZ[i];
            r.addView(hzBtn[i] = button(hz == 0 ? L.s("Gyári", "Stock") : hz + " Hz"), weight());
            hzBtn[i].setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { ctl.setHz(hz); } });
        }
        k.addView(powerBtn = button(""), wide());
        powerBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { ctl.setLowPower(ctl.tweaks.lowPower != 1); } });
        k.addView(text(L.s("Ez root nélkül, Shizukuval is próbálható. A 60 Hz hűvösebb és kíméli az akkut. A fenti szám a kijelző valódi állapota: ha nem változik, a HyperOS nem engedte.", "You can try this without root, using Shizuku. 60 Hz runs cooler and saves battery. The number above is the real display state: if it does not change, the system did not allow it."), 13, GRAY, false));
    }

    private void buildTurbo(LinearLayout root) {
        root.addView(label(L.s("Turbó mód játékokhoz", "Turbo mode for games")));
        LinearLayout k = card(root);
        k.addView(turboText = text("", 14, WHITE, false));
        k.addView(turboBtn = button(""), wide());
        k.addView(gamesBtn = button(""), wide());
        k.addView(modesBtn = button(L.s("Játékok erőssége", "Strength per game")), wide());
        modesBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { pickGameMode(); } });
        k.addView(boostBtn = button(""), wide());
        k.addView(killBtn = button(""), wide());
        k.addView(autoBtn = button(""), wide());
        k.addView(cleanBtn = button(L.s("Takarítás most", "Clean up now")), wide());
        turboBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            if (ctl.turbo.enabled) { ctl.setTurbo(false); return; }
            if (!ctl.engine.canWrite()) { ctl.setTurbo(true); return; }
            dialog(L.s("Turbó mód", "Turbo mode"), L.s("A kiválasztott játékoknál a beállított erősségre vált: Hűvös, Közepes vagy Erős. Az Erős jobban melegíti és meríti a telefont. Kilépéskor visszaáll az előző profil.", "Switches to the strength you set for each selected game: Cool, Medium or Strong. Strong heats and drains the phone more. The previous profile returns when you exit."), L.s("Bekapcsolom", "Turn on"), new Runnable() { @Override public void run() { ctl.setTurbo(true); } });
        } });
        gamesBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { pick(true); } });
        killBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { pick(false); } });
        boostBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (!locked()) ctl.setBoost(!ctl.turbo.boost); } });
        autoBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { ctl.setAutoClean(!ctl.turbo.autoClean); } });
        cleanBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            if (ctl.turbo.kill.isEmpty()) pick(false); else ctl.cleanNow();
        } });
        k.addView(text(L.s("A leállított app nem küld értesítést, amíg újra meg nem nyitod. Üzenetküldőt és ébresztőt ne jelölj be.", "A stopped app sends no notifications until you open it again. Do not select messengers or alarm apps."), 13, GRAY, false));
    }

    private static final int[] MODES = {Engine.REST, Engine.MEDIUM, Engine.GAMING};
    private static String modeName(int m) { return m == Engine.REST ? L.s("Hűvös", "Cool") : m == Engine.GAMING ? L.s("Erős", "Strong") : L.s("Közepes", "Medium"); }

    private String appName(String p) {
        try { return getPackageManager().getApplicationLabel(getPackageManager().getApplicationInfo(p, 0)).toString(); }
        catch (android.content.pm.PackageManager.NameNotFoundException e) { return null; }
    }

    private void pickGameMode() {
        if (locked()) return;
        final List<String> pk = new ArrayList<String>();
        List<String> names = new ArrayList<String>();
        for (String p : new TreeSet<String>(ctl.turbo.games)) {
            String n = appName(p);
            if (n == null) continue; // nincs telepítve
            pk.add(p);
            names.add(n + ":  " + modeName(ctl.turbo.modeOf(p)));
        }
        if (pk.isEmpty()) { Toast.makeText(this, L.s("Előbb válassz ki legalább egy játékot", "Select at least one game first"), Toast.LENGTH_LONG).show(); return; }
        new AlertDialog.Builder(this).setTitle(L.s("Melyik játék erősségét állítod?", "Which game do you want to set?"))
            .setItems(names.toArray(new String[0]), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { pickMode(pk.get(w)); } })
            .setNegativeButton(L.s("Bezárás", "Close"), null).show();
    }

    private void pickMode(final String p) {
        int now = 0;
        for (int i = 0; i < MODES.length; i++) if (MODES[i] == ctl.turbo.modeOf(p)) now = i;
        String[] items = {L.s("Hűvös – minimumon, a legkevesebb hő", "Cool: lowest limits, least heat"), L.s("Közepes – több erő, mérsékelt hő", "Medium: more power, moderate heat"), L.s("Erős – teljes GPU, melegszik", "Strong: full GPU, gets hot")};
        new AlertDialog.Builder(this).setTitle(appName(p)).setSingleChoiceItems(items, now, new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
            ctl.setMode(p, MODES[w]);
            d.dismiss();
            pickGameMode();
        } }).setNegativeButton(L.s("Mégse", "Cancel"), null).show();
    }

    /** Alkalmazásválasztó. Leállításhoz csak telepített (nem rendszer-) appok jelennek meg. */
    private void pick(final boolean games) {
        final Set<String> sel = new HashSet<String>(games ? ctl.turbo.games : ctl.turbo.kill);
        new Thread() { @Override public void run() {
            final TreeMap<String, String> apps = new TreeMap<String, String>();
            String ime = String.valueOf(android.provider.Settings.Secure.getString(getContentResolver(), "default_input_method"));
            for (ResolveInfo r : getPackageManager().queryIntentActivities(new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER), 0)) {
                String p = r.activityInfo.packageName;
                boolean sys = (r.activityInfo.applicationInfo.flags & ApplicationInfo.FLAG_SYSTEM) != 0;
                if (p.equals(getPackageName()) || !Turbo.PKG.matcher(p).matches()) continue;
                if (!games && (sys || p.contains("magisk") || ime.startsWith(p + "/") || ctl.turbo.games.contains(p))) continue;
                apps.put((sel.contains(p) ? "0" : "1") + r.loadLabel(getPackageManager()).toString().toLowerCase() + "\n" + p, r.loadLabel(getPackageManager()) + "\n" + p);
            }
            runOnUiThread(new Runnable() { @Override public void run() { if (!isFinishing()) showPicker(games, sel, apps.values()); } });
        } }.start();
    }

    private void showPicker(final boolean games, final Set<String> sel, Collection<String> apps) {
        final String[] pk = new String[apps.size()], names = new String[apps.size()];
        boolean[] on = new boolean[pk.length];
        int i = 0;
        for (String a : apps) {
            int cut = a.lastIndexOf('\n');
            names[i] = a.substring(0, cut);
            pk[i] = a.substring(cut + 1);
            on[i] = sel.contains(pk[i]);
            i++;
        }
        sel.retainAll(Arrays.asList(pk)); // a törölt appok kiesnek
        new AlertDialog.Builder(this).setTitle(games ? L.s("Játékok Turbóhoz", "Games for Turbo") : L.s("Leállítandó appok", "Apps to stop"))
            .setMultiChoiceItems(names, on, new DialogInterface.OnMultiChoiceClickListener() {
                @Override public void onClick(DialogInterface d, int w, boolean c) { if (c) sel.add(pk[w]); else sel.remove(pk[w]); }
            }).setNegativeButton(L.s("Mégse", "Cancel"), null)
            .setPositiveButton(L.s("Mentés", "Save"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { ctl.setApps(games, sel); } }).show();
    }

    @Override protected void onResume() { super.onResume(); ctl.attach(this); refresh(); checkUpdate(false); }
    @Override protected void onPause() { stress.stop(L.s("Leállítva: kiléptél az appból", "Stopped: you left the app")); ctl.detach(); super.onPause(); }

    @Override public void onUpdate(String msg) {
        if (msg != null && msg.startsWith("CHECK")) {
            if (wizard != null) wizard.update(msg.substring(5));
            msg = null;
        } else if (wizard != null) wizard.update(null);
        if (msg != null && msg.startsWith("DIAG")) showDiag(msg.substring(4));
        else if (msg != null) Toast.makeText(this, msg, Toast.LENGTH_LONG).show();
        refresh();
        stress.sample();
    }

    private void choose(final int p) {
        if (!ctl.engine.ready || locked()) return;
        if (p == Engine.CUSTOM) { confirmCustom(); return; }
        if (p == Engine.GAMING && !ctl.seenWarning()) {
            dialog(L.s("Játék profil", "Game profile"), L.s("Magasabban tartja a minimum órajelet, ezért a telefon jobban melegszik és gyorsabban merül. A CPU legfelső, legmelegebb tartományát kihagyja.", "Keeps the minimum clock higher, so the phone gets hotter and drains faster. It skips the hottest top range of the CPU."), L.s("Bekapcsolom", "Turn on"), new Runnable() {
                @Override public void run() { ctl.setSeenWarning(); clean(); ctl.applyProfile(p, null); }
            });
            return;
        }
        clean();
        ctl.applyProfile(p, null);
    }

    private void clean() { for (Card c : views.values()) c.dirty = false; }
    private boolean anyDirty() { for (Card c : views.values()) if (c.dirty) return true; return false; }

    /** Csak ezt az egy egységet módosítja, a többi marad, ahogy most van. */
    private void applyOne(Engine.Domain d, Card c) {
        Map<String, Engine.Limit> m = new LinkedHashMap<String, Engine.Limit>(), now = ctl.engine.desired;
        for (Engine.Domain x : shown) {
            if (!x.controllable()) continue;
            Engine.Limit l = now == null ? null : now.get(x.id);
            m.put(x.id, x == d ? new Engine.Limit(d.freqs[c.bar.lo], d.freqs[c.bar.hi]) : l != null ? l : new Engine.Limit(x.lo(), x.hi()));
        }
        c.dirty = false;
        ctl.applyProfile(Engine.CUSTOM, m);
    }

    private void confirmCustom() {
        if (!ctl.engine.ready || shown == null || locked()) return;
        final Map<String, Engine.Limit> m = new LinkedHashMap<String, Engine.Limit>();
        StringBuilder s = new StringBuilder();
        for (Engine.Domain d : shown) {
            Card c = views.get(d.id);
            if (c == null || c.bar == null) continue;
            m.put(d.id, new Engine.Limit(d.freqs[c.bar.lo], d.freqs[c.bar.hi]));
            s.append(d.title).append(": ").append(range(d, c.bar)).append('\n');
        }
        if (m.isEmpty()) { Toast.makeText(this, L.s("Ezen a telefonon nincs állítható egység", "Nothing is adjustable on this phone"), Toast.LENGTH_LONG).show(); return; }
        dialog(L.s("Egyéni értékek beírása", "Apply custom values"), s.toString(), L.s("Alkalmaz", "Apply"), new Runnable() {
            @Override public void run() { clean(); ctl.applyProfile(Engine.CUSTOM, m); }
        });
    }

    void dialog(String title, String body, String yes, final Runnable r) {
        new AlertDialog.Builder(this).setTitle(title).setMessage(body).setNegativeButton(L.s("Mégse", "Cancel"), null)
            .setPositiveButton(yes, new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { r.run(); } }).show();
    }

    private void showDiag(final String s) {
        dialog(L.s("Diagnosztika", "Diagnostics"), s, L.s("Másolás", "Copy"), new Runnable() { @Override public void run() {
            ((ClipboardManager) getSystemService(CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("SiliCool", s));
        } });
    }

    private void refresh() {
        Engine e = ctl.engine;
        boolean ok = e.ready && ctl.error == null;
        state.setText(ctl.connecting ? (ctl.shizuku ? L.s("Kapcsolódás a Shizukuhoz…", "Connecting to Shizuku…") : L.s("Root kérése… nézd a Magisk ablakát", "Requesting root… check the Magisk prompt")) : ok ? (e.canWrite() ? (ctl.shizuku ? L.s("Shizuku (root joggal)", "Shizuku (with root)") : "Root") + "  •  " + name(ctl.profile) : L.s("Shizuku  •  korlátozott mód", "Shizuku  •  limited mode")) : (ctl.shizuku ? L.s("Shizuku: nincs kapcsolat", "Shizuku: not connected") : L.s("Root: nem elérhető", "Root: not available")));
        temps.setText("CPU " + deg(e.cpuTemp) + (Float.isNaN(e.cpuAvg) ? "" : L.s("  (magok átlaga ", "  (core average ") + deg(e.cpuAvg) + ")")
            + "\nGPU " + (!Float.isNaN(e.gpuTemp) ? deg(e.gpuTemp) : Float.isNaN(e.gpuLast) ? L.s("pihen", "idle") : L.s("pihen (utoljára ", "idle (last ") + deg(e.gpuLast) + ")")
            + L.s("\nKoppints ide az összes szenzorért", "\nTap here for all sensors"));
        String n = ctl.error != null ? ctl.error : e.throttled ? L.s("Hővédelem aktív: visszavettem a teljesítményt, amíg lehűl.", "Heat guard active: performance reduced until it cools down.") : "";
        note.setText(n);
        note.setVisibility(n.isEmpty() ? View.GONE : View.VISIBLE);
        retry.setVisibility(ctl.error != null && !ctl.connecting ? View.VISIBLE : View.GONE);
        for (int i = 0; i < profiles.length; i++) { paint(profiles[i], ok && ctl.profile == i); profiles[i].setEnabled(ok); }
        boolean auto = ctl.turbo.autoRest;
        autoMode.setText(auto ? L.s("Automata: BE", "Auto: ON") : L.s("Automata: KI", "Auto: OFF")); paint(autoMode, auto); autoMode.setEnabled(ok);
        autoText.setText(!auto ? L.s("Kikapcsolva", "Off") : ctl.turbo.active ? L.s("Most: Játék, ", "Now: Game, ") + modeName(ctl.turbo.mode) : ctl.turbo.resting ? L.s("Most: Töltő", "Now: Charging") : L.s("Most: ", "Now: ") + name(ctl.profile));
        for (int i = 0; i < limits.length; i++) paint(limits[i], e.threshold == LIMITS[i]);
        boolean lock = ok && !e.canWrite();
        String need = lock ? L.s("  🔒 Root szükséges", "  🔒 Root required") : "";
        if (lock) autoText.setText(L.s("🔒 Root szükséges", "🔒 Root required"));
        profileLabel.setText(L.s("Profil kézzel", "Manual profile") + need);
        limitLabel.setText(L.s("Hővédelem: ennél a chiphőfoknál visszavesz", "Heat guard: slows down at this chip temperature") + need);
        for (Button b : profiles) { b.setAlpha(lock ? .4f : 1); if (lock) paint(b, false); }
        for (Button b : limits) { b.setAlpha(lock ? .4f : 1); if (lock) paint(b, false); }
        for (Button b : new Button[]{autoMode, resetBtn, modesBtn, boostBtn, applyBtn}) b.setAlpha(lock ? .4f : 1);
        accessBtn.setText(L.s("Hozzáférés: ", "Access: ") + (ctl.shizuku ? "Shizuku" : "Root") + L.s("  •  váltás", "  •  change"));
        hzText.setText(L.s("Kijelző most: ", "Display now: ") + Math.round(getWindowManager().getDefaultDisplay().getRefreshRate()) + " Hz");
        for (int i = 0; i < HZ.length; i++) { paint(hzBtn[i], ctl.hz() == HZ[i]); hzBtn[i].setEnabled(ok); }
        int lp = ctl.tweaks.lowPower;
        powerBtn.setText(L.s("Energiatakarékos mód: ", "Battery saver: ") + (lp == 1 ? L.s("BE", "ON") : lp == 0 ? L.s("KI", "OFF") : "?")); paint(powerBtn, lp == 1); powerBtn.setEnabled(ok);
        paint(applyBtn, anyDirty());
        applyBtn.setEnabled(ok);
        Turbo t0 = ctl.turbo;
        turboText.setText(t0.enabled ? t0.status + (t0.boostStatus.isEmpty() ? "" : "\n" + t0.boostStatus) : L.s("Kikapcsolva", "Off"));
        turboBtn.setText(t0.enabled ? L.s("Turbó: BE", "Turbo: ON") : L.s("Turbó: KI", "Turbo: OFF")); paint(turboBtn, t0.enabled);
        gamesBtn.setText(L.s("Játékok kiválasztása (", "Select games (") + t0.games.size() + ")");
        boostBtn.setText(t0.boost ? L.s("Játék-elsőbbség (Erős módban): BE", "Game priority (in Strong): ON") : L.s("Játék-elsőbbség: KI", "Game priority: OFF")); paint(boostBtn, t0.boost);
        modesBtn.setText(L.s("Játékok erőssége", "Strength per game") + (ok && !e.canWrite() ? L.s("  🔒 Root szükséges", "  🔒 Root required") : ""));
        if (ok && !e.canWrite()) { boostBtn.setText(L.s("Játék-elsőbbség  🔒 Root szükséges", "Game priority  🔒 Root required")); paint(boostBtn, false); }
        killBtn.setText(L.s("Leállítandó appok (", "Apps to stop (") + t0.kill.size() + ")");
        autoBtn.setText(t0.autoClean ? L.s("Automatikus takarítás: BE", "Automatic cleanup: ON") : L.s("Automatikus takarítás: KI", "Automatic cleanup: OFF")); paint(autoBtn, t0.autoClean);
        turboBtn.setEnabled(ok); cleanBtn.setEnabled(ok);
        if (!e.ready) return;
        if (!ctl.charge.state.isEmpty()) { chargeState.setText(ctl.charge.summary()); chargeText.setText(ctl.charge.details()); }
        else chargeState.setText(L.s("Nincs adat", "No data"));
        if (shown != e.domains) build(e.domains);
        for (Engine.Domain d : shown) {
            Card c = views.get(d.id);
            c.freq.setText(d.cur > 0 ? ghz(d, d.cur) + "  •  " + d.mhz(d.cur) + " MHz" + (d.gpu && !d.moved ? "  (?)" : "") : L.s("nincs adat", "no data"));
            c.use.setText(d.usage < 0 ? L.s("Terhelés: nincs adat", "Load: no data") : L.s("Terhelés: ", "Load: ") + d.usage + "%");
            c.load.setProgress(Math.max(0, d.usage));
            if (d.freqs.length > 0 && d.max > 0) {
                c.live.set(d.min, d.max, d.cur, d.hi());
                boolean changed = d.min > d.lo() || d.max < d.hi();
                c.clock.setText((changed ? L.s("Most ez él: ", "Active now: ") : L.s("Most ez él (gyári): ", "Active now (stock): ")) + ghz(d, d.min) + " – " + ghz(d, d.max)
                    + (d.cur > 0 ? L.s("  •  most a max ", "  •  now at ") + Math.round(100.0 * d.cur / d.max) + L.s("%-án", "% of max") : ""));
            } else c.clock.setText(L.s("Órajel-tartomány: nincs adat", "Clock range: no data"));
            c.status.setText(d.status);
            c.status.setTextColor(d.status.startsWith("✗") || d.status.startsWith("⚠") ? RED : GRAY);
            if (c.bar != null && !c.dirty) {
                Engine.Limit t = e.desired == null ? null : e.desired.get(d.id);
                c.bar.set(t == null ? 0 : Math.max(0, d.indexOf(t.min)), t == null ? d.freqs.length - 1 : Math.max(0, d.indexOf(t.max)));
                labels(d, c);
                paint(c.apply, true);
            }
        }
    }

    private void build(List<Engine.Domain> ds) {
        shown = ds;
        cards.removeAllViews();
        views.clear();
        if (ds.isEmpty()) cards.addView(text(ctl.engine.canWrite() ? L.s("Nem találtam olvasható CPU/GPU-felületet a kernelben.", "No readable CPU/GPU interface found in the kernel.") : L.s("🔒 A CPU és a GPU adataihoz root szükséges", "🔒 CPU and GPU data require root"), 15, RED, false));
        for (final Engine.Domain d : ds) {
            final Card c = new Card();
            LinearLayout k = card(cards);
            k.addView(text(d.title, 15, RED, true));
            k.addView(c.freq = text("", 26, WHITE, true));
            k.addView(c.use = text("", 13, GRAY, false));
            c.load = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
            c.load.setMax(100);
            k.addView(c.load, wide());
            k.addView(c.clock = text("", 13, GRAY, false), wide());
            k.addView(c.live = new ClockBar(this));
            k.addView(c.range = text(d.cur < 0 && d.min < 0 ? ctl.engine.canWrite() ? L.s("Nem sikerült kiolvasni – küldd el a diagnosztikát.", "Could not read it. Please send the diagnostics.") : L.s("🔒 Root szükséges az olvasáshoz is", "🔒 Root required even to read this") : !ctl.engine.canWrite() ? L.s("🔒 Root szükséges a módosításhoz", "🔒 Root required to change this") : L.s("Olvasható, de nincs hozzá frekvencialista vagy írható korlát.", "Readable, but it has no frequency list or writable limit."), 15, WHITE, false));
            if (d.controllable() && ctl.engine.canWrite()) {
                c.bar = new RangeBar(this);
                c.bar.setup(d.freqs.length, d.maxFloorIndex());
                c.bar.setContentDescription(d.title + L.s(" minimum és maximum órajel", " minimum and maximum clock"));
                c.bar.listener = new RangeBar.OnChange() { @Override public void changed() {
                    c.dirty = true;
                    labels(d, c);
                    paint(c.apply, true);
                    paint(applyBtn, true);
                } };
                k.addView(c.bar, wide());
                LinearLayout mm = row(k);
                mm.addView(c.minBtn = button(""), weight());
                mm.addView(c.maxBtn = button(""), weight());
                k.addView(c.apply = button(L.s("Alkalmaz", "Apply")), wide());
                c.apply.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { applyOne(d, c); } });
                c.minBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { choose(d, c, true); } });
                c.maxBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { choose(d, c, false); } });
            }
            k.addView(c.status = text("", 13, GRAY, false));
            views.put(d.id, c);
        }
    }

    /** Pontos érték választása listából. */
    private void choose(final Engine.Domain d, final Card c, final boolean min) {
        final int from = min ? 0 : Math.max(c.bar.lo, d.maxFloorIndex()), to = min ? c.bar.hi : d.freqs.length - 1;
        String[] items = new String[to - from + 1];
        for (int i = 0; i < items.length; i++) items[i] = ghz(d, d.freqs[from + i]) + "   (" + d.mhz(d.freqs[from + i]) + " MHz)";
        new AlertDialog.Builder(this).setTitle(d.title + (min ? " – minimum" : " – maximum"))
            .setSingleChoiceItems(items, (min ? c.bar.lo : c.bar.hi) - from, new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface g, int w) {
                c.dirty = true;
                if (min) c.bar.set(from + w, c.bar.hi); else c.bar.set(c.bar.lo, from + w);
                labels(d, c);
                paint(applyBtn, true);
                g.dismiss();
            } }).setNegativeButton(L.s("Mégse", "Cancel"), null).show();
    }

    private void labels(Engine.Domain d, Card c) {
        c.range.setText(c.dirty ? L.s("Erre állítom – MÉG NEM ÉL!", "New setting, NOT ACTIVE YET!") : L.s("Erre állítom", "New setting"));
        c.range.setTextColor(c.dirty ? RED : WHITE);
        c.apply.setVisibility(c.dirty ? View.VISIBLE : View.GONE);
        c.minBtn.setText("Min: " + ghz(d, d.freqs[c.bar.lo]));
        c.maxBtn.setText("Max: " + ghz(d, d.freqs[c.bar.hi]));
    }
    static String ghz(Engine.Domain d, long v) { return String.format(L.loc(), "%.2f GHz", d.mhz(v) / 1000.0); }
    private static String range(Engine.Domain d, RangeBar b) { return ghz(d, d.freqs[b.lo]) + " – " + ghz(d, d.freqs[b.hi]); }
    static String deg(float t) { return Float.isNaN(t) ? L.s("nincs adat", "no data") : String.format(L.loc(), "%.1f °C", t); }

    // --- apró felületépítők ---
    int px(float v) { return Math.round(v * dp); }
    LinearLayout col() { LinearLayout l = new LinearLayout(this); l.setOrientation(LinearLayout.VERTICAL); return l; }
    LinearLayout row(LinearLayout parent) { LinearLayout l = new LinearLayout(this); parent.addView(l, wide()); return l; }
    LinearLayout.LayoutParams wide() { LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2); p.topMargin = px(8); return p; }
    LinearLayout.LayoutParams weight() { LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, -2, 1); p.setMargins(px(3), 0, px(3), 0); return p; }
    LinearLayout card(LinearLayout parent) {
        LinearLayout l = col();
        l.setPadding(px(16), px(14), px(16), px(14));
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{0x30FFFFFF, 0x12FFFFFF});
        g.setCornerRadius(px(20));
        g.setStroke(px(1), 0x33FFFFFF);
        l.setBackground(g);
        LinearLayout.LayoutParams p = wide();
        p.topMargin = px(12);
        parent.addView(l, p);
        return l;
    }
    TextView text(String s, int sp, int color, boolean bold) {
        TextView t = new TextView(this);
        t.setText(s); t.setTextSize(sp); t.setTextColor(color);
        if (bold) t.setTypeface(Typeface.DEFAULT_BOLD);
        t.setPadding(0, px(2), 0, px(2));
        return t;
    }
    TextView label(String s) { TextView t = text(s, 14, GRAY, true); t.setPadding(0, px(20), 0, 0); return t; }
    Button button(String s) {
        Button b = new Button(this);
        b.setText(s); b.setAllCaps(false); b.setTextSize(14); b.setTextColor(WHITE); b.setSingleLine(true);
        b.setMinWidth(0); b.setMinimumWidth(0); b.setPadding(px(4), 0, px(4), 0);
        b.setStateListAnimator(null);
        paint(b, false);
        return b;
    }
    void paint(Button b, boolean on) {
        if (Boolean.valueOf(on).equals(b.getTag())) return;
        b.setTag(on);
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(px(14));
        g.setColor(on ? 0xFFC92A2A : 0x22FFFFFF);
        b.setBackground(g);
    }
}
