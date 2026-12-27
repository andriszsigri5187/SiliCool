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
    private final Button[] nav = new Button[4];
    private static int openTab; // témaváltáskor ugyanott maradjunk
    private LinearLayout page3, head;
    private View shell;
    private Drawer drawer;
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
        level = ctl.level();
        ScrollView sv = new ScrollView(this);
        LinearLayout sh = col();
        sh.setFitsSystemWindows(true);
        sh.setBackground(Theme.background());
        sh.addView(sv, new LinearLayout.LayoutParams(-1, 0, 1));
        FrameLayout frame = new FrameLayout(this);
        frame.setBackgroundColor(Theme.bg());
        frame.addView(sh, new FrameLayout.LayoutParams(-1, -1));
        drawer = new Drawer(this, frame);
        shell = frame;
        LinearLayout root = col();
        root.setPadding(px(16), px(16), px(16), px(32));
        sv.addView(root);

        LinearLayout top = row(root), names0 = col();
        top.setGravity(Gravity.CENTER_VERTICAL);
        ImageButton menu = new ImageButton(this);
        menu.setImageResource(R.drawable.nav_menu);
        menu.setBackground(null);
        menu.setContentDescription(L.s("Eszközök oldalsáv megnyitása", "Open the tools side panel"));
        menu.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { drawer.open(); } });
        LinearLayout.LayoutParams mp = new LinearLayout.LayoutParams(px(48), px(48));
        mp.setMargins(-px(10), 0, px(4), 0);
        top.addView(menu, mp);
        ImageView logo = new ImageView(this);
        logo.setImageResource(R.mipmap.ic_launcher);
        top.addView(logo, new LinearLayout.LayoutParams(px(58), px(58)));
        names0.setPadding(px(14), 0, 0, 0);
        names0.addView(text("SiliCool", 24, WHITE, true));
        TextView ver = text(version() + (level > 0 ? "  •  " + Tester.name(level).toUpperCase(L.loc()) : ""), 11, WHITE, true);
        GradientDrawable vg = new GradientDrawable();
        vg.setCornerRadius(px(12));
        vg.setColor((Theme.solid() & 0x00FFFFFF) | 0x8C000000);
        vg.setStroke(px(1), (Theme.accent() & 0x00FFFFFF) | 0xB3000000);
        ver.setBackground(vg);
        ver.setPadding(px(10), px(3), px(10), px(3));
        names0.addView(ver, new LinearLayout.LayoutParams(-2, -2));
        // A főképernyőn mindig látszik, milyen készülékről és chipről van szó.
        Device dev = Device.get();
        names0.addView(text(dev.phone + "  •  " + dev.chip, 12, GRAY, false));
        top.addView(names0);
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
        String[] names = {L.s("Vezérlés", "Control"), L.s("Teszt", "Test"), L.s("Beállítások", "Settings"), L.s("Frissítés", "Update")};
        int[] icons = {R.drawable.nav_control, R.drawable.nav_test, R.drawable.nav_settings, R.drawable.nav_update};
        for (int i = 0; i < nav.length; i++) {
            final int t = i;
            bar.addView(nav[i] = button(names[i]), weight());
            nav[i].setTextSize(12);
            nav[i].setPadding(px(2), px(9), px(2), px(8));
            nav[i].setCompoundDrawablePadding(px(3));
            nav[i].setCompoundDrawablesWithIntrinsicBounds(0, icons[i], 0, 0);
            nav[i].setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tab(t); } });
        }
        head = card(root);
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
        root.addView(page3 = col());
        upd = new UpdatePage(this, ctl); // a nézete a Frissítés ablakban jelenik meg, lásd openUpdateWindow()
        mainView = sv;
        tab(openTab);
        pendingUpdate = getIntent().getBooleanExtra("update", false); // értesítésre a frissítési ablak nyílik
        root = page1; // innentől minden a Vezérlés fülre kerül
        root.addView(label(L.s("Automata mód", "Auto mode")));
        LinearLayout ac = card(root);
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
        if (level >= Pass.BETA) {
            page1.addView(label(L.s("Az utolsó percek (béta)", "Last few minutes (beta)")));
            LinearLayout hk = card(page1);
            heat = new Chart(this);
            heat.stats = new Stress.Stats();
            hk.addView(heat, wide());
            hk.addView(heatText = text("", 13, GRAY, false));
            Button bug = button(L.s("Hiba jelentése", "Report a bug"));
            root.addView(bug, wide());
            bug.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
                openFeedback();
            } });
        }
        buildSettings(page3);
        if (!ctl.hasLang()) { ctl.hold = !ctl.engine.ready; chooseLang(); }
        else if (ctl.seenIntro() && ctl.hasAccess()) { ctl.hold = false; setContentView(shell); askNotifications(); }
        else { ctl.hold = !ctl.engine.ready; openWizard(); }
    }

    SharedPreferences prefs() { return getSharedPreferences("cc", 0); }
    String version() {
        return UpdateJob.version(this);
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
            try { r = Updater.check(version(), level); ok = true; } catch (Exception ex) { err = ex; /* nincs net vagy a GitHub nem válaszolt */ }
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
                if (found != null && (manual || !found.version.equals(prefs().getString("updSkip", "")))) popup(found, manual);
                else if (manual) Toast.makeText(MainActivity.this, done ? L.s("Ez a legújabb verzió: ", "You have the latest version: ") + version()
                    : Updater.failText(why), Toast.LENGTH_LONG).show();
            } });
        } }.start();
    }

    private static String popped = ""; // egy megnyitás alatt egyszer ugrik fel, utána a kártya marad
    /** Felugró ablak a változásokkal. */
    void popup(final Updater.Release r, boolean always) {
        boolean tapped = getIntent().getBooleanExtra("update", false);
        getIntent().removeExtra("update");
        UpdateJob.clear(this);
        prefs().edit().putString("updNoted", r.version).apply(); // amit itt láttál, arról értesítés már nem kell
        if (wizard != null || !always && !tapped && r.version.equals(popped)) return;
        popped = r.version;
        String n = Updater.notes(r.notes, L.code());
        new AlertDialog.Builder(this).setTitle(L.s("Új frissítés: ", "Update available: ") + r.version)
            .setMessage(L.s("Nálad most: ", "You have: ") + version() + "\n" + L.s("Készülék: ", "Device: ") + Device.get().phone + ", " + Device.get().chip + (n.isEmpty() ? "" : "\n\n" + L.s("Mi változott:", "What changed:") + "\n" + n))
            .setPositiveButton(L.s("Megnyitom a frissítést", "Open the update"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { tab(3); } })
            .setNegativeButton(L.s("Később", "Later"), null)
            .setNeutralButton(L.s("Kihagyom", "Skip"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { prefs().edit().putString("updSkip", r.version).apply(); upd.clearRelease(); } }).show();
    }
    @Override protected void onNewIntent(Intent i) {
        super.onNewIntent(i);
        setIntent(i);
        if (i.getBooleanExtra("update", false)) { prefs().edit().putLong("updLast", 0).apply(); tab(3); }
    }

    /** Legelső képernyő: nyelv. Szándékosan mindkét nyelven szól. */
    private void chooseLang() {
        LinearLayout k = col();
        k.setFitsSystemWindows(true);
        k.setBackground(Theme.background());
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

    private void openWizard() { wizard = new Wizard(this, ctl); wizard.view.setBackground(Theme.background()); setContentView(wizard.view); }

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
        else if (wizard == null && drawer.isOpen()) drawer.close();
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

        root.addView(label(L.s("Megjelenés", "Appearance")));
        root.addView(text(L.s("Válassz kiemelőszínt az appnak.", "Pick an accent color for the app."), 14, 0xFFD5D8DF, false));
        swatches(card(root));
        root.addView(text(L.s("Válassz témát az appnak.", "Pick a theme for the app."), 14, 0xFFD5D8DF, false), wide());
        LinearLayout r = row(card(root));
        final Coins coins = CoinStore.of(prefs());
        for (int i = 0; i < 2; i++) {
            final boolean g = i == 0;
            final boolean lock = g && !coins.grayOwned();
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
            final boolean lock = !coins.colorOwned(i);
            LinearLayout cell = col();
            cell.setGravity(Gravity.CENTER);
            Button b = button(lock ? "🔒" : Theme.color == i ? "✓" : "");
            b.setTextColor(0xFF101014);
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
        TextView proLbl = text(L.s("Pro-témák", "Pro themes") + (Theme.proOn ? "" : "  🔒"), 12, GRAY, false);
        parent.addView(proLbl, wide());
        LinearLayout proRow = row(parent);
        for (int i = 0; i < Theme.PRO_BRIGHT.length; i++) {
            final int c = i;
            final boolean locked = !Theme.proOn;
            LinearLayout cell = col();
            cell.setGravity(Gravity.CENTER);
            Button b = button(locked ? "🔒" : Theme.proColor == i ? "✓" : "");
            b.setTextColor(0xFF101014);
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
        if (!Theme.proOn || i == Theme.proColor) return;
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
        if (!CoinStore.of(prefs()).lookOwned(color, gray)) return;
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
    private void openUpdateWindow() {
        if (updWin != null) return;
        FrameLayout win = new FrameLayout(this);
        win.setBackground(Theme.background());
        LinearLayout wrap = col();
        LinearLayout top = new LinearLayout(this);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        top.setPadding(px(10), px(12), px(14), px(6));
        Button back = button(L.s("‹ Vissza", "‹ Back"));
        back.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { closeUpdateWindow(); } });
        top.addView(back);
        top.addView(text(L.s("Frissítés", "Update"), 20, WHITE, true), new LinearLayout.LayoutParams(0, -2, 1));
        wrap.addView(top, new LinearLayout.LayoutParams(-1, -2));
        ViewGroup old = (ViewGroup) upd.view.getParent();
        if (old != null) old.removeView(upd.view);
        wrap.addView(upd.view, new LinearLayout.LayoutParams(-1, 0, 1));
        win.addView(wrap, new FrameLayout.LayoutParams(-1, -1));
        addContentView(win, new FrameLayout.LayoutParams(-1, -1));
        updWin = win;
        upd.refresh();
    }

    private void closeUpdateWindow() {
        if (updWin == null) return;
        ViewGroup p = (ViewGroup) updWin.getParent();
        if (p != null) p.removeView(updWin);
        updWin = null;
    }

    private void tab(int t) {
        if (t == 3) { openUpdateWindow(); return; } // a Frissítés fül külön ablakot nyit, a fülváltás nem történik meg
        openTab = t;
        if (t != 1) stress.stop(L.s("Leállítva: elhagytad a fület", "Stopped: you left the tab"));
        page1.setVisibility(t == 0 ? View.VISIBLE : View.GONE);
        stress.view.setVisibility(t == 1 ? View.VISIBLE : View.GONE);
        page3.setVisibility(t == 2 ? View.VISIBLE : View.GONE);
        head.setVisibility(t == 2 || t == 3 ? View.GONE : View.VISIBLE);
        for (int i = 0; i < nav.length; i++) paintNav(nav[i], i == t);
        mainView.scrollTo(0, 0);
    }

    /** A Frissítés fül címkéje jelzi, ha van új kiadás. */
    void updateBadge(boolean on) {
        if (nav[3] != null) nav[3].setText(on ? L.s("Frissítés •", "Update •") : L.s("Frissítés", "Update"));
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

    @Override protected void onResume() { super.onResume(); if (refused) return; ctl.attach(this); refresh(); if (pendingUpdate && wizard == null && ctl.seenIntro() && ctl.hasAccess()) { pendingUpdate = false; openUpdateWindow(); } checkUpdate(false); UpdateJob.sync(this); Account.sync(this, ctl, false); showGroupOnce(); }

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
        cards.addView(text(L.s("Magonként", "Per core"), 15, WHITE, true));
        for (final Engine.Core k : ks) {
            final CoreCard c = new CoreCard();
            LinearLayout box = card(cards);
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
        cards.removeAllViews();
        views.clear();
        if (ds.isEmpty()) cards.addView(text(ctl.engine.canWrite() ? L.s("Nem találtam olvasható CPU/GPU-felületet a kernelben.", "No readable CPU/GPU interface found in the kernel.") : L.s("🔒 A CPU és a GPU adataihoz root szükséges", "🔒 CPU and GPU data require root"), 15, RED, false));
        for (final Engine.Domain d : ds) {
            final Card c = new Card();
            LinearLayout k = card(cards);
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
