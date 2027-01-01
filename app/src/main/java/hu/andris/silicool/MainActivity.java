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

public final class MainActivity extends Page implements Controller.Listener {
    private static final int RED = 0xFFFF3B3B, GRAY = 0xFFA4A9B4;
    static String name(int p) {
        String[] hu = {"Eco", "Gyári", "Játék", "Egyéni", "Napi", "Töltő", "Közepes"}, en = {"Eco", "Stock", "Game", "Custom", "Daily", "Charging", "Medium"}, es = {"Eco", "De fábrica", "Juego", "Personal", "Diario", "Carga", "Medio"}; //L
        return (L.es ? es : L.en ? en : hu)[p];
    }
    private static final int[] LIMITS = {70, 75, 80, 85};

    private static final class Card { boolean dirty; Button apply; TextView freq, use, clock, range, status; Button minBtn, maxBtn; RangeBar bar; ProgressBar load; ClockBar live; }
    private static final class CoreCard {
        TextView freq, use; ProgressBar load; Button toggle;
        String shownFreq = "", shownUse = "", shownBtn = ""; int shownLoad = -1; // az utoljára kiírt érték
    }

    private Controller ctl;
    private LinearLayout cards;
    private TextView state, temps, note;
    private Button retry, applyBtn;
    private final Button[] profiles = new Button[6];
    private final Button[] limits = new Button[LIMITS.length];
    private final Map<String, Card> views = new HashMap<String, Card>();
    private final Map<Integer, CoreCard> coreViews = new HashMap<Integer, CoreCard>();
    private List<Engine.Domain> shown;
    private Button turboBtn, gamesBtn, modesBtn, boostBtn, killBtn, autoBtn, cleanBtn;
    private TextView turboText, chargeState, chargeText;
    private Button autoMode;
    private TextView autoText;
    private LinearLayout page1;
    private UpdatePage upd;
    /** A Frissítés teljes képernyős ablaka, ha nyitva van. */
    private FrameLayout updWin;
    /** Értesítésből nyitott frissítési ablak: a bejelentkezés után nyílik meg. */
    private boolean pendingUpdate;
    private boolean checking;
    private StressPage stress;
    private final Button[] nav = new Button[7];
    private LinearLayout profilePage;
    // oldalak: az első öt az alsó menüsor, a többi a kezdőlapról és az Eszközökből nyílik
    private static final int HOME = 0, CONTROL = 1, MODULES = 2, TOOLS = 3, PROFILES = 4, GAMING = 5, SETTINGS = 6, TEST = 7, TUNE = 8, UPDATE = 9, PROFILE = 10, SECURITY = 11, STATS = 12, NOTIF = 13;
    private LinearLayout npuBox;
    private TextView npuText;
    private LinearLayout homePage, controlPage, toolsPage, profilesPage, gamingPage, tunePage, subHead, cpuBox, gpuBox, thermalBox, modulesTab, updateTab, notifPage;
    private TextView subTitle, cpuStat, gpuStat, batStat, ramStat, storStat, legend, badge, tempStat, turboPill;
    private TextView gFps, gCpu, gGpu, gTemp, gPill;
    private Ui4.Ring ring;
    private MiniRing cpuRing, gpuRing, ramRing;
    private Ui4.LoadChart loads;
    private Ui4.Row activeRow, turboRow, autoRow, turboHome;
    private LinearLayout quickRow;
    private final android.graphics.drawable.Drawable[] navDr = new android.graphics.drawable.Drawable[7];
    private Button[] segs;
    private static int seg;
    private View pill;
    private static int openTab; // témaváltáskor ugyanott maradjunk
    private LinearLayout page3, head, securityPage, statsPage;
    private View shell;
    private int level;
    private Chart heat;
    private TextView heatText, rawText;
    private TextView profileLabel, limitLabel, hzText;
    private final Button[] hzBtn = new Button[3];
    private static final int[] HZ = {0, 60, 120};
    private Button powerBtn, resetBtn;
    private Button[] accessBtns;
    private View statusDot;
    private TextView statusText;
    private ScrollView mainView;
    private Wizard wizard;
    private boolean refused; // az aláírás-ellenőrzés elutasította: a többi életciklus-hívás ne építse fel a nézetet

    @Override protected void onCreate(Bundle b) {
        ctl = Controller.get(this);
        Theme.load(prefs());
        setTheme(Theme.style());
        super.onCreate(b);
        if (!Integrity.genuine(this)) { refused = true; Integrity.refuse(this); finish(); return; }
        getWindow().setStatusBarColor(Theme.bg());
        getWindow().setNavigationBarColor(Theme.bg());
        getSharedPreferences("cc", 0).edit().putInt(BootReceiver.TRY, 0).apply();
        Coins coins = CoinStore.of(prefs());
        coins.adopt(Theme.color, Theme.gray);
        if (coins.daily(Coins.today())) Toast.makeText(this, L.s3("+" + Coins.DAILY + " coin a mai bejelentkezésért", "+" + Coins.DAILY + " coins for signing in today", "+" + Coins.DAILY + " monedas por iniciar sesión hoy"), Toast.LENGTH_SHORT).show();
        TempSampler.schedule(this);
        maybeAskAlfa();
        level = ctl.level();
        ScrollView sv = new ScrollView(this);
        LinearLayout sh = col();
        sh.setFitsSystemWindows(true);
        sh.setBackground(Theme.background(this));
        sh.addView(sv, new LinearLayout.LayoutParams(-1, 0, 1));
        FrameLayout frame = new FrameLayout(this);
        frame.setBackgroundColor(Theme.bg());
        frame.addView(sh, new FrameLayout.LayoutParams(-1, -1));
        shell = frame;
        LinearLayout root = col();
        root.setPadding(px(16), px(16), px(16), px(150));
        sv.addView(root);

        // 5.0 fejléc: logó, SiliCool 5.0, PRE-BETA, az oldal neve, értesítés és beállítások ikon
        subHead = row(root);
        subHead.setGravity(Gravity.CENTER_VERTICAL);
        subHead.setPadding(0, px(6), 0, px(10));
        ImageView logo = new ImageView(this);
        logo.setImageResource(R.drawable.icon);
        subHead.addView(logo, new LinearLayout.LayoutParams(px(46), px(46)));
        LinearLayout hb = col();
        hb.setPadding(px(10), 0, 0, 0);
        LinearLayout brandRow = row(hb);
        brandRow.setGravity(Gravity.CENTER_VERTICAL);
        android.text.SpannableString brand = new android.text.SpannableString("SiliCool 5.0");
        brand.setSpan(new android.text.style.ForegroundColorSpan(Theme.accent()), 9, 12, 0);
        TextView bt = text("", 20, WHITE, true);
        bt.setText(brand);
        brandRow.addView(bt);
        TextView pre = text("PRE-BETA", 9, WHITE, true);
        pre.setPadding(px(7), px(2), px(7), px(2));
        GradientDrawable pg = new GradientDrawable();
        pg.setCornerRadius(px(9));
        pg.setColor(Theme.solid());
        pre.setBackground(pg);
        LinearLayout.LayoutParams pl = new LinearLayout.LayoutParams(-2, -2);
        pl.setMargins(px(8), 0, 0, 0);
        brandRow.addView(pre, pl);
        subTitle = text("", 13, GRAY, false);
        hb.addView(subTitle);
        subHead.addView(hb, new LinearLayout.LayoutParams(0, -2, 1));
        subHead.addView(headerIcon(R.drawable.i4_bell, L.s("Értesítések", "Notifications"), NOTIF));
        subHead.addView(headerIcon(R.drawable.i4_gear, L.s("Beállítások", "Settings"), SETTINGS));
        homePage = col();
        root.addView(homePage);
        LinearLayout bar = col();
        bar.setOrientation(LinearLayout.HORIZONTAL);
        glass(bar, 32);
        bar.setPadding(px(3), px(6), px(3), px(6));
        LinearLayout.LayoutParams bp = new LinearLayout.LayoutParams(-1, -2);
        bp.setMargins(px(14), px(4), px(14), px(12));
        sv.setVerticalFadingEdgeEnabled(true); // a tartalom puhán tűnik el a menüsor fölött
        sv.setFadingEdgeLength(px(36));
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout pill = new LinearLayout(this);
        this.pill = pill;
        pill.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { seg = 0; tab(CONTROL); } });
        pill.setGravity(Gravity.CENTER_VERTICAL);
        glass(pill, 22);
        pill.setPadding(px(16), px(9), px(16), px(9));
        pill.addView(statusDot = new View(this), new LinearLayout.LayoutParams(px(9), px(9)));
        statusText = text("", 13, WHITE, false);
        statusText.setPadding(px(10), 0, 0, 0);
        statusText.setSingleLine(true);
        statusText.setEllipsize(android.text.TextUtils.TruncateAt.END);
        pill.addView(statusText);
        LinearLayout.LayoutParams pp = new LinearLayout.LayoutParams(-1, -2);
        pp.setMargins(px(14), px(4), px(14), px(4));
        sh.addView(pill, pp);
        sh.addView(bar, bp);
        // 5.0: alsó sáv, pontosan 7 főmenü: Kezdőlap, Chip, Gaming, Statisztika, Modulok, Frissítés, Profil
        String[] names = {L.s("Kezdőlap", "Home"), "Chip", "Gaming", L.s("Statisztika", "Stats"), L.s("Modulok", "Modules"), L.s("Frissítés", "Update"), L.s("Profil", "Profile")};
        int[] icons = {R.drawable.i4_home, R.drawable.i4_cpu, R.drawable.i4_game, R.drawable.i4_pulse, R.drawable.i4_modules, R.drawable.i4_reset, R.drawable.i4_user};
        final int[] targets = {HOME, CONTROL, GAMING, STATS, MODULES, UPDATE, PROFILE};
        for (int i = 0; i < nav.length; i++) {
            final int t = targets[i];
            bar.addView(nav[i] = button(names[i]), weight());
            nav[i].setTextSize(9);
            nav[i].setPadding(px(0), px(6), px(0), px(5));
            nav[i].setCompoundDrawablePadding(px(3));
            nav[i].setMinimumHeight(px(60));
            android.graphics.drawable.Drawable ic = getResources().getDrawable(icons[i]).mutate();
            ic.setBounds(0, 0, px(22), px(22));
            navDr[i] = ic;
            nav[i].setCompoundDrawables(null, ic, null, null);
            nav[i].setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tab(t); } });
        }
        root.addView(controlPage = col());
        buildChipHero(controlPage);
        segs = segmented(controlPage, new String[]{"CPU", "GPU", "NPU / AI", L.s("Rendszer", "System")}, seg, new Pick() { @Override public void pick(int i) { seg = i; showSeg(); } });
        head = card(controlPage);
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

        cards = col();
        controlPage.addView(cards);
        cards.addView(cpuBox = col());
        cards.addView(gpuBox = col());
        controlPage.addView(thermalBox = col());
        controlPage.addView(npuBox = col());
        buildPerformance(controlPage);
        LinearLayout nb = card(npuBox);
        nb.addView(npuText = text("", 13, GRAY, false));
        npuText.setTextIsSelectable(true);
        Button again = button(L.s("Újraolvasás", "Read again"));
        paint(again, false);
        npuBox.addView(again, wide());
        again.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { readNpu(); } });
        root.addView(page1 = col()); // rejtett gyűjtő, a régi elemeknek
        root.addView(profilesPage = col());
        root.addView(gamingPage = col());
        root.addView(profilePage = col());
        root.addView(securityPage = col());
        buildSecurityPlaceholder(securityPage);
        root.addView(statsPage = col());
        buildStatsPage(statsPage);
        root.addView(modulesTab = col());
        buildModulesTab(modulesTab);
        root.addView(updateTab = col());
        root.addView(notifPage = col());
        buildNotifPage(notifPage);
        root.addView(tunePage = col());
        root.addView(toolsPage = col());
        stress = new StressPage(this, ctl);
        root.addView(stress.view);
        root.addView(page3 = col());
        upd = new UpdatePage(this, ctl); // a nézete a Frissítés ablakban jelenik meg, lásd openUpdateWindow()
        mainView = sv;

        buildProfiles(profilesPage);
        buildGaming(gamingPage);
        buildProfile(profilePage);
        buildTweaks(tunePage);
        tunePage.addView(label(L.s("Töltés (csak olvasás)", "Charging (read only)")));
        LinearLayout ck = card(tunePage);
        ck.addView(chargeState = text(L.s("Betöltés…", "Loading…"), 20, WHITE, true));
        ck.addView(chargeText = text("", 14, GRAY, false));

        controlPage.addView(applyBtn = button(L.s("Összes csúszka alkalmazása", "Apply all sliders")), 3, wide());
        applyBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { confirmCustom(); } });
        Button reset = resetBtn = button(L.s("Gyári visszaállítás", "Restore stock"));
        controlPage.addView(reset, wide());
        reset.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (locked()) return; clean(); ctl.applyProfile(Engine.BALANCED, null); } });

        thermalBox.addView(limitLabel = label(L.s("Hővédelem: ennél a chiphőfoknál visszavesz", "Heat guard: slows down at this chip temperature")));
        LinearLayout lr = row(thermalBox);
        for (int i = 0; i < LIMITS.length; i++) {
            final int t = LIMITS[i];
            lr.addView(limits[i] = button(t + " °C"), weight());
            limits[i].setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (!locked()) ctl.setThreshold(t); } });
        }
        thermalBox.addView(text(L.s("Ez az app saját küszöbe, nem a gyári határ. A telefon gyári hővédelme ettől függetlenül mindig működik, az app nem nyúl hozzá.", "This is the app's own limit, not the factory one. The phone's built-in heat protection always works, the app never touches it."), 13, GRAY, false));
        if (level >= Pass.BETA) {
            thermalBox.addView(label(L.s("Az utolsó percek (béta)", "Last few minutes (beta)")));
            LinearLayout hk = card(thermalBox);
            heat = new Chart(this);
            heat.stats = new Stress.Stats();
            hk.addView(heat, wide());
            hk.addView(heatText = text("", 13, GRAY, false));
            Button bug = button(L.s("Hiba jelentése", "Report a bug"));
            thermalBox.addView(bug, wide());
            bug.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
                openFeedback();
            } });
        }
        buildSettingsHeader(page3);
        buildSettings(page3);
        foldSettings(page3);
        buildTools(toolsPage);
        buildHome(homePage);
        tab(openTab);
        pendingUpdate = getIntent().getBooleanExtra("update", false); // értesítésre a frissítési ablak nyílik
        if (!ctl.hasLang()) { ctl.hold = !ctl.engine.ready; chooseLang(); }
        else if (ctl.seenIntro() && ctl.hasAccess()) { ctl.hold = false; setContentView(shell); askNotifications(); }
        else { ctl.hold = !ctl.engine.ready; openWizard(); }
    }

    SharedPreferences prefs() { return getSharedPreferences("cc", 0); }
    String version() {
        return UpdateJob.version(this);
    }

    /**
     * Frissítés után, egyszer verziónként: a PRE-BETA (fejlesztői) tesztelőktől az alfa-kulcsot kéri.
     * A kulcsot a készítő privátban küldi. Ugyanaz a kulcs, mint a belépőkód (ALFA-XXXX-XXXX-XXXX).
     */
    private void maybeAskAlfa() {
        if (ctl.level() < Pass.DEV || ctl.alpha()) return;
        if (version().equals(prefs().getString("alfaAsked", ""))) return;
        prefs().edit().putString("alfaAsked", version()).apply();
        final EditText e = new EditText(this);
        e.setSingleLine(true);
        e.setHint("ALFA-XXXX-XXXX-XXXX");
        e.setFilters(new android.text.InputFilter[] { new android.text.InputFilter.LengthFilter(24) });
        new AlertDialog.Builder(this)
            .setTitle(L.s("Alfa kulcs", "Alpha key"))
            .setMessage(L.s("Frissítés után az alfát csak a kapott kulccsal próbálhatod ki. A kulcsot a készítő küldi privátban.",
                    "After an update you can try the alpha only with the key you received. The creator sends it to you privately."))
            .setView(e)
            .setPositiveButton(L.s("Mentés", "Save"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
                final String key = e.getText().toString();
                new Thread(new Runnable() { @Override public void run() {
                    String msg;
                    try {
                        ctl.enter(key);
                        msg = ctl.alpha() ? L.s("Alfa feloldva", "Alpha unlocked") : L.s("Nem jó kulcs", "Wrong key");
                    } catch (Exception ex) {
                        msg = L.s("Nem sikerült ellenőrizni, van internet?", "Could not check it, are you online?");
                    }
                    final String out = msg;
                    runOnUiThread(new Runnable() { @Override public void run() { if (!isDestroyed()) Toast.makeText(MainActivity.this, out, Toast.LENGTH_LONG).show(); } });
                } }).start();
            } })
            .setNegativeButton(L.s("Mégse", "Cancel"), null)
            .show();
    }

    /** Az ág neve a fejlécben: ALFA, PRE-BETA, BETA vagy STABLE. */
    String channelName() {
        if (ctl.alpha()) return "ALFA";
        int c = channel();
        return c >= Pass.DEV ? "PRE-BETA" : c >= Pass.BETA ? "BETA" : "STABLE";
    }

    void checkUpdate(final boolean manual) {
        long last = prefs().getLong("updLast", 0), now = System.currentTimeMillis();
        boolean resuming = !prefs().getString("updResume", "").isEmpty(); // fagyás után: a félbemaradt letöltést mindenképp folytatni kell
        if (checking || (!manual && !resuming && (!ctl.hasLang() || !prefs().getBoolean("updAuto", true) || (now >= last && now - last < 3600000L)))) return;
        checking = true;
        new Thread("update") { @Override public void run() {
            Updater.Release r = null;
            boolean ok = false;
            Exception err = null;
            final boolean out = ctl.revoked();
            try { r = Updater.check(version(), channel()); ok = true; } catch (Exception ex) { err = ex; /* nincs net vagy a GitHub nem válaszolt */ }
            final Updater.Release found = r;
            final boolean done = ok;
            final Exception why = err;
            runOnUiThread(new Runnable() { @Override public void run() {
                checking = false;
                if (out) ctl.leave();
                if (isFinishing()) return;
                if (out) { Toast.makeText(MainActivity.this, L.s("A tesztelői kódod már nem érvényes, visszaálltál a stabil szintre", "Your tester code is no longer valid, you are back on the stable level"), Toast.LENGTH_LONG).show(); recreate(); return; }
                if (done) prefs().edit().putLong("updLast", found == null ? System.currentTimeMillis() : 0).apply(); // amíg van új verzió, minden nyitáskor szól
                if (done) upd.onChecked(found, manual);
                if (found != null && !found.version.equals(prefs().getString("updSkip", ""))) updateBadge(true); // nincs felugró ablak: csak a csengő jelzi, az Update Center-ben lehet frissíteni
                else if (manual) Toast.makeText(MainActivity.this, done ? L.s("Ez a legújabb verzió: ", "You have the latest version: ") + version()
                    : Updater.failText(why), Toast.LENGTH_LONG).show();
            } });
        } }.start();
    }

    @Override protected void onNewIntent(Intent i) {
        super.onNewIntent(i);
        setIntent(i);
        if (i.getBooleanExtra("update", false)) { prefs().edit().putLong("updLast", 0).apply(); tab(SETTINGS); }
    }

    /** Legelső képernyő: nyelv. Szándékosan mindkét nyelven szól. */
    private void chooseLang() {
        LinearLayout k = col();
        k.setFitsSystemWindows(true);
        k.setBackground(Theme.background(this));
        k.setGravity(Gravity.CENTER);
        k.setPadding(px(28), px(28), px(28), px(28));
        ImageView i = new ImageView(this);
        i.setImageResource(R.mipmap.ic_launcher);
        k.addView(i, new LinearLayout.LayoutParams(px(112), px(112)));
        TextView t = text("SiliCool", 32, WHITE, true);
        t.setGravity(Gravity.CENTER);
        k.addView(t, wide());
        TextView q = text("Válassz nyelvet\nChoose your language\nElige tu idioma", 17, GRAY, false); //L
        q.setGravity(Gravity.CENTER);
        k.addView(q, wide());
        String[] n = {"Magyar", "English", "Español"}, codes = {"hu", "en", "es"};
        for (int j = 0; j < 3; j++) {
            final String code = codes[j];
            Button b = button(n[j]);
            b.setTextSize(18);
            paint(b, L.code().equals(code));
            LinearLayout.LayoutParams p = wide();
            p.topMargin = px(14);
            p.height = px(58);
            k.addView(b, p);
            b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { ctl.setLang(code); recreate(); } });
        }
        if (!ctl.hasLang()) {
            TextView c = text("Szín  •  Color", 14, GRAY, false); //L
            c.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams cp = wide();
            cp.topMargin = px(28);
            k.addView(c, cp);
            swatches(k);
        }
        setContentView(k);
    }

    private void openWizard() { wizard = new Wizard(this, ctl); wizard.view.setBackground(Theme.background(this)); setContentView(wizard.view); }

    void closeWizard() {
        wizard = null;
        ctl.setSeenIntro();
        setContentView(shell);
        if (ctl.hold) { ctl.hold = false; ctl.start(); }
        askNotifications();
        refresh();
    }

    @Override public void onBackPressed() {
        if (updWin != null) closeUpdateWindow();
        else if (wizard == null && settingsCur != null) closeSettingsSub();
        else if (wizard == null && !tabHistory.isEmpty()) { int prev = tabHistory.remove(tabHistory.size() - 1); tabBack = true; tab(prev); tabBack = false; }
        else if (wizard == null) super.onBackPressed();
        else if (!wizard.back()) { if (ctl.seenIntro() && ctl.hasAccess()) closeWizard(); else super.onBackPressed(); }
    }

    void askNotifications() {
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0)
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 1);
    }


    /** Üvegsáv egymás melletti választókkal, a kiválasztott színes kapszulát kap. */
    void link(String url) {
        try { startActivity(new Intent(Intent.ACTION_VIEW, android.net.Uri.parse(url))); }
        catch (ActivityNotFoundException e) { Toast.makeText(this, L.s("Nem tudtam megnyitni", "Could not open it"), Toast.LENGTH_LONG).show(); }
    }

    private void buildSettings(LinearLayout root) {
        root.addView(text(L.s("Hűvösen tartja a telefonod chipjét. A chip gyári hővédelme közben érintetlen marad.", "Keeps your phone's chip cool. The chip's built-in heat protection stays untouched."), 15, 0xFFD5D8DF, false));

        root.addView(label(L.s("Nyelv", "Language")));
        final String[] langCodes = {"hu", "en", "es"};
        segmented(root, new String[]{"Magyar", "English", "Español"}, java.util.Arrays.asList(langCodes).indexOf(L.code()), new Pick() { @Override public void pick(int i) {
            if (L.code().equals(langCodes[i])) return;
            ctl.setLang(langCodes[i]);
            recreate();
        } });

        final Ui4.Row[] nl = new Ui4.Row[1];
        nl[0] = Ui4.row(this, root, R.drawable.i4_gear, L.s("Új kinézet", "New look"), L.s("Főoldal új elrendezéssel (azonnal alkalmazza)", "Home screen with the new layout (applied at once)"), new Runnable() { @Override public void run() {
            boolean on = !prefs().getBoolean("newLook", false);
            prefs().edit().putBoolean("newLook", on).apply();
            recreate();
        } });
        Ui4.toggle(this, nl[0], prefs().getBoolean("newLook", false));
        root.addView(label(L.s("Megjelenés", "Appearance")));
        root.addView(text(L.s("Válassz kiemelőszínt az appnak.", "Pick an accent color for the app."), 14, 0xFFD5D8DF, false));
        swatches(card(root));
        root.addView(text(L.s("Válassz témát az appnak.", "Pick a theme for the app."), 14, 0xFFD5D8DF, false), wide());
        segmented(root, new String[]{"2.x Classic", "4.0 Classic", "4.1 Neon"}, Theme.skin, new Pick() { @Override public void pick(int i) {
            prefs().edit().putInt("skin", i).apply();
            Theme.load(prefs());
            recreate();
        } });
        LinearLayout r = row(card(root));
        final Coins coins = CoinStore.of(prefs());
        for (int i = 0; i < 2; i++) {
            final boolean g = i == 0;
            final boolean lock = !Coins.ALL_FREE && g && !coins.grayOwned();
            LinearLayout cell = col();
            cell.setGravity(Gravity.CENTER);
            Button b = button(lock ? "🔒" : Theme.gray == g ? "✓" : "");
            final String name = g ? L.s("Szürke", "Gray") : L.s("Fekete", "Black");
            b.setContentDescription(name);
            b.setTextSize(18);
            b.setTextColor(Theme.accent());
            circle(b, Theme.bg(g), Theme.gray == g ? Theme.accent() : 0x66FFFFFF);
            cell.addView(b, new LinearLayout.LayoutParams(px(42), px(42)));
            TextView t = text(name, 13, WHITE, false);
            t.setGravity(Gravity.CENTER);
            cell.addView(t);
            if (lock) { TextView pr = text(Coins.PRICE + " coin", 12, GRAY, false); pr.setGravity(Gravity.CENTER); cell.addView(pr); }
            View.OnClickListener c = new View.OnClickListener() { @Override public void onClick(View v) { if (lock) buyLook(Coins.GRAY_BIT, name); else setLook(Theme.color, g); } };
            cell.setOnClickListener(c);
            b.setOnClickListener(c);
            r.addView(cell, weight());
        }

        root.addView(label(L.s("Hozzáférés", "Access")));
        accessBtns = segmented(root, new String[]{"Root", "Shizuku"}, ctl.shizuku ? 1 : 0, new Pick() { @Override public void pick(int i) {
            if (ctl.shizuku == (i == 1)) return;
            stress.stop("");
            ctl.setAccess(i == 1);
            openWizard();
            wizard.startCheck();
        } });
        root.addView(text(L.s("Root: minden funkció. Shizuku: root nélkül, de órajelet nem tud állítani.", "Root: every feature. Shizuku: no root needed, but it cannot change clocks."), 13, GRAY, false), wide());

        root.addView(label(L.s("Bevezető", "Introduction")));
        Button intro = button(L.s("Bemutató és ellenőrzés", "Tutorial and check"));
        root.addView(intro, wide());
        intro.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { openWizard(); } });


        root.addView(label(L.s("Pro", "Pro")));
        ProCard.build(this, ctl, card(root));
        root.addView(label(L.s("Tesztelői program", "Tester program")));
        Tester.build(this, ctl, card(root), level);
        if (level > Pass.STABLE) {
            root.addView(label(L.s("Tesztelői fiók", "Tester account")));
            Account.card(this, ctl, card(root));
        }
        if (level >= Pass.DEV) {
            root.addView(label(L.s("Profilszerkesztő", "Profile editor")));
            new ProfileEditor(this, ctl, card(root));
            root.addView(label(L.s("Fejlesztői eszközök", "Developer tools")));
            rawText = Tester.tools(this, ctl, card(root));
        }

        buildCoins(root);
        root.addView(label(L.s("Visszajelzés", "Feedback")));
        Button fbOpen = button(L.s("Visszajelzés küldése", "Send feedback"));
        root.addView(fbOpen, wide());
        fbOpen.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { openFeedback(); } });

        root.addView(label(L.s("Névjegy", "About")));
        LinearLayout about = card(root), line = row(about), names = col();
        line.setGravity(Gravity.CENTER_VERTICAL);
        ImageView ic = new ImageView(this);
        ic.setImageResource(R.mipmap.ic_launcher);
        line.addView(ic, new LinearLayout.LayoutParams(px(48), px(48)));
        names.setPadding(px(14), 0, 0, 0);
        names.addView(text("SiliCool", 17, WHITE, true));
        names.addView(text(L.s("Verzió: ", "Version: ") + version(), 13, GRAY, false));
        names.addView(text(L.s("Készítette: Andris", "Made by Andris"), 13, GRAY, false));
        line.addView(names);
        Button grp = button(L.s("Csatlakozz a Telegram-csoporthoz", "Join the Telegram group"));
        paint(grp, true);
        about.addView(grp, wide());
        grp.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { link(Feedback.GROUP); } });
        LinearLayout links = row(about);
        Button tgl = button(L.s("Írj a készítőnek", "Message me")), gh = button("GitHub");
        links.addView(tgl, weight());
        links.addView(gh, weight());
        tgl.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { link(Feedback.TELEGRAM); } });
        gh.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { link("https://github.com/andriszsigri5187/SiliCool-releases"); } });
        Button diag = button(L.s("Diagnosztika", "Diagnostics"));
        about.addView(diag, wide());
        diag.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { ctl.diagnostics(); } });
    }

    /** A visszajelzés oldala; a telefon adatait itt adjuk át. */
    void openFeedback() { startActivity(new Intent(this, FeedbackPage.class).putExtra("device", deviceInfo())); }

    String deviceInfo() {
        return "SiliCool " + version() + "\n" + Build.MANUFACTURER + " " + Build.MODEL + "\nAndroid " + Build.VERSION.RELEASE + ", " + Build.VERSION.INCREMENTAL
            + "\n" + L.s("Chip: ", "Chip: ") + Build.HARDWARE + "\n" + L.s("Mód: ", "Mode: ") + (ctl.shizuku ? "Shizuku" : "Root") + ", " + name(ctl.profile) + (level > 0 ? ", " + Tester.name(level) : "");
    }

    private void circle(Button b, int fill, int stroke) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(fill);
        g.setStroke(px(2), stroke);
        b.setBackground(g);
        b.setMinHeight(0);
        b.setMinimumHeight(0);
        b.setPadding(0, 0, 0, 0);
    }

    private void swatches(LinearLayout parent) {
        LinearLayout r = row(parent);
        final Coins coins = CoinStore.of(prefs());
        for (int i = 0; i < Theme.BRIGHT.length; i++) {
            final int c = i;
            final boolean lock = !Coins.ALL_FREE && !coins.colorOwned(i);
            LinearLayout cell = col();
            cell.setGravity(Gravity.CENTER);
            Button b = button(lock ? "🔒" : Theme.color == i ? "✓" : "");
            b.setTextColor(0x0A0A24);
            b.setTextSize(18);
            b.setContentDescription(Theme.name(i));
            GradientDrawable g = new GradientDrawable();
            g.setShape(GradientDrawable.OVAL);
            g.setColor(Theme.BRIGHT[i]);
            if (Theme.color == i) g.setStroke(px(3), WHITE);
            b.setBackground(g);
            b.setMinHeight(0);
            b.setMinimumHeight(0);
            b.setPadding(0, 0, 0, 0);
            cell.addView(b, new LinearLayout.LayoutParams(px(42), px(42)));
            if (lock) { TextView pr = text(Coins.PRICE + " coin", 12, GRAY, false); pr.setGravity(Gravity.CENTER); cell.addView(pr); }
            r.addView(cell, weight());
            b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (lock) buyLook(c, Theme.name(c)); else setLook(c, Theme.gray); } });
        }
        TextView proLbl = text(L.s("Pro-témák", "Pro themes") + (Theme.proUnlocked() ? "" : "  🔒"), 12, GRAY, false);
        parent.addView(proLbl, wide());
        LinearLayout proRow = row(parent);
        for (int i = 0; i < Theme.PRO_BRIGHT.length; i++) {
            final int c = i;
            final boolean locked = !Theme.proUnlocked();
            LinearLayout cell = col();
            cell.setGravity(Gravity.CENTER);
            Button b = button(locked ? "🔒" : Theme.proColor == i ? "✓" : "");
            b.setTextColor(0x0A0A24);
            b.setTextSize(18);
            b.setContentDescription(Theme.proName(i));
            GradientDrawable g = new GradientDrawable();
            g.setShape(GradientDrawable.OVAL);
            g.setColor(Theme.PRO_BRIGHT[i]);
            if (Theme.proColor == i) g.setStroke(px(3), WHITE);
            b.setBackground(g);
            b.setMinHeight(0);
            b.setMinimumHeight(0);
            b.setPadding(0, 0, 0, 0);
            cell.addView(b, new LinearLayout.LayoutParams(px(42), px(42)));
            if (locked) { TextView pro = text("Pro", 12, GRAY, false); pro.setGravity(Gravity.CENTER); cell.addView(pro); }
            proRow.addView(cell, weight());
            b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (locked) proLocked(); else setProLook(c); } });
        }
    }

    private void setProLook(int i) {
        if (!Theme.proUnlocked() || i == Theme.proColor) return;
        prefs().edit().putInt("themePro", i).apply();
        recreate();
    }

    private void proLocked() {
        new AlertDialog.Builder(this).setTitle(L.s("Pro-téma", "Pro theme"))
            .setMessage(L.s("Ez a téma Pro-licenccel érhető el. A Pro-kártyán látod, hogyan szerezhetsz licencet.", "This theme needs a Pro licence. The Pro card shows how to get one."))
            .setPositiveButton(L.s("Rendben", "OK"), null).show();
    }

    private void setLook(int color, boolean gray) {
        if (color == Theme.color && gray == Theme.gray) return;
        if (!Coins.ALL_FREE && !CoinStore.of(prefs()).lookOwned(color, gray)) return;
        prefs().edit().putInt("themeColor", color).putBoolean("themeGray", gray).remove("themePro").apply();
        recreate();
    }

    /** Zárt téma vásárlása. Ha van rá elég coin, megveszi és azonnal kiválasztja. */
    private void buyLook(final int bit, final String what) {
        final Coins coins = CoinStore.of(prefs());
        final int have = coins.balance();
        AlertDialog.Builder d = new AlertDialog.Builder(this).setTitle(L.s("Zárolt téma", "Locked theme"));
        if (have < Coins.PRICE) {
            d.setMessage(L.s3(what + ": " + Coins.PRICE + " coin kell, neked " + have + " van. Gyűjts még!", what + ": " + Coins.PRICE + " coins needed, you have " + have + ". Keep collecting!", what + ": hacen falta " + Coins.PRICE + " monedas, tienes " + have + ". ¡Sigue reuniendo!"));
            d.setPositiveButton(L.s("Rendben", "OK"), null);
        } else {
            d.setMessage(L.s3(what + ": " + Coins.PRICE + " coin. Neked " + have + " van.", what + ": " + Coins.PRICE + " coins. You have " + have + ".", what + ": " + Coins.PRICE + " monedas. Tienes " + have + "."));
            d.setPositiveButton(L.s("Megveszem", "Buy"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface di, int w) {
                if (!coins.buy(bit)) return;
                if (bit == Coins.GRAY_BIT) setLook(Theme.color, true); else setLook(bit, Theme.gray);
            } });
            d.setNegativeButton(L.s("Mégse", "Cancel"), null);
        }
        d.show();
    }

    /** Coin egyenleg és a két kézi jóváírás: visszajelzés elküldve, Telegram-csoport. */
    private void buildCoins(LinearLayout root) {
        root.addView(label(L.s("Coinok", "Coins")));
        final Coins coins = CoinStore.of(prefs());
        LinearLayout k = card(root);
        final TextView bal = text("", 17, WHITE, true);
        k.addView(bal);
        k.addView(text(L.s("Napi bejelentkezéssel, használattal, visszajelzéssel és a Telegram-csoporttal szerezhetsz coint. Témákra költheted, pénzes rész nincs.", "You earn coins by signing in daily, using the app, sending feedback and joining the Telegram group. Spend them on themes. There is no paid part."), 13, GRAY, false), wide());
        final Button fb = button(""), join = button("");
        final Runnable upd = new Runnable() { @Override public void run() {
            bal.setText(L.s3("Egyenleg: " + coins.balance() + " coin", "Balance: " + coins.balance() + " coins", "Saldo: " + coins.balance() + " monedas"));
            fb.setText(L.s3("Elküldtem a visszajelzést (+" + Coins.FEEDBACK + ")", "I sent the feedback (+" + Coins.FEEDBACK + ")", "He enviado los comentarios (+" + Coins.FEEDBACK + ")"));
            join.setText(L.s3("Csatlakoztam a csoporthoz (+" + Coins.JOIN + ")", "I joined the group (+" + Coins.JOIN + ")", "Me he unido al grupo (+" + Coins.JOIN + ")"));
        } };
        fb.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            if (coins.feedback(Coins.today())) Toast.makeText(MainActivity.this, L.s3("+" + Coins.FEEDBACK + " coin a visszajelzésért", "+" + Coins.FEEDBACK + " coins for the feedback", "+" + Coins.FEEDBACK + " monedas por los comentarios"), Toast.LENGTH_SHORT).show();
            else Toast.makeText(MainActivity.this, L.s("Ma már kaptál érte coint", "You already got coins for this today"), Toast.LENGTH_SHORT).show();
            upd.run();
        } });
        join.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            if (coins.join()) Toast.makeText(MainActivity.this, L.s3("+" + Coins.JOIN + " coin a csatlakozásért", "+" + Coins.JOIN + " coins for joining", "+" + Coins.JOIN + " monedas por unirte"), Toast.LENGTH_SHORT).show();
            else Toast.makeText(MainActivity.this, L.s("Ezt már jóváírtuk", "This was already credited"), Toast.LENGTH_SHORT).show();
            upd.run();
        } });
        k.addView(fb, wide());
        k.addView(join, wide());
        upd.run();
    }

    /** A Frissítés teljes képernyős ablaka: fent a visszalépés és a cím, alatta a frissítés nézete. */
    /** 5.0: a Frissítés nem külön ablak, hanem a Frissítés fül: az Update Center nézete ide kerül. */
    private void openUpdateWindow() { tab(UPDATE); }

    private void attachUpdate() {
        ViewGroup old = (ViewGroup) upd.view.getParent();
        if (old != updateTab) {
            if (old != null) old.removeView(upd.view);
            updateTab.removeAllViews();
            updateTab.addView(upd.view, new LinearLayout.LayoutParams(-1, -2));
        }
        upd.refresh();
    }

    /** Fejléc ikon: kör alakú üvegfelület, koppintásra a megadott oldalra visz. */
    private View headerIcon(int res, String desc, final int t) {
        FrameLayout f = new FrameLayout(this);
        f.setContentDescription(desc);
        glass(f, 20);
        f.addView(Ui4.icon(this, res, WHITE), new FrameLayout.LayoutParams(px(22), px(22), Gravity.CENTER));
        f.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tab(t); } });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(px(40), px(40));
        lp.setMargins(px(6), 0, 0, 0);
        f.setLayoutParams(lp);
        return f;
    }

    private FrameLayout updDetailWin;

    /** 5.0: az információs kártyára koppintva külön ablak nyílik: újdonságok és a frissítés gomb. */
    void openUpdateDetail() {
        if (updDetailWin != null) return;
        FrameLayout win = new FrameLayout(this);
        win.setBackground(Theme.background(this));
        LinearLayout wrap = col();
        LinearLayout top = new LinearLayout(this);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        top.setPadding(px(10), px(12), px(14), px(6));
        Button back = button(L.s("‹ Vissza", "‹ Back"));
        back.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { closeUpdateDetail(); } });
        back.setPadding(px(14), 0, px(14), 0);
        LinearLayout.LayoutParams bp = new LinearLayout.LayoutParams(-2, px(44));
        bp.rightMargin = px(14);
        top.addView(back, bp);
        top.addView(text(L.s("Elérhető frissítés", "Available update"), 20, WHITE, true), new LinearLayout.LayoutParams(0, -2, 1));
        wrap.addView(top, new LinearLayout.LayoutParams(-1, -2));
        wrap.addView(upd.detailView(), new LinearLayout.LayoutParams(-1, 0, 1));
        win.addView(wrap, new FrameLayout.LayoutParams(-1, -1));
        addContentView(win, new FrameLayout.LayoutParams(-1, -1));
        updDetailWin = win;
        upd.refresh();
    }

    void closeUpdateDetail() {
        if (updDetailWin == null) return;
        ViewGroup p = (ViewGroup) updDetailWin.getParent();
        if (p != null) p.removeView(updDetailWin);
        updDetailWin = null;
        upd.refresh();
    }

    private void closeUpdateWindow() {
        if (updWin == null) return;
        if (updDetailWin != null) closeUpdateDetail();
        ViewGroup p = (ViewGroup) updWin.getParent();
        if (p != null) p.removeView(updWin);
        updWin = null;
    }

    /** Új főoldal (Beállítások → Új kinézet). Ugyanazokat a mezőket tölti, mint a régi, mert a refreshHome ezekre hivatkozik. */
    private void buildHomeNew(LinearLayout root) {
        LinearLayout top = row(root);
        top.setGravity(Gravity.CENTER_VERTICAL);
        ImageView logo = new ImageView(this);
        logo.setImageResource(R.mipmap.ic_launcher);
        top.addView(logo, new LinearLayout.LayoutParams(px(44), px(44)));
        LinearLayout n = col();
        n.setPadding(px(10), 0, 0, 0);
        android.text.SpannableString title = new android.text.SpannableString("SiliCool 4.2");
        title.setSpan(new android.text.style.ForegroundColorSpan(Theme.accent()), 9, 12, 0);
        TextView tt = text("", 22, WHITE, true);
        tt.setText(title);
        n.addView(tt);
        TextView pill = text(channelName(), 11, WHITE, true);
        pill.setPadding(px(8), px(3), px(8), px(3));
        GradientDrawable pb = new GradientDrawable();
        pb.setCornerRadius(px(10));
        pb.setColor(0x33FFFFFF);
        pill.setBackground(pb);
        n.addView(pill);
        top.addView(n, new LinearLayout.LayoutParams(0, -2, 1));
        FrameLayout bell = new FrameLayout(this);
        ImageView bi = Ui4.icon(this, R.drawable.i4_bell, WHITE);
        bi.setPadding(px(8), px(8), px(8), px(8));
        bell.addView(bi, new FrameLayout.LayoutParams(px(40), px(40)));
        bell.addView(badge = text("●", 12, Theme.accent(), true), new FrameLayout.LayoutParams(-2, -2, Gravity.TOP | Gravity.RIGHT));
        badge.setVisibility(View.GONE);
        bell.setContentDescription(L.s("Frissítés", "Update"));
        bell.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tab(SETTINGS); } });
        top.addView(bell);
        ImageView gear = Ui4.icon(this, R.drawable.i4_gear, WHITE);
        gear.setPadding(px(8), px(8), px(8), px(8));
        gear.setContentDescription(L.s("Beállítások", "Settings"));
        gear.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tab(SETTINGS); } });
        top.addView(gear, new LinearLayout.LayoutParams(px(40), px(40)));

        // Eszközkártya: a telefon, a chip, és a CPU-terhelés gyűrűje
        final Device dv = Device.get();
        LinearLayout dev = new LinearLayout(this);
        dev.setGravity(Gravity.CENTER_VERTICAL);
        dev.setPadding(px(14), px(14), px(14), px(14));
        Ui4.frame(this, dev, true);
        LinearLayout dt = col();
        dt.addView(text(dv.phone, 18, WHITE, true));
        dt.addView(text("Android " + Build.VERSION.RELEASE, 12, GRAY, false));
        dt.addView(text(dv.chip, 13, WHITE, false));
        dev.addView(dt, new LinearLayout.LayoutParams(0, -2, 1));
        root.addView(dev, wide());
        ring = new Ui4.Ring(this, "CPU"); // a refreshHome ezt is kezeli; a képernyőn nincs, csak nem marad null
        cpuRing = new MiniRing(this, Theme.accent());
        gpuRing = new MiniRing(this, Theme.accent());
        ramRing = new MiniRing(this, Theme.accent());
        LinearLayout rings = row(root);
        rings.setGravity(Gravity.CENTER);
        rings.addView(ringCol("CPU", cpuRing), weight());
        rings.addView(ringCol("GPU", gpuRing), weight());
        rings.addView(ringCol("RAM", ramRing), weight());

        // Turbo-állapot pill (a refreshHome tölti)
        turboPill = text("", 14, WHITE, true);
        turboPill.setGravity(Gravity.CENTER);
        turboPill.setPadding(px(14), px(8), px(14), px(8));
        GradientDrawable tp = new GradientDrawable();
        tp.setCornerRadius(px(20));
        tp.setColor(0x33000000 | (Theme.accent() & 0x00FFFFFF));
        tp.setStroke(px(1), Theme.accent());
        turboPill.setBackground(tp);
        root.addView(turboPill, wide());

        // CPU / GPU / RAM / hőmérséklet / akkumulátor
        LinearLayout hidden = col(); // a refreshHome által írt értékek, a körök mutatják őket
        cpuStat = Ui4.stat(this, hidden, R.drawable.i4_cpu, "CPU");
        gpuStat = Ui4.stat(this, hidden, R.drawable.i4_gpu, "GPU");
        ramStat = Ui4.stat(this, hidden, R.drawable.i4_modules, "RAM (GB)");
        LinearLayout st1 = row(root);
        LinearLayout c4 = col(), bcol = col();
        tempStat = Ui4.stat(this, c4, R.drawable.i4_thermal, L.s("Hőmérséklet", "Temperature"));
        batStat = Ui4.stat(this, bcol, R.drawable.i4_plug, L.s("Akkumulátor", "Battery"));
        st1.addView(c4, weight());
        st1.addView(bcol, weight());
        loads = new Ui4.LoadChart(this);
        legend = text("", 12, GRAY, false);

        // Aktív profil sáv
        activeRow = Ui4.row(this, root, R.drawable.i4_game, L.s("Aktív profil", "Active profile"), "", new Runnable() { @Override public void run() { tab(PROFILES); } });
        Ui4.frame(this, activeRow.view, true);
        activeRow.sub.setTextColor(WHITE);

        // Üzemmódok: Turbo → Gaming Turbo, Eco → Eco profil, Kézi → Chip vezérlés, Játék → Játék profil
        LinearLayout modes = row(root);
        Ui4.tile(this, modes, R.drawable.i4_game, "Turbo", new Runnable() { @Override public void run() { tab(GAMING); } });
        Ui4.tile(this, modes, R.drawable.i4_balance, "Eco", new Runnable() { @Override public void run() { choose(Engine.ECO); } });
        Ui4.tile(this, modes, R.drawable.i4_tools, L.s("Kézi", "Manual"), new Runnable() { @Override public void run() { seg = 0; tab(CONTROL); } });
        Ui4.tile(this, modes, R.drawable.i4_rocket, L.s("Játék", "Game"), new Runnable() { @Override public void run() { choose(Engine.GAMING); } });

        // Gyors eszközök
        LinearLayout t1 = row(root), t2 = row(root);
        Ui4.tile(this, t1, R.drawable.i4_thermal, L.s("Hőmérséklet", "Temperature"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, TempPage.class)); } });
        Ui4.tile(this, t1, R.drawable.i4_pulse, "FPS Monitor", new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, FpsPage.class)); } });
        Ui4.tile(this, t1, R.drawable.i4_cpu, L.s("Stressz", "Stress"), new Runnable() { @Override public void run() { tab(TEST); } });
        Ui4.tile(this, t1, R.drawable.i4_modules, L.s("Modulok", "Modules"), new Runnable() { @Override public void run() { openModules(); } });
        Ui4.tile(this, t2, R.drawable.i4_tools, L.s("Összes eszköz", "All tools"), new Runnable() { @Override public void run() { tab(TOOLS); } });
        Ui4.tile(this, t2, R.drawable.i4_reset, L.s("Frissítés", "Update"), new Runnable() { @Override public void run() { tab(SETTINGS); } });

        // Frissítési sáv
        Ui4.Row up = Ui4.row(this, root, R.drawable.i4_reset, "SiliCool " + channelName(), L.s("Frissítések keresése és letöltése", "Check and download updates"), new Runnable() { @Override public void run() { tab(SETTINGS); } });
        Ui4.frame(this, up.view, true);

        // Frissítés-követő sor (mint a régi főoldalon)
        Ui4.Row tr = Ui4.row(this, root, R.drawable.i4_info, L.s3("Frissítés-követő", "Update tracker", "Seguimiento de actualizaciones"), L.s3("Kiadások dátuma és újdonságai", "Release dates and what's new", "Fechas de publicación y novedades"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, UpdateLogPage.class)); } });
        Ui4.frame(this, tr.view, true);

        // SelfCheck és Presetek kártyák
        LinearLayout cards = row(root);
        LinearLayout scBox = col(), prBox = col();
        Ui4.frame(this, scBox, true);
        Ui4.frame(this, prBox, true);
        scBox.setPadding(px(12), px(12), px(12), px(12));
        prBox.setPadding(px(12), px(12), px(12), px(12));
        scBox.addView(text(L.s("Rendszerellenőrzés", "System check"), 15, WHITE, true));
        scBox.addView(text("SelfCheck", 12, GRAY, false));
        scBox.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { startActivity(new Intent(MainActivity.this, InfoPage.class).putExtra(InfoPage.KIND, InfoPage.SECURITY)); } });
        prBox.addView(text("Presetek", 15, WHITE, true));
        prBox.addView(text(L.s("Gyors profilok", "Quick profiles"), 12, GRAY, false));
        prBox.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tab(PROFILES); } });
        cards.addView(scBox, weight());
        cards.addView(prBox, weight());
    }

    /** Körös mérő alatt a felirat, egy oszlopban. */
    private LinearLayout ringCol(String name, View v) {
        LinearLayout c = col();
        c.setGravity(Gravity.CENTER_HORIZONTAL);
        c.addView(v, new LinearLayout.LayoutParams(px(96), px(96)));
        c.addView(text(name, 12, GRAY, false));
        return c;
    }

    private void buildHome(LinearLayout root) {
        // 5.0: kezdőlap – Chip Tuner panel, készülékadatok, állapot, mérőkártyák, hőmérséklet és akku, gyorsgombok.
        final Device dv = Device.get();
        // Chip Tuner kiemelt panel: a Chip oldalra vezet
        Ui4.Row tuner = Ui4.row(this, root, R.drawable.i4_cpu, "Chip Tuner", dv.chip + "  ·  " + L.s("frekvencia, magok, profilok", "frequency, cores, profiles"), new Runnable() { @Override public void run() { seg = 0; tab(CONTROL); } });
        tuner.end.setText("›");
        tuner.end.setTextSize(22);
        tuner.title.setTextSize(19);
        tuner.end.setTextColor(Theme.accent());
        premium(tuner.view);

        // Készülékkártya: a telefon neve, az Android-verzió és a chip
        LinearLayout dev = new LinearLayout(this);
        dev.setGravity(Gravity.CENTER_VERTICAL);
        dev.setPadding(px(14), px(14), px(14), px(14));
        Ui4.frame(this, dev, false);
        dev.addView(phoneArt(), new LinearLayout.LayoutParams(px(40), px(70)));
        LinearLayout dt = col();
        dt.setPadding(px(14), 0, px(8), 0);
        dt.addView(text(dv.phone, 18, WHITE, true));
        dt.addView(text("Android " + Build.VERSION.RELEASE + "  ·  " + channelName(), 12, GRAY, false));
        LinearLayout cr = row(dt);
        cr.setGravity(Gravity.CENTER_VERTICAL);
        cr.addView(Ui4.icon(this, R.drawable.i4_cpu, Theme.accent()), new LinearLayout.LayoutParams(px(16), px(16)));
        TextView chipT = text(dv.chip, 13, WHITE, false);
        chipT.setPadding(px(6), 0, 0, 0);
        cr.addView(chipT);
        dev.addView(dt, new LinearLayout.LayoutParams(0, -2, 1));
        root.addView(dev, wide());

        // Mérőkártyák: CPU, GPU, RAM, tárhely (2x2)
        LinearLayout g1 = row(root), g2 = row(root);
        LinearLayout c1 = col(), c2 = col(), c3 = col(), c4 = col();
        cpuStat = Ui4.stat(this, c1, R.drawable.i4_cpu, "CPU");
        gpuStat = Ui4.stat(this, c2, R.drawable.i4_gpu, "GPU");
        ramStat = Ui4.stat(this, c3, R.drawable.i4_modules, "RAM (GB)");
        storStat = Ui4.stat(this, c4, R.drawable.i4_side, L.s("Tárhely", "Storage"));
        g1.addView(c1, weight());
        g1.addView(c2, weight());
        g2.addView(c3, weight());
        g2.addView(c4, weight());

        // Hőmérséklet és akkumulátor egy sorban
        LinearLayout g3 = row(root);
        LinearLayout c5 = col(), c6 = col();
        tempStat = Ui4.stat(this, c5, R.drawable.i4_thermal, L.s("Hőmérséklet", "Temperature"));
        batStat = Ui4.stat(this, c6, R.drawable.i4_plug, L.s("Akkumulátor", "Battery"));
        g3.addView(c5, weight());
        g3.addView(c6, weight());

        // Aktív profil és turbó állapot: a gyorsgombok váltanak
        turboHome = Ui4.row(this, root, R.drawable.i4_game, "Turbo Mode", L.s("Játékban a beállított erősségre vált", "Boosts to your set strength in games"), new Runnable() { @Override public void run() { toggleTurbo(); } });
        Ui4.toggle(this, turboHome, ctl.turbo.enabled);
        activeRow = Ui4.row(this, root, R.drawable.i4_game, L.s("Aktív profil", "Active profile"), "", new Runnable() { @Override public void run() { tab(PROFILES); } });
        Ui4.frame(this, activeRow.view, true);
        activeRow.sub.setTextColor(WHITE);

        // Gyors teljesítményprofil-váltás
        root.addView(label(L.s("Gyors műveletek", "Quick actions")));
        LinearLayout qa = row(root);
        quickRow = qa;
        Ui4.tile(this, qa, R.drawable.i4_game, "Turbo", new Runnable() { @Override public void run() { toggleTurbo(); } });
        Ui4.tile(this, qa, R.drawable.i4_eco, name(Engine.ECO), new Runnable() { @Override public void run() { choose(Engine.ECO); } });
        Ui4.tile(this, qa, R.drawable.i4_balance, name(Engine.BALANCED), new Runnable() { @Override public void run() { choose(Engine.BALANCED); } });
        Ui4.tile(this, qa, R.drawable.i4_thermal, name(Engine.MEDIUM), new Runnable() { @Override public void run() { choose(Engine.MEDIUM); } });

        // Fő funkciók gyorselérése: a nagy kategóriák a saját oldalukon nyílnak
        root.addView(label(L.s("Fő funkciók", "Main functions")));
        LinearLayout f1 = row(root), f2 = row(root);
        Ui4.tile(this, f1, R.drawable.i4_shield, "Security", new Runnable() { @Override public void run() { tab(SECURITY); } });
        Ui4.tile(this, f1, R.drawable.i4_info, "System", new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, InfoPage.class)); } });
        Ui4.tile(this, f1, R.drawable.i4_reset, "Backup", new Runnable() { @Override public void run() { tab(PROFILE); } });
        Ui4.tile(this, f2, R.drawable.i4_rocket, L.s("Automatizálás", "Automation"), new Runnable() { @Override public void run() { tab(PROFILES); } });
        Ui4.tile(this, f2, R.drawable.i4_pulse, L.s("Statisztika", "Statistics"), new Runnable() { @Override public void run() { tab(STATS); } });
        Ui4.tile(this, f2, R.drawable.i4_gauge, L.s3("Terhelésteszt", "Stress test", "Prueba de carga"), new Runnable() { @Override public void run() { tab(TEST); } });

        // Alul: a frissítés állapota, a Frissítés fülre visz
        Ui4.Row up = Ui4.row(this, root, R.drawable.i4_reset, "SiliCool 5.0.0.0 BETA", L.s("Frissítések és újdonságok", "Updates and what's new"), new Runnable() { @Override public void run() { tab(UPDATE); } });
        up.end.setText(L.s("Részletek ›", "Details ›"));
        up.end.setTextSize(13);
        Ui4.frame(this, up.view, true);

        // Nem látható gyűjtők: a refreshHome ezekbe ír (a régi sorokat már nem mutatjuk)
        loads = new Ui4.LoadChart(this);
        legend = text("", 12, GRAY, false);
        ring = new Ui4.Ring(this, L.s("terhelés", "load"));
    }

    private void buildProfiles(LinearLayout root) {
        final Ui4.Row[] lr = new Ui4.Row[1];
        lr[0] = Ui4.row(this, root, R.drawable.i4_balance, L.s("Automatikus terhelés-profil", "Automatic load profile"), L.s("Hűvös alapból, terhelésre Közepes", "Cool by default, Medium under load"), new Runnable() { @Override public void run() { boolean on = !prefs().getBoolean("autoLoad", false); ctl.setAutoLoad(on); Ui4.toggle(MainActivity.this, lr[0], on); } });
        Ui4.toggle(this, lr[0], prefs().getBoolean("autoLoad", false));
        root.addView(profileLabel = label(L.s("Profil kézzel", "Manual profile")));
        int[] order = {Engine.DAILY, Engine.GAMING, Engine.ECO, Engine.REST, Engine.BALANCED, Engine.CUSTOM};
        int[] icons = {R.drawable.i4_sun, R.drawable.i4_game, R.drawable.i4_eco, R.drawable.i4_plug, R.drawable.i4_balance, R.drawable.i4_profiles};
        for (int k = 0; k < order.length; k++) {
            final int p = order[k];
            Button b = profiles[p] = button(name(p));
            b.setSingleLine(false);
            b.setTextSize(16);
            b.setGravity(Gravity.CENTER_VERTICAL | Gravity.LEFT);
            b.setPadding(px(18), px(14), px(18), px(14));
            b.setCompoundDrawablePadding(px(16));
            b.setCompoundDrawablesWithIntrinsicBounds(icons[k], 0, 0, 0);
            b.setCompoundDrawableTintList(android.content.res.ColorStateList.valueOf(Theme.accent()));
            root.addView(b, wide());
            b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { choose(p); } });
        }
        root.addView(label(L.s("Automata mód", "Auto mode")));
        LinearLayout ac = card(root);
        buildAuto(ac);
    }

    private void buildAuto(LinearLayout ac) {
        ac.addView(autoText = text("", 14, WHITE, false));
        ac.addView(autoMode = button(""), wide());
        ac.addView(text(L.s("Napi: böngésző, TikTok, chat – hűvösen\nJáték: magától, játékonként állítható erősséggel\nTöltő: ha a kijelző ki van kapcsolva és töltőn van\nÚjraindítás után kb. fél perccel magától folytatja", "Daily: browsing, TikTok, chat, kept cool\nGame: automatic, strength set per game\nCharging: when the screen is off and it is plugged in\nResumes by itself about 30 seconds after a reboot"), 13, GRAY, false));
        Button autoStart = button(L.s("Automatikus indítás engedélye (Xiaomi)", "Autostart permission (Xiaomi)"));
        ac.addView(autoStart, wide());
        Button tile = button(L.s("Gyorsgomb a lehúzható sávba", "Add a Quick Settings tile"));
        ac.addView(tile, wide());
        tile.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { addTile(); } });
        final Button what = button("");
        ac.addView(what, wide());
        tileLabel(what);
        what.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            new AlertDialog.Builder(MainActivity.this).setTitle(L.s("Mit csináljon a gyorsgomb?", "What should the tile do?"))
                .setSingleChoiceItems(AutoTile.names(), prefs().getInt("tile", 0), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
                    prefs().edit().putInt("tile", w).apply();
                    tileLabel(what);
                    d.dismiss();
                    if (ctl.shizuku && w <= AutoTile.PROFILE) Toast.makeText(MainActivity.this, L.s("Ehhez root szükséges, Shizukuval csak megnyitja az appot", "This requires root. With Shizuku it only opens the app"), Toast.LENGTH_LONG).show();
                    else if (w == AutoTile.CLEAN && ctl.turbo.kill.isEmpty()) pick(false);
                } }).setNegativeButton(L.s("Mégse", "Cancel"), null).show();
        } });
        autoStart.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { openAutoStart(); } });
        autoMode.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (locked()) return; clean(); ctl.setAuto(!ctl.turbo.autoRest); } });
    }

    private void buildGaming(LinearLayout root) {
        // Hős kártya: a Gaming Turbo állapota és gyors kapcsoló
        LinearLayout hero = new LinearLayout(this);
        hero.setGravity(Gravity.CENTER_VERTICAL);
        hero.setPadding(px(16), px(16), px(16), px(16));
        Ui4.frame(this, hero, true);
        hero.addView(Ui4.icon(this, R.drawable.i4_game, Theme.accent()), new LinearLayout.LayoutParams(px(60), px(60)));
        LinearLayout ht = col();
        ht.setPadding(px(14), 0, 0, 0);
        ht.addView(text("Gaming Center", 22, WHITE, true));
        ht.addView(text(L.s("Maximális teljesítmény a játékokhoz", "Maximum performance for games"), 13, GRAY, false));
        gPill = text("", 13, WHITE, true);
        gPill.setPadding(px(12), px(6), px(12), px(6));
        GradientDrawable gp = new GradientDrawable();
        gp.setCornerRadius(px(18));
        gp.setColor(0x33000000 | (Theme.accent() & 0x00FFFFFF));
        gp.setStroke(px(1), Theme.accent());
        gPill.setBackground(gp);
        LinearLayout.LayoutParams gpp = new LinearLayout.LayoutParams(-2, -2);
        gpp.topMargin = px(8);
        ht.addView(gPill, gpp);
        hero.addView(ht, new LinearLayout.LayoutParams(0, -2, 1));
        hero.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (turboBtn != null && turboBtn.isEnabled()) turboBtn.performClick(); } });
        root.addView(hero, wide());

        // Négy mérőkártya: FPS, CPU, GPU, hőmérséklet
        LinearLayout g1 = row(root), g2 = row(root);
        gFps = statCell(g1, R.drawable.i4_gauge, "FPS");
        gCpu = statCell(g1, R.drawable.i4_cpu, "CPU");
        gGpu = statCell(g2, R.drawable.i4_gpu, "GPU");
        gTemp = statCell(g2, R.drawable.i4_thermal, L.s("Hőmérséklet", "Temperature"));

        // Játék mód kapcsoló és a teljesítmény-szintek
        root.addView(label(L.s("Játék mód", "Gaming mode")));
        LinearLayout gm = card(root);
        turboRow = Ui4.row(this, gm, R.drawable.i4_game, L.s("Játék mód", "Gaming mode"), L.s("Automatikus optimalizálás játék közben", "Automatic optimisation while gaming"), new Runnable() { @Override public void run() { if (turboBtn.isEnabled()) turboBtn.performClick(); } });
        final int[] gp2 = {Engine.GAMING, Engine.MEDIUM, Engine.BALANCED, Engine.ECO};
        int sel = -1;
        for (int i = 0; i < gp2.length; i++) if (gp2[i] == ctl.profile) sel = i;
        segmented(gm, new String[]{"Ultra", L.s("Performance", "Performance"), "Balanced", "Eco"}, sel, new Pick() { @Override public void pick(int i) { choose(gp2[i]); } });

        // Játéklista és az automata profilváltás
        root.addView(label(L.s("Játékok", "Games")));
        LinearLayout gl = card(root);
        Ui4.row(this, gl, R.drawable.i4_modules, L.s("Játéklista", "Game list"), L.s("Melyik appok számítanak játéknak", "Which apps count as games"), new Runnable() { @Override public void run() { gamesBtn.performClick(); } });
        autoRow = Ui4.row(this, gl, R.drawable.i4_profiles, L.s("Automata profilváltás", "Auto profile switch"), L.s("Napi, Játék és Töltő között magától", "Switches between Daily, Game and Charging"), new Runnable() { @Override public void run() { if (autoMode.isEnabled()) autoMode.performClick(); } });

        // Gyorsgombok
        LinearLayout tiles = row(root);
        Ui4.tile(this, tiles, R.drawable.i4_profiles, L.s("Játékprofilok", "Game profiles"), new Runnable() { @Override public void run() { tab(PROFILES); } });
        Ui4.tile(this, tiles, R.drawable.i4_modules, L.s("Játéklista", "Game list"), new Runnable() { @Override public void run() { gamesBtn.performClick(); } });
        Ui4.tile(this, tiles, R.drawable.i4_gauge, "FPS-monitor", new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, FpsPage.class)); } });
        final LinearLayout more = col();
        Ui4.tile(this, tiles, R.drawable.i4_rocket, L.s("Játék eszközök", "Game tools"), new Runnable() { @Override public void run() { more.setVisibility(more.getVisibility() == View.VISIBLE ? View.GONE : View.VISIBLE); } });
        root.addView(more);
        more.setVisibility(View.GONE);
        buildTurbo(more);
    }

    /** Egy mérőkártya a Gaming Centerben: a képen a három kártya sorban áll. */
    private TextView statCell(LinearLayout row, int res, String name) {
        LinearLayout c = col();
        TextView v = Ui4.stat(this, c, res, name);
        row.addView(c, weight());
        return v;
    }

    private void buildTools(LinearLayout root) {
        Ui4.row(this, root, R.drawable.i4_modules, L.s("Modulkezelő", "Module manager"), level >= Pass.DEV ? "Magisk / KernelSU" : L.s("🔒 Fejlesztői szinttől", "🔒 Developer level only"), new Runnable() { @Override public void run() { openModules(); } });
        own(root, R.drawable.i4_plug, "DSU / GSI", L.s("DSU Váltó: rendszerek kipróbálása", "DSU switcher: try other systems"), "hu.sajat.osb.MainActivity");
        info(root, R.drawable.i4_info, L.s("Rendszerinformáció", "System information"), "SoC, kernel, RAM, Android", InfoPage.SYSTEM);
        Ui4.row(this, root, R.drawable.i4_gauge, "Monitor", L.s("Élő rendszerállapot", "Live system state"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, MonitorPage.class)); } });
        info(root, R.drawable.i4_shield, L.s("Biztonság", "Security"), L.s("Aláírás és jogosultság", "Signature and access"), InfoPage.SECURITY);
        info(root, R.drawable.i4_chat, L.s("Naplók", "Logs"), L.s("Műveletek és összeomlások", "Actions and crashes"), InfoPage.LOGS);
        Ui4.row(this, root, R.drawable.i4_gauge, L.s("Terhelésteszt", "Stress test"), L.s("Hogy bírja a chip", "How the chip holds up"), new Runnable() { @Override public void run() { tab(TEST); } });
        Ui4.row(this, root, R.drawable.i4_rocket, L.s("Optimalizálás", "Optimize"), L.s("Kijelző, energia, töltés", "Display, power, charging"), new Runnable() { @Override public void run() { tab(TUNE); } });
        own(root, R.drawable.i4_sun, "Torch Level", L.s("Zseblámpa fényereje", "Flashlight brightness"), "hu.sajat.torch.MainActivity");
        own(root, R.drawable.i4_thermal, "Töltés Hő", L.s("Töltési hőküszöbök", "Charging temperature limits"), "hu.sajat.hoto.MainActivity");
        if (level >= Pass.BETA) Ui4.row(this, root, R.drawable.i4_shield, L.s("Appkezelő", "App control"), L.s("Appok tiltása és korlátozása", "Disable and restrict apps"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, AppsPage.class)); } });
        own(root, R.drawable.i4_pulse, L.s("Játékstatisztika", "Game statistics"), "Pro", "hu.andris.silicool.pro.MainActivity");
        Ui4.row(this, root, R.drawable.i4_reset, L.s("Vészhelyzeti visszaállítás", "Emergency restore"), L.s("Gyári órajelek vissza", "Back to stock clocks"), new Runnable() { @Override public void run() { resetBtn.performClick(); } });
        Ui4.row(this, root, R.drawable.i4_chat, L.s("Visszajelzés küldése", "Send feedback"), L.s("Hiba vagy ötlet", "A bug or an idea"), new Runnable() { @Override public void run() { openFeedback(); } });
        info(root, R.drawable.i4_pulse, L.s3("Diagnosztikai központ", "Diagnostics center", "Centro de diagnóstico"), L.s3("Ellenőrzés és modulütközések", "Checks and module conflicts", "Comprobaciones y conflictos"), InfoPage.DIAG);
        Ui4.row(this, root, R.drawable.i4_gauge, L.s3("FPS-monitor", "FPS monitor", "Monitor de FPS"), L.s3("Kísérleti", "Experimental", "Experimental"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, FpsPage.class)); } });
        Ui4.row(this, root, R.drawable.i4_shield, L.s3("Beállítások mentése", "Back up settings", "Guardar ajustes"), "Download/SiliCool/", new Runnable() { @Override public void run() { backup(); } });
        Ui4.row(this, root, R.drawable.i4_reset, L.s3("Beállítások visszaállítása", "Restore settings", "Restaurar ajustes"), L.s3("Mentett fájlból", "From a saved file", "Desde un archivo"), new Runnable() { @Override public void run() { pickBackup(); } });
        new OtherApps(this, root);
    }

    private void info(LinearLayout root, int icon, String title, String sub, final int kind) {
        Ui4.row(this, root, icon, title, sub, new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, InfoPage.class).putExtra(InfoPage.KIND, kind)); } });
    }

    private static final int PICK_BACKUP = 41, PICK_AVATAR = 42;

    private void backup() {
        try { Toast.makeText(this, Downloads.save(this, "silicool-mentes", ".json", "application/json", LocalBackup.export(ctl.snapshot(), prefs().getAll())), Toast.LENGTH_LONG).show(); }
        catch (Exception e) { Toast.makeText(this, L.s("Nem sikerült menteni: ", "Could not save: ") + e.getMessage(), Toast.LENGTH_LONG).show(); }
    }

    private void pickBackup() {
        try { startActivityForResult(new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*"), PICK_BACKUP); }
        catch (ActivityNotFoundException e) { Toast.makeText(this, L.s("Nem tudtam megnyitni", "Could not open it"), Toast.LENGTH_LONG).show(); }
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request == PICK_AVATAR) {
            if (result == RESULT_OK && data != null && data.getData() != null) {
                try { saveAvatar(data.getData()); refreshProfile(); }
                catch (Exception e) { Toast.makeText(this, L.s("Ez nem kép", "This is not an image"), Toast.LENGTH_LONG).show(); }
            }
            return;
        }
        if (request != PICK_BACKUP || result != RESULT_OK || data == null || data.getData() == null) return;
        try (java.io.InputStream in = getContentResolver().openInputStream(data.getData())) {
            java.io.ByteArrayOutputStream b = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            for (int n; (n = in.read(buf)) > 0 && b.size() < 200000; ) b.write(buf, 0, n);
            final String merged = LocalBackup.merge(b.toString("UTF-8"), ctl.snapshot());
            final java.util.Map<String, Object> extra = LocalBackup.extras(b.toString("UTF-8"));
            dialog(L.s3("Visszaállítás", "Restore", "Restaurar"), L.s3("A mostani beállításaid felülíródnak a fájlban lévőkkel.", "Your current settings will be replaced with the ones in the file.", "Tus ajustes actuales se sustituirán por los del archivo."),
                    L.s3("Visszaállítom", "Restore", "Restaurar"), new Runnable() { @Override public void run() { ctl.restore(merged); applyExtras(extra); recreate(); } });
        } catch (Exception e) {
            Toast.makeText(this, L.s3("Ez nem SiliCool mentés", "This is not a SiliCool backup", "No es una copia de SiliCool"), Toast.LENGTH_LONG).show();
        }
    }

    private void applyExtras(java.util.Map<String, Object> x) {
        if (x == null) return;
        SharedPreferences.Editor e = prefs().edit();
        if (!x.containsKey("themePro")) e.remove("themePro");
        for (java.util.Map.Entry<String, Object> v : x.entrySet()) {
            Object o = v.getValue();
            if (o instanceof Boolean) e.putBoolean(v.getKey(), (Boolean) o);
            else if (o instanceof Integer) e.putInt(v.getKey(), (Integer) o);
            else { java.util.Set<String> s = new java.util.HashSet<String>(); for (Object i : (java.util.Set<?>) o) s.add((String) i); e.putStringSet(v.getKey(), s); }
        }
        e.putLong("updLast", 0).apply();
    }

    int channel() { return Math.max(Pass.STABLE, Math.min(level, prefs().getInt("channel", level))); }

    /** STABLE mindenkinek; BETA és PRE-BETA csak a hozzá tartozó tesztelői szinttel. */
    private View channelBar() {
        LinearLayout box = col();
        box.setPadding(px(16), 0, px(16), 0);
        final int[] levels = {Pass.STABLE, Pass.BETA, Pass.DEV};
        int now = channel() >= Pass.DEV ? 2 : channel() >= Pass.BETA ? 1 : 0;
        segmented(box, new String[]{"STABLE", "BETA", "PRE-BETA"}, now, new Pick() { @Override public void pick(int i) {
            if (levels[i] > level) { Toast.makeText(MainActivity.this, L.s3("🔒 Ehhez tesztelői jóváhagyás kell (Beállítások → Tesztelői program)", "🔒 This needs tester approval (Settings → Tester program)", "🔒 Requiere aprobación de probador"), Toast.LENGTH_LONG).show(); return; }
            prefs().edit().putInt("channel", levels[i]).putLong("updLast", 0).apply();
            closeUpdateWindow();
            upd.clearRelease();
            tab(SETTINGS);
            checkUpdate(true);
        } });
        return box;
    }

    private void own(LinearLayout root, int icon, String title, String sub, final String cls) {
        Ui4.row(this, root, icon, title, sub, new Runnable() { @Override public void run() {
            try { startActivity(new Intent().setClassName(MainActivity.this, cls).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)); }
            catch (ActivityNotFoundException e) { Toast.makeText(MainActivity.this, L.s("Nem tudtam megnyitni", "Could not open it"), Toast.LENGTH_LONG).show(); }
        } });
    }

    private void openModules() {
        if (level >= Pass.DEV) startActivity(new Intent(this, ModulesPage.class));
        else Toast.makeText(this, L.s("🔒 A modulkezelő fejlesztői szinttől érhető el", "🔒 The module manager needs the developer level"), Toast.LENGTH_LONG).show();
    }

    /** A Beállítások szakaszai menüsorokba csukva: koppintásra nyílnak. */
    /** 5.0: minden Beállítások-csoport külön oldalon nyílik meg (Xiaomi-szerű, a főlistán sorokként). */
    private final List<LinearLayout> settingsSubs = new ArrayList<LinearLayout>();
    /** A megnyitott Beállítások-oldal, és a visszalépési verem (kategória → csoport). */
    private LinearLayout settingsCur;
    private final List<LinearLayout> settingsStack = new ArrayList<LinearLayout>();

    /** Gyorsítótár és naplók törlése; a beállítások és a fiók érintetlen. */
    private void clearData() {
        boolean ok = true;
        // a memóriabeli mérések és a műveleti napló (oplog.txt) is törlődik, különben a következő mentéskor visszaíródnának
        if (ctl != null) ok &= ctl.trace.clear();
        java.io.File[] cache = getCacheDir().listFiles();
        if (cache != null) for (java.io.File k : cache) ok &= deleteTree(k);
        java.io.File temp = new java.io.File(getFilesDir(), "templog.csv");
        ok &= !temp.exists() || temp.delete();
        java.io.File crash = Crash.file(this);
        ok &= !crash.exists() || crash.delete();
        java.io.File oplog = new java.io.File(getFilesDir(), "oplog.txt");
        ok &= !oplog.exists() || oplog.delete();
        Toast.makeText(this, ok ? L.s("Törölve.", "Deleted.") : L.s("Nem minden fájl törölhető.", "Not every file could be deleted."), Toast.LENGTH_SHORT).show();
        recreate();
    }

    /** Rekurzív törlés; true, ha minden elem eltűnt. */
    private static boolean deleteTree(java.io.File f) {
        if (f == null || !f.exists()) return true;
        boolean ok = true;
        java.io.File[] kids = f.listFiles();
        if (kids != null) for (java.io.File k : kids) ok &= deleteTree(k);
        return f.delete() && ok;
    }

    /** A beállítások gyári értékre; a fiók, a licenc és a profilnév marad. */
    private void resetDefaults() {
        android.content.SharedPreferences p = prefs();
        String[] keep = {"proToken", "proCode", "idToken", "refreshToken", "localId", "profName"};
        java.util.HashMap<String, String> kept = new java.util.HashMap<String, String>();
        for (String k : keep) if (p.contains(k)) kept.put(k, p.getString(k, ""));
        p.edit().clear().commit();
        android.content.SharedPreferences.Editor e = p.edit();
        for (java.util.Map.Entry<String, String> en : kept.entrySet()) e.putString(en.getKey(), en.getValue());
        e.commit();
        Toast.makeText(this, L.s("Visszaállítva, az app újraindul.", "Reset, the app restarts."), Toast.LENGTH_SHORT).show();
        recreate();
    }

    /** A régi csoport-cím melyik kategóriába tartozik (0 Általános, 1 Rendszer, 2 Frissítés, 3 Biztonság, 4 Egyéb). */
    private int categoryOf(String t) {
        if (t.equals(L.s("Megjelenés", "Appearance")) || t.equals(L.s("Nyelv", "Language"))) return 0;
        if (t.equals(L.s("Hozzáférés", "Access")) || t.startsWith("Pro")) return 3;
        if (t.startsWith(L.s("Tesztelői", "Tester"))) return 2;
        return 4;
    }

    /** 5.0 Beállítások: a főlapon öt kategória; mindegyik külön oldal, a sorok valódi funkciók. */
    private void foldSettings(LinearLayout page) {
        List<View> all = new ArrayList<View>();
        for (int i = 0; i < page.getChildCount(); i++) all.add(page.getChildAt(i));
        page.removeAllViews();
        int k = 0;
        while (k < all.size() && !"label".equals(all.get(k).getTag())) page.addView(all.get(k++));
        List<String> titles = new ArrayList<String>();
        List<List<View>> groups = new ArrayList<List<View>>();
        List<View> lead = new ArrayList<View>();
        for (View v : all.subList(k, all.size())) {
            if ("label".equals(v.getTag())) { titles.add(((TextView) v).getText().toString()); groups.add(new ArrayList<View>()); }
            else if (groups.isEmpty()) lead.add(v);
            else groups.get(groups.size() - 1).add(v);
        }
        for (View v : lead) page.addView(v);

        String[] cats = {L.s("Általános beállítások", "General settings"), L.s("Rendszer és teljesítmény", "System and performance"), L.s("Frissítés és adatok", "Updates and data"), L.s("Biztonság és adatvédelem", "Security and privacy"), L.s("Egyéb", "Other")};
        String[] catSubs = {L.s("Megjelenés, kezdőképernyő, navigáció, nyelv", "Appearance, home screen, navigation, language"), L.s("Hangolás és hővédelem", "Tuning and heat protection"), L.s("Frissítés, csatorna, tesztelés", "Update, channel, testing"), L.s("Hozzáférés, zár, adatvédelem", "Access, lock, privacy"), L.s("Értesítések, visszajelzés, névjegy", "Notifications, feedback, about")};
        int[] catIcons = {R.drawable.i4_palette, R.drawable.i4_cpu, R.drawable.i4_reset, R.drawable.i4_shield, R.drawable.i4_gear};
        LinearLayout mainCard = card(page);
        final LinearLayout[] catPages = new LinearLayout[cats.length];
        final LinearLayout[] catCards = new LinearLayout[cats.length];
        for (int c = 0; c < cats.length; c++) {
            catPages[c] = subPage(page, cats[c]);
            catCards[c] = card(catPages[c]);
            final LinearLayout target = catPages[c];
            Ui4.row(this, mainCard, catIcons[c], cats[c], catSubs[c], new Runnable() { @Override public void run() { openSettingsSub(target); } });
        }
        // a régi csoportok: a saját oldaluk a kategóriájuk alá kerül
        for (int idx = 0; idx < titles.size(); idx++) {
            String t = titles.get(idx);
            int icon = t.equals(L.s("Nyelv", "Language")) ? R.drawable.i4_globe : t.equals(L.s("Megjelenés", "Appearance")) ? R.drawable.i4_palette
                    : t.equals(L.s("Hozzáférés", "Access")) ? R.drawable.i4_shield : t.equals(L.s("Névjegy", "About")) ? R.drawable.i4_info
                    : t.equals(L.s("Visszajelzés", "Feedback")) ? R.drawable.i4_chat : t.startsWith(L.s("Tesztelői", "Tester")) ? R.drawable.i4_user : R.drawable.i4_gear;
            final LinearLayout target = subPage(page, t);
            for (View v : groups.get(idx)) target.addView(v);
            Ui4.row(this, catCards[categoryOf(t)], icon, t, "", new Runnable() { @Override public void run() { openSettingsSub(target); } }).sub.setVisibility(View.GONE);
        }
        // Általános
        // Rendszer és teljesítmény
        Ui4.row(this, catCards[1], R.drawable.i4_cpu, "Tweaks", L.s("Kijelző, energia, rendszer-finomhangolás", "Display, power and system tuning"), new Runnable() { @Override public void run() { tab(TUNE); } });
        // Frissítés és adatok
        Ui4.row(this, catCards[2], R.drawable.i4_reset, L.s("Frissítés", "Update"), L.s("Keresés és letöltés", "Check and download"), new Runnable() { @Override public void run() { tab(UPDATE); } });
        Ui4.row(this, catCards[2], R.drawable.i4_reset, L.s("Frissítési csatorna", "Update channel"), "STABLE · BETA · PRE-BETA", new Runnable() { @Override public void run() { tab(UPDATE); } });
        // Biztonság és adatvédelem
        Ui4.row(this, catCards[3], R.drawable.i4_reset, L.s("Adatok törlése", "Delete data"), L.s("Gyorsítótár, hőmérséklet- és hibanapló törlése", "Clear cache, temperature log and crash log"), new Runnable() { @Override public void run() {
            dialog(L.s("Adatok törlése", "Delete data"), L.s("Törlöm a gyorsítótárat és a naplókat? A beállítások megmaradnak.", "Delete the cache and logs? Settings stay."), L.s("Törlés", "Delete"), new Runnable() { @Override public void run() { clearData(); } });
        } });
        // Egyéb
        Ui4.row(this, catCards[4], R.drawable.i4_reset, L.s("Alapértelmezett beállítások visszaállítása", "Reset to defaults"), L.s("Beállítások gyári állapotba; a fiók és a licenc marad", "Settings back to factory; account and licence stay"), new Runnable() { @Override public void run() {
            dialog(L.s("Visszaállítás", "Reset"), L.s("Visszaállítom az összes beállítást? A fiók, a licenc és a profil megmarad.", "Reset all settings? Account, licence and profile stay."), L.s("Visszaállítás", "Reset"), new Runnable() { @Override public void run() { resetDefaults(); } });
        } });
        Ui4.row(this, catCards[4], R.drawable.i4_bell, L.s("Értesítések", "Notifications"), L.s("Frissítések és rendszerüzenetek", "Updates and system messages"), new Runnable() { @Override public void run() { tab(NOTIF); } });
    }

    /** A Beállítások csoportjainak sorrendje (kisebb = előrébb). */
    private int rankGroup(String t) {
        if (t.equals(L.s("Megjelenés", "Appearance"))) return 0;
        if (t.equals(L.s("Nyelv", "Language"))) return 1;
        if (t.equals(L.s("Hozzáférés", "Access"))) return 2;
        if (t.startsWith(L.s("Tesztelői", "Tester"))) return 3;
        if (t.equals(L.s("Visszajelzés", "Feedback"))) return 4;
        if (t.equals(L.s("Névjegy", "About"))) return 5;
        return 6;
    }

    /** Egy csoport külön oldala: fejléc visszanyíllal, a tartalom a csoport elemeiből. */
    private LinearLayout subPage(LinearLayout page, String title) {
        LinearLayout sub = col();
        sub.setVisibility(View.GONE);
        LinearLayout head = row(sub);
        head.setGravity(Gravity.CENTER_VERTICAL);
        TextView back = text("‹", 28, WHITE, true);
        back.setPadding(px(6), 0, px(14), 0);
        back.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { closeSettingsSub(); } });
        head.addView(back);
        head.addView(text(title, 22, WHITE, true));
        ViewGroup parent = (ViewGroup) page.getParent();
        parent.addView(sub, parent.indexOfChild(page) + 1 + settingsSubs.size());
        settingsSubs.add(sub);
        return sub;
    }

    private void openSettingsSub(LinearLayout target) {
        if (settingsCur != null) settingsStack.add(settingsCur);
        page3.setVisibility(View.GONE);
        for (LinearLayout s : settingsSubs) s.setVisibility(s == target ? View.VISIBLE : View.GONE);
        settingsCur = target;
        mainView.scrollTo(0, 0);
    }

    /** Vissza: a csoportról a kategóriára, a kategóriáról a Beállítások főlapra. */
    private void closeSettingsSub() {
        if (settingsCur != null) settingsCur.setVisibility(View.GONE);
        if (!settingsStack.isEmpty()) {
            settingsCur = settingsStack.remove(settingsStack.size() - 1);
            settingsCur.setVisibility(View.VISIBLE);
        } else {
            settingsCur = null;
            page3.setVisibility(View.VISIBLE);
        }
        mainView.scrollTo(0, 0);
    }

    /** Az NPU-adatok háttérben olvasódnak, nem blokkolják a felületet. */
    private void readNpu() {
        npuText.setText(L.s("Olvasom…", "Reading…"));
        new Thread("npu") { @Override public void run() {
            String r;
            try { r = Npu.report(ctl.engine.sh); } catch (Exception e) { r = L.s("Nem sikerült olvasni: ", "Could not read: ") + e.getMessage(); }
            final String out = r;
            runOnUiThread(new Runnable() { @Override public void run() { npuText.setText(out); } });
        } }.start();
    }

    private void showSeg() {
        npuBox.setVisibility(seg == 2 ? View.VISIBLE : View.GONE);
        if (seg == 2) readNpu();
        head.setVisibility(seg == 3 ? View.VISIBLE : View.GONE);
        thermalBox.setVisibility(seg == 3 ? View.VISIBLE : View.GONE);
        cpuBox.setVisibility(seg == 0 ? View.VISIBLE : View.GONE);
        gpuBox.setVisibility(seg == 1 ? View.VISIBLE : View.GONE);
        for (int i = 0; i < segs.length; i++) paintNav(segs[i], i == seg);
    }

    /** A kezdőlap élő értékei. Csak a ténylegesen mért adat jelenik meg, a hiányzó helyén vonás áll. */
    private void refreshHome(boolean sample) {
        Engine e = ctl.engine;
        int cpu = -1, gpu = -1;
        int csum = 0, cn = 0;
        if (e.ready) for (Engine.Domain d : e.domains) if (d.gpu) gpu = d.usage; else if (d.usage >= 0) { csum += d.usage; cn++; }
        // a CPU-szám a klaszterek átlaga, nem a legterheltebbé: így egyezik a Chip oldal adataival
        cpu = cn == 0 ? -1 : csum / cn;
        ring.set(cpu);
        if (cpuRing != null) cpuRing.set(cpu);
        if (gpuRing != null) gpuRing.set(gpu);
        cpuStat.setText(cpu < 0 ? "–" : cpu + "%");
        gpuStat.setText(gpu < 0 ? L.s("Nincs adat", "No data") : gpu + "%");
        tempStat.setText(Float.isNaN(e.cpuTemp) ? "–" : Math.round(e.cpuTemp) + " °C");
        Intent bat = registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        int level = bat == null ? -1 : bat.getIntExtra("level", -1), scale = bat == null ? 100 : bat.getIntExtra("scale", 100);
        int st = bat == null ? -1 : bat.getIntExtra("status", -1);
        boolean charging = st == BatteryManager.BATTERY_STATUS_CHARGING || st == BatteryManager.BATTERY_STATUS_FULL;
        batStat.setText(level < 0 || scale <= 0 ? "–" : (level * 100 / scale) + "%  ·  " + (charging ? L.s("Töltés", "Charging") : L.s("Töltés nincs", "Not charging")));
        ActivityManager.MemoryInfo mem = new ActivityManager.MemoryInfo();
        ((ActivityManager) getSystemService(ACTIVITY_SERVICE)).getMemoryInfo(mem);
        ramStat.setText(String.format(L.loc(), "%.1f / %.1f", (mem.totalMem - mem.availMem) / 1073741824.0, mem.totalMem / 1073741824.0));
        try {
            StatFs sf = new StatFs(Environment.getDataDirectory().getPath());
            long tot = sf.getTotalBytes(), free = sf.getAvailableBytes();
            storStat.setText(tot <= 0 ? "–" : ((tot - free) * 100 / tot) + "%");
        } catch (RuntimeException ignored) { storStat.setText("–"); }
        if (ramRing != null) ramRing.set((int) ((mem.totalMem - mem.availMem) * 100 / Math.max(1, mem.totalMem)));
        gCpu.setText(cpu < 0 ? "–" : cpu + "%");
        gGpu.setText(gpu < 0 ? L.s("Nincs adat", "No data") : gpu + "%");
        gTemp.setText(Float.isNaN(e.cpuTemp) ? "–" : Math.round(e.cpuTemp) + " °C");
        gFps.setText("–");
        gPill.setText(ctl.turbo.enabled ? L.s("Gaming Turbo aktív", "Gaming Turbo on") : L.s("Gaming Turbo kikapcsolva", "Gaming Turbo off"));
        if (sample) loads.add(cpu, gpu);
        legend.setText("● CPU " + (cpu < 0 ? "–" : cpu + "%") + "     ● GPU " + (gpu < 0 ? "–" : gpu + "%"));
        Ui4.toggle(this, turboHome, ctl.turbo.enabled);
        activeRow.sub.setText(activeText());
        highlightQuick();
        Ui4.toggle(this, turboRow, ctl.turbo.enabled);
        Ui4.toggle(this, autoRow, ctl.turbo.autoRest);
    }

    /** 5.0 Security: a kezdőlapról nyílik. A meglévő eszközök elérhetők, a Security 2.0 fejlesztés alatt. */
    private void buildSecurityPlaceholder(LinearLayout page) {
        Ui4.row(this, page, R.drawable.i4_info, L.s("Rendszerinformáció", "System information"), L.s("Eszközök és állapot", "Devices and status"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, InfoPage.class)); } });
        Ui4.row(this, page, R.drawable.i4_modules, L.s("Root és modulok", "Root and modules"), L.s("RootShell, modulkezelő, eszközök", "RootShell, module manager, tools"), new Runnable() { @Override public void run() { tab(TOOLS); } });
    }

    /** 5.0 Statisztika fül: a meglévő mérések, és a fejlesztés alatt lévő grafikonok. */
    /** 5.0 Statisztika fül: a meglévő mérések, és a fejlesztés alatt lévő grafikonok. */
    /** 5.0 Statisztika fül: a meglévő mérések, és a fejlesztés alatt lévő grafikonok. */
    /** 5.0 Statisztika fül: a meglévő mérések, és a fejlesztés alatt lévő grafikonok. */
    /** Fejlesztés alatt álló sor: koppintásra csak tájékoztat, nem csinál semmit. */
    private void devRow(LinearLayout parent, int res, String title, String sub) {
        Ui4.row(this, parent, res, title, L.s("Fejlesztés alatt  ·  ", "In development  ·  ") + sub, new Runnable() { @Override public void run() {
            Toast.makeText(MainActivity.this, L.s("Ez a funkció még fejlesztés alatt áll.", "This feature is still in development."), Toast.LENGTH_SHORT).show();
        } });
    }

    /** 5.0 Statisztika: Élő adatok, Grafikonok, Napló, Riport – a meglévő mérőoldalakra visz, a többi fejlesztés alatt. */
    private void buildStatsPage(LinearLayout page) {
        final String[] names = {L.s("Élő adatok", "Live"), L.s("Grafikonok", "Charts"), L.s("Napló", "Log")};
        final LinearLayout[] parts = {col(), col(), col()};
        final Button[] bs = new Button[names.length];
        // a terhelésteszt a Statisztika tetején, kiemelve: innen indítható
        Ui4.Row stressGo = Ui4.row(this, page, R.drawable.i4_gauge, L.s3("Terhelésteszt indítása", "Start stress test", "Iniciar prueba de carga"), L.s3("Izzaszd meg a chipet, és nézd élőben a hőt és a sebességet", "Push the chip and watch heat and speed live", "Fuerza el chip y mira el calor y la velocidad en directo"), new Runnable() { @Override public void run() { tab(TEST); } });
        premium(stressGo.view);
        stressGo.end.setText("›");
        stressGo.end.setTextColor(Theme.accent());
        stressGo.end.setTextSize(22);
        LinearLayout seg = new LinearLayout(this);
        glass(seg, 26);
        seg.setPadding(px(3), px(6), px(3), px(6));
        page.addView(seg, wide());
        for (int i = 0; i < names.length; i++) {
            final int n = i;
            seg.addView(bs[i] = button(names[i]), weight());
            paintNav(bs[i], i == 0);
            bs[i].setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
                for (int j = 0; j < bs.length; j++) { paintNav(bs[j], j == n); parts[j].setVisibility(j == n ? View.VISIBLE : View.GONE); }
            } });
            page.addView(parts[i], wide());
            parts[i].setVisibility(i == 0 ? View.VISIBLE : View.GONE);
        }
        Ui4.row(this, parts[0], R.drawable.i4_pulse, L.s("Élő rendszerfigyelés", "Live monitor"), L.s("CPU, GPU, RAM és hőmérséklet valós időben", "CPU, GPU, RAM and temperature in real time"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, MonitorPage.class)); } });
        Ui4.row(this, parts[0], R.drawable.i4_gauge, L.s("Hőmérséklet-napló", "Temperature log"), L.s("Óránkénti, napi, heti és havi adatok", "Hourly, daily, weekly and monthly data"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, TempPage.class)); } });
        Ui4.row(this, parts[0], R.drawable.i4_pulse, "FPS-monitor", L.s("Képkockaszám mérése", "Frame rate monitoring"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, FpsPage.class)); } });
        Ui4.row(this, parts[0], R.drawable.i4_game, L.s("Stresszteszt", "Stress test"), L.s("Terhelés és hőmérséklet", "Load and temperature"), new Runnable() { @Override public void run() { tab(TEST); } });
        Ui4.row(this, parts[1], R.drawable.i4_gauge, L.s("Hőmérsékleti grafikon", "Temperature chart"), L.s("A mért hőmérséklet időben", "Measured temperature over time"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, TempPage.class)); } });
        Ui4.row(this, parts[1], R.drawable.i4_pulse, L.s("FPS-grafikon", "FPS chart"), L.s("Képkockaszám az idő függvényében", "Frame rate over time"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, FpsPage.class)); } });
        Ui4.row(this, parts[2], R.drawable.i4_gauge, L.s("Hőmérséklet-napló", "Temperature log"), L.s("A mért adatok előzményei", "Past readings"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, TempPage.class)); } });
        Ui4.row(this, parts[2], R.drawable.i4_reset, L.s("Frissítési napló", "Update log"), L.s("Telepítések és hibák", "Installs and errors"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, UpdateLogPage.class)); } });
        info(parts[2], R.drawable.i4_pulse, L.s("Diagnosztikai napló", "Diagnostics log"), L.s("Hibakeresés és rendszernapló", "Debugging and system log"), InfoPage.DIAG);
    }

    /** 5.0 Modulok fül: a Magisk / KernelSU / APatch modulkezelő, a többi funkció fejlesztés alatt. */
    private void buildModulesTab(LinearLayout root) {
        Ui4.row(this, root, R.drawable.i4_modules, L.s("Modulkezelő", "Module manager"), level >= Pass.DEV ? "Magisk / KernelSU / APatch" : L.s("🔒 Fejlesztői szinttől", "🔒 Developer level only"), new Runnable() { @Override public void run() { openModules(); } });
        Ui4.row(this, root, R.drawable.i4_plug, L.s("Modul telepítése ZIP-ből", "Install a module from ZIP"), L.s("Fájlellenőrzés és megerősítés telepítés előtt", "File check and confirmation before install"), new Runnable() { @Override public void run() { openModules(); } });
    }

    /** 5.0 Értesítések oldal: a harang innen nyílik. Az üzenetek forrásai később kerülnek be. */
    private void buildNotifPage(LinearLayout root) {
        Ui4.row(this, root, R.drawable.i4_reset, L.s("Frissítések", "Updates"), L.s("Új verzió és újdonságok", "New version and what's new"), new Runnable() { @Override public void run() { tab(UPDATE); } });
        Ui4.row(this, root, R.drawable.i4_gear, L.s("Értesítési beállítások", "Notification settings"), L.s("Beállítások → Egyéb → Értesítések", "Settings → Other → Notifications"), new Runnable() { @Override public void run() { tab(SETTINGS); } });
    }

    /** 5.0 kezdőlap: a kategória-csempék (Gaming, Engine, Battery, Security, System, Backup, Profile, Update, Eszközök). */
    private void buildHomeGrid(LinearLayout root) {
        LinearLayout grid = col();
        grid.addView(text(L.s("Kategóriák", "Categories"), 16, WHITE, true));
        String[] names = {"Gaming", "Engine", "Battery", "Security", "System", "Backup", "Profile", "Update", L.s("Eszközök", "Tools")};
        int[] icons = {R.drawable.i4_game, R.drawable.i4_cpu, R.drawable.i4_plug, R.drawable.i4_shield, R.drawable.i4_modules, R.drawable.i4_reset, R.drawable.i4_user, R.drawable.i4_bell, R.drawable.i4_tools};
        Runnable[] acts = {
            new Runnable() { @Override public void run() { tab(GAMING); } },
            new Runnable() { @Override public void run() { tab(CONTROL); } },
            new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, TempPage.class)); } },
            new Runnable() { @Override public void run() { tab(SECURITY); } },
            new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, InfoPage.class)); } },
            new Runnable() { @Override public void run() { tab(SETTINGS); } },
            new Runnable() { @Override public void run() { tab(PROFILE); } },
            new Runnable() { @Override public void run() { openUpdateWindow(); } },
            new Runnable() { @Override public void run() { tab(TOOLS); } }
        };
        LinearLayout r = null;
        for (int i = 0; i < names.length; i++) {
            if (i % 3 == 0) { r = new LinearLayout(this); r.setOrientation(LinearLayout.HORIZONTAL); grid.addView(r); }
            Ui4.tile(this, r, icons[i], names[i], acts[i]);
        }
        root.addView(grid, Math.min(1, root.getChildCount()));
    }

    /** 5.0: a fülök előzményei, hogy a vissza-gesztus egy lépést lépjen vissza, ne a Kezdőlapra. */
    private final ArrayList<Integer> tabHistory = new ArrayList<Integer>();
    private boolean tabBack;

    private void tab(int t) {
        if (!tabBack && openTab != t) { tabHistory.add(openTab); if (tabHistory.size() > 30) tabHistory.remove(0); }
        openTab = t;
        if (t != TEST) stress.stop(L.s("Leállítva: elhagytad a fület", "Stopped: you left the tab"));
        for (LinearLayout sp : settingsSubs) sp.setVisibility(View.GONE);
        settingsCur = null;
        settingsStack.clear();
        View[] pages = {homePage, controlPage, modulesTab, toolsPage, profilesPage, gamingPage, page3, stress.view, tunePage, updateTab, profilePage, securityPage, statsPage, notifPage};
        for (int i = 0; i < pages.length; i++) if (pages[i] != null) pages[i].setVisibility(i == t ? View.VISIBLE : View.GONE);
        page1.setVisibility(View.GONE);
        if (t == UPDATE) attachUpdate();
        subTitle.setText(t == HOME ? L.s("Kezdőlap", "Home") : t == CONTROL ? L.s("Chip", "Chip") : t == GAMING ? "Gaming Center" : t == STATS ? L.s("Statisztika", "Statistics")
                : t == TEST ? L.s("Stresszteszt", "Stress test") : t == MODULES ? L.s("Modulok", "Modules") : t == UPDATE ? L.s("Frissítés", "Update") : t == PROFILE ? L.s("Profil", "Profile")
                : t == PROFILES ? L.s("Profilok", "Profiles") : t == TOOLS ? L.s("Eszközök", "Tools") : t == SECURITY ? "Security" : t == SETTINGS ? L.s("Beállítások", "Settings")
                : t == NOTIF ? L.s("Értesítések", "Notifications") : t == TUNE ? L.s("Tweaks", "Tweaks") : L.s("Optimalizálás", "Optimize"));
        if (t == CONTROL) showSeg();
        int at = t == HOME ? 0 : t == CONTROL || t == TUNE ? 1 : t == GAMING ? 2 : t == STATS || t == TEST ? 3 : t == MODULES ? 4 : t == UPDATE ? 5
                : t == PROFILE || t == PROFILES || t == TOOLS || t == SECURITY ? 6 : -1;
        for (int i = 0; i < nav.length; i++) {
            paintNav(nav[i], i == at);
            if (navDr[i] != null) navDr[i].setTint(i == at ? Theme.accent() : 0xFFB8B8C4);
        }
        mainView.scrollTo(0, 0);
    }

    /** A helyi profilkép (256×256 PNG), vagy null, ha nincs. */
    private android.graphics.Bitmap avatarBitmap() {
        java.io.File f = new java.io.File(getFilesDir(), "avatar.png");
        return f.exists() ? android.graphics.BitmapFactory.decodeFile(f.getPath()) : null;
    }

    /** A kiválasztott képből négyzetet vág, 256 képpontra kicsinyíti, és csak a telefonon menti. */
    private void saveAvatar(android.net.Uri uri) throws java.io.IOException {
        android.graphics.Bitmap src;
        try (java.io.InputStream in = getContentResolver().openInputStream(uri)) { src = android.graphics.BitmapFactory.decodeStream(in); }
        if (src == null) throw new java.io.IOException("nem kép");
        int s = Math.min(src.getWidth(), src.getHeight());
        android.graphics.Bitmap sq = android.graphics.Bitmap.createBitmap(src, (src.getWidth() - s) / 2, (src.getHeight() - s) / 2, s, s);
        android.graphics.Bitmap out = android.graphics.Bitmap.createScaledBitmap(sq, 256, 256, true);
        try (java.io.FileOutputStream o = new java.io.FileOutputStream(new java.io.File(getFilesDir(), "avatar.png"))) {
            out.compress(android.graphics.Bitmap.CompressFormat.PNG, 100, o);
        }
    }

    private void pickAvatar() {
        try { startActivityForResult(new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("image/*"), PICK_AVATAR); }
        catch (ActivityNotFoundException e) { Toast.makeText(this, L.s("Nem tudtam megnyitni", "Could not open it"), Toast.LENGTH_LONG).show(); }
    }

    /** Felhasználónév: helyben, legfeljebb 20 karakter. */
    private void askName() {
        final EditText e = new EditText(this);
        e.setSingleLine(true);
        e.setFilters(new android.text.InputFilter[] { new android.text.InputFilter.LengthFilter(20) });
        e.setText(prefs().getString("profName", ""));
        new AlertDialog.Builder(this)
            .setTitle(L.s("Felhasználónév", "Username"))
            .setView(e)
            .setPositiveButton(L.s("Mentés", "Save"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
                prefs().edit().putString("profName", e.getText().toString().trim()).apply();
                refreshProfile();
            } })
            .setNegativeButton(L.s("Mégse", "Cancel"), null)
            .show();
    }

    private void refreshProfile() {
        if (profilePage == null) return;
        profilePage.removeAllViews();
        buildProfile(profilePage);
    }

    /** Profil oldal, a képen látható felépítéssel: avatar, fiók, licenc, beállítások, készítő. */
    private void buildProfile(LinearLayout root) {
        LinearLayout hero = col();
        hero.setGravity(Gravity.CENTER_HORIZONTAL);
        GradientDrawable circ = new GradientDrawable();
        circ.setShape(GradientDrawable.OVAL);
        circ.setColor(0x10102A);
        circ.setStroke(px(2), Theme.accent());
        android.graphics.Bitmap pic = avatarBitmap();
        ImageView av;
        if (pic != null) {
            av = new ImageView(this);
            av.setImageBitmap(pic);
            av.setScaleType(ImageView.ScaleType.CENTER_CROP);
            av.setClipToOutline(true);
            av.setOutlineProvider(ViewOutlineProvider.BACKGROUND);
        } else {
            av = Ui4.icon(this, R.drawable.i4_user, WHITE);
            av.setPadding(px(22), px(22), px(22), px(22));
        }
        av.setBackground(circ);
        av.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { pickAvatar(); } });
        hero.addView(av, new LinearLayout.LayoutParams(px(104), px(104)));
        String mail = prefs().getString("cloudMail", "");
        String nick = prefs().getString("profName", "");
        TextView who = text(!nick.isEmpty() ? nick : mail.isEmpty() ? L.s("Nincs bejelentkezve", "Not signed in") : mail, 20, WHITE, true);
        who.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams wp = new LinearLayout.LayoutParams(-2, -2);
        wp.topMargin = px(12);
        hero.addView(who, wp);
        LinearLayout badges = row(hero);
        badges.setGravity(Gravity.CENTER);
        if (Theme.proOn) badges.addView(pillBadge("Pro", 0xFFF5C451));
        if (level >= Pass.BETA) badges.addView(pillBadge(L.s("BETA Tesztelő", "BETA Tester"), 0xFFFF4A52));
        root.addView(hero, wide());

        root.addView(label(L.s3("Készülék", "Device", "Dispositivo")));
        LinearLayout dev = card(root);
        info(dev, R.drawable.i4_cpu, Device.get().phone, Device.get().chip + " · Android " + Build.VERSION.RELEASE, InfoPage.SYSTEM);

        root.addView(label(L.s("Fiók", "Account")));
        LinearLayout acc = card(root);
        Ui4.Row lic = Ui4.row(this, acc, R.drawable.i4_shield, "Pro-licenc", L.s("Minden prémium funkció elérhető", "All premium features"), null);
        lic.end.setText(Theme.proOn ? L.s("Aktív", "Active") : L.s("Nincs", "None"));
        Ui4.Row beta = Ui4.row(this, acc, R.drawable.i4_user, "BETA program", L.s("Korai build-ek, új funkciók tesztelése", "Early builds, testing new features"), null);
        beta.end.setText(level >= Pass.BETA ? L.s("Csatlakozva", "Joined") : L.s("Nincs", "None"));
        Ui4.row(this, acc, R.drawable.i4_reset, "Cloud (Firebase)", L.s("Szinkronizálás, biztonsági mentés", "Sync, backup"), new Runnable() { @Override public void run() { tab(SETTINGS); } });
        Ui4.row(this, acc, R.drawable.i4_user, L.s("Felhasználónév", "Username"), nick.isEmpty() ? L.s("Nincs beállítva", "Not set") : nick, new Runnable() { @Override public void run() { askName(); } });
        Ui4.row(this, acc, R.drawable.i4_user, L.s("Profilkép", "Profile picture"), L.s("Csak a telefonodon marad", "Stays on your phone"), new Runnable() { @Override public void run() { pickAvatar(); } });
        Ui4.row(this, acc, R.drawable.tool_monitor, L.s("Hőmérséklet-napló", "Temperature log"), L.s("Óránkénti mérés, napi, heti, havi átlag", "Hourly readings, daily, weekly and monthly averages"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, TempPage.class)); } });
        Ui4.row(this, acc, R.drawable.i4_info, L.s3("Frissítés-követő", "Update tracker", "Seguimiento de actualizaciones"), L.s3("Dátumok és újdonságok csatornánként", "Dates and what's new per channel", "Fechas y novedades por canal"), new Runnable() { @Override public void run() { startActivity(new Intent(MainActivity.this, UpdateLogPage.class)); } });

        root.addView(label(L.s("Beállítások", "Settings")));
        LinearLayout set = card(root);
        Ui4.row(this, set, R.drawable.i4_gear, L.s("Beállítások", "Settings"), L.s("Téma, nyelv, mentés", "Theme, language, backup"), new Runnable() { @Override public void run() { tab(SETTINGS); } });
        Ui4.row(this, set, R.drawable.i4_reset, L.s("Frissítés", "Update"), L.s("Keresés és letöltés", "Check and download"), new Runnable() { @Override public void run() { openUpdateWindow(); } });
        Ui4.Row ch = Ui4.row(this, set, R.drawable.i4_reset, L.s("Frissítési csatorna", "Update channel"), "", new Runnable() { @Override public void run() { tab(SETTINGS); } });
        int c = channel();
        ch.end.setText(c >= Pass.DEV ? "PRE-BETA" : c >= Pass.BETA ? "BETA" : "STABLE");
        Ui4.row(this, set, R.drawable.i4_chat, L.s("Visszajelzés / Hibajelentés", "Feedback / Bug report"), "", new Runnable() { @Override public void run() { openFeedback(); } });
        Ui4.row(this, set, R.drawable.i4_globe, "GitHub", "", new Runnable() { @Override public void run() { link("https://github.com/andriszsigri5187"); } });
        Ui4.row(this, set, R.drawable.i4_chat, L.s("Telegram Közösség", "Telegram community"), "", new Runnable() { @Override public void run() { link(Feedback.TELEGRAM); } });
        Ui4.Row about = Ui4.row(this, set, R.drawable.i4_info, L.s("Névjegy", "About"), "", null);
        about.end.setText("SiliCool " + version());

        root.addView(label(L.s("Eszközök és adatok", "Tools and data")));
        LinearLayout tl = card(root);
        Ui4.row(this, tl, R.drawable.i4_palette, L.s("Témák", "Themes"), L.s("Megjelenés, szín és ikonok", "Appearance, colour and icons"), new Runnable() { @Override public void run() { tab(SETTINGS); } });
        Ui4.row(this, tl, R.drawable.i4_game, L.s("Játéklista", "Game list"), L.s("Kezelt játékok", "Managed games"), new Runnable() { @Override public void run() { tab(GAMING); } });
        Ui4.row(this, tl, R.drawable.i4_reset, L.s("Mentés és visszaállítás", "Backup and restore"), L.s("Beállítások, profil, modulok", "Settings, profile, modules"), new Runnable() { @Override public void run() { tab(SETTINGS); } });
        Ui4.row(this, tl, R.drawable.i4_modules, L.s("Eszközök", "Tools"), L.s("Rendszerkezelés, modulok, diagnosztika", "System management, modules, diagnostics"), new Runnable() { @Override public void run() { tab(TOOLS); } });
        info(tl, R.drawable.i4_shield, "SelfCheck", L.s("Rendszer és kompatibilitás", "System and compatibility"), InfoPage.SECURITY);
        info(tl, R.drawable.i4_info, L.s("Naplók / Trace", "Logs / Trace"), L.s("Hibakeresés, jelentés", "Debugging, reports"), InfoPage.LOGS);

        LinearLayout cr = card(root);
        cr.addView(text(L.s3("Készítette", "Made by", "Creado por"), 12, GRAY, false));
        cr.addView(text("andriszsigri5187", 16, WHITE, true));
    }

    /** A Beállítások tetején: a logó, a név, a verzió és a Pro-jelzés, a képen látható módon. */
    private void buildSettingsHeader(LinearLayout parent) {
        // Xiaomi-szerű fiók-kártya a Beállítások tetején: a profilra visz
        LinearLayout c = card(parent);
        c.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tab(PROFILE); } });
        LinearLayout r = row(c);
        r.setGravity(Gravity.CENTER_VERTICAL);
        ImageView logo = new ImageView(this);
        logo.setImageResource(R.mipmap.ic_launcher);
        r.addView(logo, new LinearLayout.LayoutParams(px(52), px(52)));
        LinearLayout t = col();
        t.setPadding(px(12), 0, 0, 0);
        t.addView(text("SiliCool", 20, WHITE, true));
        t.addView(text(L.s("Profil, testreszabás, teljesítmény", "Profile, customisation, performance"), 12, GRAY, false));
        r.addView(t, new LinearLayout.LayoutParams(0, -2, 1));
        if (Theme.proOn) r.addView(pillBadge("Pro", 0xFFF5C451));
        r.addView(pillBadge(version(), WHITE));
        r.addView(text("›", 22, GRAY, false));
    }

    /** Kis színes címke a profilon: Pro, BETA Tesztelő. */
    private TextView pillBadge(String s, int color) {
        TextView t = text(s, 12, color, true);
        t.setPadding(px(12), px(6), px(12), px(6));
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(px(16));
        g.setColor(0x22000000 | (color & 0x00FFFFFF));
        g.setStroke(px(1), color);
        t.setBackground(g);
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-2, -2);
        p.setMargins(px(4), 0, px(4), 0);
        t.setLayoutParams(p);
        return t;
    }

    /** A Chip Center fejléce: a telefon chipje és az élő adatok jelzése. */
    private void buildChipHero(LinearLayout parent) {
        LinearLayout c = card(parent);
        LinearLayout r = row(c);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.addView(Ui4.icon(this, R.drawable.i4_cpu, Theme.accent()), new LinearLayout.LayoutParams(px(56), px(56)));
        LinearLayout t = col();
        t.setPadding(px(14), 0, 0, 0);
        t.addView(text("Chip Center", 22, WHITE, true));
        t.addView(text("CPU · GPU · NPU · " + L.s("Monitorozás · Vezérlés", "Monitoring · Control"), 12, GRAY, false));
        t.addView(text(Device.get().chip, 13, WHITE, false));
        t.addView(text(L.s("● Valós idejű rendszeradatok", "● Live system data"), 12, Theme.accent(), false));
        r.addView(t, new LinearLayout.LayoutParams(0, -2, 1));
    }

    /** Teljesítményvezérlés: automatikus vagy kézi mód, és a CPU-profil gombjai. */
    private void buildPerformance(LinearLayout parent) {
        LinearLayout c = card(parent);
        c.addView(text(L.s("Teljesítményvezérlés", "Performance control"), 16, WHITE, true));
        segmented(c, new String[]{L.s("Automatikus", "Automatic"), L.s("Manuális", "Manual")}, ctl.turbo.autoRest ? 0 : 1, new Pick() { @Override public void pick(int i) { if (locked()) return; clean(); ctl.setAuto(i == 0); } });
        c.addView(text(L.s("CPU profil", "CPU profile"), 12, GRAY, false));
        final int[] pf = {Engine.ECO, Engine.BALANCED, Engine.MEDIUM, Engine.GAMING};
        int sel = -1;
        for (int i = 0; i < pf.length; i++) if (pf[i] == ctl.profile) sel = i;
        segmented(c, new String[]{"Eco", "Balanced", "Performance", "Gaming"}, sel, new Pick() { @Override public void pick(int i) { choose(pf[i]); } });
    }

    /** A harang jelzi, ha van új kiadás. */
    void updateBadge(boolean on) {
        if (badge != null) badge.setVisibility(on ? View.VISIBLE : View.GONE);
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

    private void tileLabel(Button b) { b.setText(L.s("Gyorsgomb: ", "Tile: ") + AutoTile.names()[Math.max(0, Math.min(AutoTile.OPEN, prefs().getInt("tile", 0)))]); }

    /** Android 13-tól a rendszer felajánlja a gyorsgomb hozzáadását; reflexió, mert a régi platform-jarban nincs benne. */
    private void addTile() {
        String help = L.s("Húzd le a sávot, koppints a szerkesztésre, és húzd be a SiliCoolt", "Pull down the panel, tap edit, and drag in SiliCool");
        try {
            Class<?> consumer = Class.forName("java.util.function.Consumer");
            Object cb = java.lang.reflect.Proxy.newProxyInstance(getClassLoader(), new Class<?>[]{consumer}, new java.lang.reflect.InvocationHandler() {
                @Override public Object invoke(Object o, java.lang.reflect.Method m, Object[] a) {
                    String n = m.getName();
                    return n.equals("equals") ? (Object) (o == a[0]) : n.equals("hashCode") ? (Object) System.identityHashCode(o) : n.equals("toString") ? "tile" : null;
                }
            });
            java.util.concurrent.Executor ex = new java.util.concurrent.Executor() { @Override public void execute(Runnable r) { runOnUiThread(r); } };
            Object sb = getSystemService("statusbar");
            sb.getClass().getMethod("requestAddTileService", ComponentName.class, CharSequence.class, android.graphics.drawable.Icon.class, java.util.concurrent.Executor.class, consumer)
                .invoke(sb, new ComponentName(this, AutoTile.class), "SiliCool", android.graphics.drawable.Icon.createWithResource(this, R.drawable.ic_stat), ex, cb);
        } catch (Exception e) { /* régebbi Android vagy a gyártó letiltotta: marad a kézi út */ }
        Toast.makeText(this, L.s("Ha nem ugrik fel semmi: ", "If nothing pops up: ") + help, Toast.LENGTH_LONG).show();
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
        turboBtn.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { toggleTurbo(); } });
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
    /** Turbo be- vagy kikapcsolása: a kezdőlap, a Chip és a gyorsgomb is ezt használja. */
    private void toggleTurbo() {
        if (ctl.turbo.enabled) { ctl.setTurbo(false); return; }
        if (!ctl.engine.canWrite()) { ctl.setTurbo(true); return; }
        dialog(L.s("Turbó mód", "Turbo mode"), L.s("A kiválasztott játékoknál a beállított erősségre vált: Hűvös, Közepes vagy Erős. Az Erős jobban melegíti és meríti a telefont. Kilépéskor visszaáll az előző profil.", "Switches to the strength you set for each selected game: Cool, Medium or Strong. Strong heats and drains the phone more. The previous profile returns when you exit."), L.s("Bekapcsolom", "Turn on"), new Runnable() { @Override public void run() { ctl.setTurbo(true); } });
    }

    /** A profil, ami ténylegesen érvényben van: nem a kiválasztott, ha a rendszer nem engedi az íráshoz. */
    private String activeText() {
        Turbo t = ctl.turbo;
        if (t.active) return L.s("Játék, ", "Game, ") + modeName(t.mode);
        if (t.resting) return name(Engine.REST) + " " + L.s("(pihenő)", "(rest)");
        if (ctl.engine.desired == null) return L.s("Nincs alkalmazva, gyári tartomány", "Not applied, stock range");
        String s = name(ctl.profile);
        if (ctl.engine.throttled) s += "  ·  " + L.s("hővédelem aktív", "heat guard on");
        return s;
    }

    /** A gyorsgombok közül az aktuális kiemelése. Sorrend: Turbo, Eco, Balanced, Medium. */
    private void highlightQuick() {
        if (quickRow == null) return;
        int sel = -1;
        if (ctl.turbo.enabled) sel = 0;
        else if (ctl.engine.desired != null) sel = ctl.profile == Engine.ECO ? 1 : ctl.profile == Engine.BALANCED ? 2 : ctl.profile == Engine.MEDIUM ? 3 : -1;
        for (int i = 0; i < quickRow.getChildCount(); i++) Ui4.frame(this, quickRow.getChildAt(i), i == sel);
    }

    /** Kártya a fénylő szegéllyel és árnyékkal: a Chip Tuner kiemelése. */
    private void premium(View v) {
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{(Theme.solid() & 0x00FFFFFF) | 0xE6000000, 0xF20B0B0F});
        g.setCornerRadius(px(16));
        g.setStroke(px(2), Theme.accent() | 0xFF000000);
        v.setBackground(g);
        v.setElevation(px(8));
    }

    /** A telefon képe, ha van a csomagban `phone_<modell>` néven; különben a jelzett színes helykitöltő. */
    private View phoneArt() {
        String key = "phone_" + Build.MODEL.toLowerCase(java.util.Locale.ROOT).replaceAll("[^a-z0-9]+", "_");
        int res = getResources().getIdentifier(key, "drawable", getPackageName());
        if (res != 0) {
            ImageView iv = new ImageView(this);
            iv.setImageResource(res);
            iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
            return iv;
        }
        View art = new View(this);
        GradientDrawable ag = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{0xFF3A0B10, 0xFF0B0B0F});
        ag.setCornerRadius(px(9));
        ag.setStroke(px(2), Theme.accent());
        art.setBackground(ag);
        return art;
    }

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
                if (!games && (sys || p.contains("magisk") || p.contains("kernelsu") || p.contains("apatch") || ime.startsWith(p + "/") || ctl.turbo.games.contains(p))) continue;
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

    @Override protected void onResume() { super.onResume(); if (refused) return; ctl.attach(this); refresh(); if (pendingUpdate && wizard == null && ctl.seenIntro() && ctl.hasAccess()) { pendingUpdate = false; tab(SETTINGS); } checkUpdate(false); UpdateJob.sync(this); Account.sync(this, ctl, false); showGroupOnce(); }

    /** Első indításkor egyszer felajánlja a Telegram-csoportot. Később a Beállítások alján érhető el. */
    private void showGroupOnce() {
        SharedPreferences p = prefs();
        if (p.getBoolean("grpAsked", false)) return;
        p.edit().putBoolean("grpAsked", true).apply();
        new AlertDialog.Builder(this)
            .setTitle(L.s("Csatlakozz a SiliCool csoporthoz", "Join the SiliCool group"))
            .setMessage(L.s("Kérdésekhez, visszajelzéshez és hírekhez van Telegram-csoport. Magyarul és angolul is írhatsz.", "There is a Telegram group for questions, feedback and news. You can write in Hungarian or English."))
            .setPositiveButton(L.s("Csatlakozom", "Join"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { link(Feedback.GROUP); } })
            .setNegativeButton(L.s("Később", "Later"), null)
            .show();
    }
    @Override protected void onPause() { if (refused) { super.onPause(); return; } stress.stop(L.s("Leállítva: kiléptél az appból", "Stopped: you left the app")); ctl.detach(); if (!isChangingConfigurations() && ctl.cloud.signedIn() && !ctl.snapshot().equals(ctl.base())) Account.sync(this, ctl, false); super.onPause(); }

    @Override public void onUpdate(String msg) {
        if (msg != null && msg.startsWith("CHECK")) {
            if (wizard != null) wizard.update(msg.substring(5));
            msg = null;
        } else if (wizard != null) wizard.update(null);
        if (msg != null && msg.startsWith("DIAG")) showDiag(msg.substring(4));
        else if (msg != null) Toast.makeText(this, msg, Toast.LENGTH_LONG).show();
        refresh();
        refreshHome(true);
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

    private void showDiag(final String s) {
        dialog(L.s("Diagnosztika", "Diagnostics"), s, L.s("Másolás", "Copy"), new Runnable() { @Override public void run() {
            ((ClipboardManager) getSystemService(CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("SiliCool", s));
        } });
    }

    private void refresh() {
        Engine e = ctl.engine;
        boolean ok = e.ready && ctl.error == null;
        refreshHome(false);
        pill.setVisibility(ok && e.canWrite() && !e.throttled ? View.GONE : View.VISIBLE);
        if (heat != null) {
            ctl.trace.fill(heat.stats);
            heat.invalidate();
            heatText.setText(L.s("Piros: chip hőfoka (°C), fehér: legterheltebb CPU-csoport (%). Csak addig mér sűrűn, amíg nyitva az app.", "Red: chip temperature (°C), white: busiest CPU group (%). It samples often only while the app is open."));
        }
        if (rawText != null) rawText.setText(e.sensors.isEmpty() ? L.s("Nincs olvasható szenzor.", "No readable sensors.") : e.sensors.trim());
        state.setText(ctl.connecting ? (ctl.shizuku ? L.s("Kapcsolódás a Shizukuhoz…", "Connecting to Shizuku…") : L.s3("Root kérése… nézd a root-kezelő ablakát (Magisk, KernelSU vagy APatch)", "Requesting root… check the root manager prompt (Magisk, KernelSU or APatch)", "Pidiendo root… mira la ventana del gestor de root (Magisk, KernelSU o APatch)")) : ok ? (e.canWrite() ? (ctl.shizuku ? L.s("Shizuku (root joggal)", "Shizuku (with root)") : "Root") + "  •  " + name(ctl.profile) : L.s("Shizuku  •  korlátozott mód", "Shizuku  •  limited mode")) : (ctl.shizuku ? L.s("Shizuku: nincs kapcsolat", "Shizuku: not connected") : L.s("Root: nem elérhető", "Root: not available")));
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
        for (int i = 0; i < 2; i++) paintNav(accessBtns[i], ctl.shizuku == (i == 1));
        String now = ctl.turbo.active ? L.s("Játék, ", "Game, ") + modeName(ctl.turbo.mode) : name(ctl.turbo.resting ? Engine.REST : ctl.profile);
        statusText.setText(ctl.connecting ? L.s("Kapcsolódás…", "Connecting…") : !ok ? L.s("Nincs kapcsolat, nézd a Vezérlés fület", "Not connected, see the Control tab")
            : lock ? L.s("Shizuku, korlátozott mód", "Shizuku, limited mode") : e.throttled ? L.s("Hővédelem aktív, lehűtöm a chipet", "Heat guard active, cooling the chip")
            : L.s("Minden rendben  •  ", "All good  •  ") + (auto ? L.s("Automata: ", "Auto: ") : L.s("Profil: ", "Profile: ")) + now);
        GradientDrawable dot = new GradientDrawable();
        dot.setShape(GradientDrawable.OVAL);
        dot.setColor(ctl.connecting || (ok && (lock || e.throttled)) ? 0xFFFFC04D : ok ? 0xFF34D399 : RED);
        statusDot.setBackground(dot);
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
        for (Engine.Core k : e.cores) updateCore(k);
    }

    private void updateCore(Engine.Core k) {
        CoreCard c = coreViews.get(k.cpu);
        if (c == null) return;
        boolean root = ctl.engine.canWrite();
        // Csak a változott értéket írjuk a nézetbe: a minden körben ismételt újrarajzolás okozza a döccenést.
        String freq = !k.online ? L.s("kikapcsolva", "switched off") : k.cur > 0 ? String.format(L.loc(), "%.2f GHz", k.cur / 1e6) + "  •  " + (k.cur / 1000) + " MHz" : L.s("nincs adat", "no data");
        if (!freq.equals(c.shownFreq)) { c.freq.setText(freq); c.shownFreq = freq; }
        String use = !k.online ? L.s("Terhelés: –", "Load: –") : k.usage < 0 ? L.s("Terhelés: nincs adat", "Load: no data") : L.s("Terhelés: ", "Load: ") + k.usage + "%";
        if (!use.equals(c.shownUse)) { c.use.setText(use); c.shownUse = use; }
        int load = Math.max(0, k.usage);
        if (load != c.shownLoad) { c.load.setProgress(load); c.shownLoad = load; }
        // A minimumon (MIN_ON) nem lehet több magot kikapcsolni, a gomb ilyenkor letiltva marad.
        boolean floor = k.online && ctl.engine.onlineCount() <= Engine.MIN_ON;
        boolean can = root && k.switchable && !floor;
        String btn = !root ? L.s("🔒 Root szükséges a kapcsoláshoz", "🔒 Root required to switch")
                : !k.switchable ? L.s("Induló mag, nem kapcsolható ki", "Boot core, cannot be switched off")
                : floor ? L.s3("Legalább " + Engine.MIN_ON + " mag mindig fut", "At least " + Engine.MIN_ON + " cores always on", "Al menos " + Engine.MIN_ON + " núcleos siempre activos")
                : k.online ? L.s("Kikapcsolás", "Switch off") : L.s("Bekapcsolás", "Switch on");
        if (!btn.equals(c.shownBtn)) { c.toggle.setText(btn); c.shownBtn = btn; }
        c.toggle.setEnabled(can);
        paint(c.toggle, can);
    }

    /** Magonként egy kártya: órajel, terhelés és ki- / bekapcsoló gomb. */
    private void buildCores(List<Engine.Core> ks) {
        coreViews.clear();
        if (ks.isEmpty()) return;
        cpuBox.addView(text(L.s("Magonként", "Per core"), 15, WHITE, true));
        for (final Engine.Core k : ks) {
            final CoreCard c = new CoreCard();
            LinearLayout box = card(cpuBox);
            box.addView(text("CPU " + k.cpu, 15, Theme.accent(), true));
            box.addView(c.freq = text("", 26, WHITE, true));
            box.addView(c.use = text("", 13, GRAY, false));
            c.load = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
            c.load.setMax(100);
            box.addView(c.load, wide());
            box.addView(c.toggle = button(""), wide());
            c.toggle.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
                ctl.setCore(k, !k.online);
            } });
            coreViews.put(k.cpu, c);
        }
    }

    private void build(List<Engine.Domain> ds) {
        shown = ds;
        cpuBox.removeAllViews();
        gpuBox.removeAllViews();
        views.clear();
        if (ds.isEmpty()) cpuBox.addView(text(ctl.engine.canWrite() ? L.s("Nem találtam olvasható CPU/GPU-felületet a kernelben.", "No readable CPU/GPU interface found in the kernel.") : L.s("🔒 A CPU és a GPU adataihoz root szükséges", "🔒 CPU and GPU data require root"), 15, RED, false));
        for (final Engine.Domain d : ds) {
            final Card c = new Card();
            LinearLayout k = card(d.gpu ? gpuBox : cpuBox);
            k.addView(text(d.title, 15, Theme.accent(), true));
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
        buildCores(ctl.engine.cores);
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
}
