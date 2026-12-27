package hu.andris.silicool;

import android.view.View;
import android.widget.*;

/** Első indítás: üdvözlés, önellenőrzés, rövid bemutató. Később a Vezérlés fül aljáról is megnyitható. */
final class Wizard {
    private static final int RED = 0xFFFF3B3B, GRAY = 0xFFA4A9B4, WHITE = 0xFFFFFFFF, GREEN = 0xFF4CD07D, YELLOW = 0xFFFFC04D;
    private static final int CHECK = 1;
    private final String[][] PAGES = {
        {L.s("Szia! 👋", "Hi! 👋"), L.s3("Ezzel az appal beállíthatod, mennyire pörögjön a telefonod chipje.\n\nVálaszd ki, hogyan férjen hozzá a telefonhoz:\n\n•  Root: minden funkció megy (Magisk vagy KernelSU kell hozzá)\n•  Shizuku: root nélkül is megy, de órajelet nem tud állítani. Amihez kevés, oda kiírom: Root szükséges\n\nUtána gyorsan megnézem, mi működik. Az csak olvas, semmit nem állít át.", "This app lets you set how hard your phone's chip works.\n\nChoose how it should access the phone:\n\n•  Root: every feature works (needs Magisk or KernelSU)\n•  Shizuku: works without root, but cannot change clocks. Anything it cannot do is marked Root required\n\nThen I will quickly check what works. That only reads, it changes nothing.", "Con esta app puedes ajustar lo fuerte que trabaja el chip de tu teléfono.\n\nElige cómo accede a tu teléfono:\n\n•  Root: funciona todo (hace falta Magisk o KernelSU)\n•  Shizuku: funciona sin root, pero no puede cambiar la frecuencia. Donde haga falta, lo indicaré: Se necesita root\n\nDespués reviso rápidamente qué funciona. Solo lee; no cambia nada.")},
        {L.s("Ellenőrzés", "Check"), ""},
        {L.s("Automata mód", "Auto mode"), L.s("Root szükséges hozzá.\n\nA legegyszerűbb: bekapcsolod, és magától vált.\n\n•  Napi: böngésző, TikTok, chat, hűvösen\n•  Játék: ha elindul egy kiválasztott játék\n•  Töltő: ha töltőn van és ki van kapcsolva a kijelző\n\nA játékokat a „Játékok kiválasztása” gombnál pipálod be, a „Játékok erőssége” gombnál pedig egyenként állítod: Hűvös, Közepes vagy Erős.", "Requires root.\n\nThe easiest way: turn it on and it switches by itself.\n\n•  Daily: browsing, TikTok, chat, kept cool\n•  Game: when a selected game starts\n•  Charging: when plugged in with the screen off\n\nTick your games under “Select games”, then set each one under “Strength per game”: Cool, Medium or Strong.")},
        {L.s("Kártyák és csúszkák", "Cards and sliders"), L.s("Az állításhoz root szükséges, Shizukuval csak nézni tudod.\n\nMinden magcsoportnak és a GPU-nak saját kártyája van.\n\n•  „Most ez él”: ami tényleg be van írva\n•  „Erre állítom”: amit te húzol be\n•  Bal pötty: minimum, jobb pötty: maximum\n\nA húzás után nyomj rá az Alkalmaz gombra, addig nem történik semmi.", "Changing values requires root, with Shizuku you can only look.\n\nEach core group and the GPU has its own card.\n\n•  “Active now”: what is really in effect\n•  “New setting”: what you drag it to\n•  Left dot: minimum, right dot: maximum\n\nPress Apply after dragging. Nothing happens until then.")},
        {L.s("Terhelésteszt", "Stress test"), L.s("A másik fülön megizzaszthatod a chipet, és élőben látod a hőfokot és a sebességet.\n\nKét profilt a pontszámmal hasonlíts össze, ugyanazzal a terheléssel és idővel.\n\n✓ bizonyítottan tartja a korlátot\n? nem lehetett igazolni\n⚠ a rendszer túllépte", "On the other tab you can push the chip hard and watch temperature and speed live.\n\nCompare two profiles by score, with the same load and duration.\n\n✓ proven to keep the limit\n? could not be verified\n⚠ the system exceeded it")},
        {L.s("Ha valami nem jó", "If something goes wrong"), L.s("•  „Gyári visszaállítás”: egy gombbal minden vissza\n•  Újraindítás: a korlátok törlődnek. Ha az Automata be volt kapcsolva, kb. fél perc múlva magától folytatja, ezért előtte kapcsold ki, ha nem kell\n•  A gyári hővédelem mindig megy, az app nem nyúl hozzá\n•  A gyári maximum fölé nem enged\n\nEgyszerre csak egy teljesítményállító appot vagy modult használj.", "•  “Restore stock”: resets the clocks with one tap\n•  Reboot: the clock limits are cleared. If Auto mode was on, it resumes by itself after about 30 seconds, so turn it off first if you do not want it\n•  The built-in heat protection always works, the app never touches it\n•  You cannot go above the factory maximum\n\nUse only one performance app or module at a time.")},
    };

    final ScrollView view;
    private final MainActivity a;
    private final Controller ctl;
    private final LinearLayout box;
    private int page;
    private String[] results;
    private boolean checking;

    Wizard(MainActivity act, Controller c) {
        a = act; ctl = c;
        view = new ScrollView(a);
        view.setFitsSystemWindows(true);
        view.setFillViewport(true);
        box = a.col();
        box.setPadding(a.px(20), a.px(24), a.px(20), a.px(32));
        view.addView(box);
        show(0);
    }

    boolean back() {
        if (page == 0) return false;
        show(page - 1);
        return true;
    }

    private void show(int p) {
        page = p;
        box.removeAllViews();
        view.scrollTo(0, 0);
        box.addView(a.text((p + 1) + " / " + PAGES.length, 13, GRAY, false));
        box.addView(a.text(PAGES[p][0], 28, WHITE, true));
        LinearLayout k = a.card(box);
        if (p == CHECK) fillCheck(k);
        else k.addView(a.text(PAGES[p][1], 16, WHITE, false));
        if (p == 0) deviceCard();

        boolean last = p == PAGES.length - 1;
        if (p == 0) {
            add(L.s("Root – minden funkció", "Root: all features"), !ctl.hasAccess() || !ctl.shizuku, new Runnable() { @Override public void run() { ctl.setAccess(false); show(CHECK); check(); } });
            add(L.s("Shizuku – root nélkül, korlátozott", "Shizuku: no root, limited"), ctl.hasAccess() && ctl.shizuku, new Runnable() { @Override public void run() { ctl.setAccess(true); show(CHECK); check(); } });
        }
        else if (p == CHECK && results != null && ctl.engine.canWrite() && !ctl.turbo.autoRest) {
            add(L.s("Ajánlott beállítás erre a telefonra", "Recommended setup for this phone"), true, new Runnable() { @Override public void run() { ctl.setAuto(true); show(page + 1); } });
            add(L.s("Tovább beállítás nélkül", "Continue without setup"), false, new Runnable() { @Override public void run() { show(page + 1); } });
        } else if (!last) add(L.s("Tovább", "Next"), true, new Runnable() { @Override public void run() { show(page + 1); } });
        else {
            if (ctl.engine.ready && ctl.engine.canWrite() && !ctl.turbo.autoRest) add(L.s("Kész, Automata bekapcsolása", "Done, turn on Auto mode"), true, new Runnable() { @Override public void run() { a.closeWizard(); ctl.setAuto(true); } });
            add(ctl.turbo.autoRest ? L.s("Kész", "Done") : ctl.engine.canWrite() ? L.s("Kész, majd én beállítom", "Done, I will set it up myself") : L.s("Kész", "Done"), ctl.turbo.autoRest, new Runnable() { @Override public void run() { a.closeWizard(); } });
        }
        if (p > 0) add(L.s("Vissza", "Back"), false, new Runnable() { @Override public void run() { back(); } });
        if (!last && ctl.hasAccess()) add(L.s("Bemutató kihagyása", "Skip tutorial"), false, new Runnable() { @Override public void run() { a.closeWizard(); } });
    }

    private void add(String s, boolean main, final Runnable r) {
        Button b = a.button(s);
        a.paint(b, main);
        b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { r.run(); } });
        box.addView(b, a.wide());
    }

    /** Telefon és chip felismerése az első lépésnél, a gombok előtt. Csak olvas. */
    private void deviceCard() {
        Device d = Device.get();
        LinearLayout c = a.card(box);
        c.addView(a.text(L.s("Telefon ellenőrzése", "Phone check"), 17, WHITE, true));
        c.addView(a.text(d.phone, 16, WHITE, true));
        c.addView(a.text(L.s("Chip: ", "Chip: ") + d.chip + "  •  " + d.cores + L.s(" mag", " cores"), 14, GRAY, false));
        for (String s : d.clusters) c.addView(a.text(s, 14, GRAY, false));
        c.addView(a.text(d.cpufreq
                ? L.s("✓ Látom a chip órajel-tartományát. Az ajánlott beállítás ebből számolja a profilokat, így a chipedhez igazodik.", "✓ I can see your chip's clock range. The recommended setup builds its profiles from it, so it fits your chip.")
                : L.s("✗ Nem találok órajel-szabályzót, ezen az app nem tud órajelet állítani.", "✗ I cannot find a clock governor, this app cannot change clocks on this phone."),
            14, d.cpufreq ? GREEN : RED, true));
        c.addView(a.text(L.s("Ez a rész csak olvas, semmit nem állít át.", "This part only reads, it changes nothing."), 13, GRAY, false));
    }

    void startCheck() { check(); }

    private void check() {
        if (checking) return;
        checking = true;
        results = null;
        ctl.selfCheck();
        show(CHECK);
    }

    private void fillCheck(LinearLayout k) {
        if (checking) { k.addView(a.text(ctl.shizuku ? L.s("Nézem… ha a Shizuku engedélyt kér, fogadd el.", "Checking… accept the Shizuku permission request.") : L.s3("Nézem… ha felugrott a root-kérés (Magisk vagy KernelSU), engedélyezd.", "Checking… if the root prompt appears (Magisk or KernelSU), allow it.", "Lo miro… si aparece la petición de root (Magisk o KernelSU), permítela."), 16, WHITE, false)); return; }
        if (results == null) {
            k.addView(a.text(ctl.error != null ? (ctl.shizuku ? "✗ Shizuku" : "✗ Root") : L.s("Még nem futott le.", "Has not run yet."), 17, ctl.error != null ? RED : WHITE, true));
            if (ctl.error != null) k.addView(a.text(ctl.error, 14, GRAY, false));
            if (ctl.error != null && ctl.shizuku) {
                Button s = a.button(L.s("Shizuku megnyitása", "Open Shizuku"));
                s.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { a.openShizuku(); } });
                k.addView(s, a.wide());
            }
        } else for (String l : results) {
            int t = l.indexOf('\t');
            if (t < 0) continue;
            char m = l.charAt(0);
            k.addView(a.text(l.substring(0, t), 16, m == '✓' ? GREEN : m == '✗' ? RED : YELLOW, true));
            k.addView(a.text(l.substring(t + 1), 14, GRAY, false));
        }
        if (results != null && ctl.engine.canWrite() && !ctl.turbo.autoRest) k.addView(a.text(L.s("Az ajánlott beállítás bekapcsolja az Automatát a telefonod chipjéhez igazított profilokkal. Bármikor visszaállítható.", "The recommended setup turns on Auto mode with profiles matched to your chip. You can undo it any time."), 14, WHITE, false));
        Button b = a.button(L.s("Ellenőrzés újra", "Check again"));
        b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { check(); } });
        k.addView(b, a.wide());
    }

    /** Eredmény vagy hiba érkezett. */
    void update(String lines) {
        if (lines != null) results = lines.split("\n");
        else if (!checking || ctl.error == null || ctl.connecting) return;
        checking = false;
        if (page == CHECK) show(CHECK);
    }
}
