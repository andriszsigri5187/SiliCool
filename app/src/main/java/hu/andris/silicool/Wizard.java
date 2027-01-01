package hu.andris.silicool;

import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.widget.*;

/** Első indítás: üdvözlés, önellenőrzés, rövid bemutató. Később a Vezérlés fül aljáról is megnyitható. */
final class Wizard {
    private static final int RED = 0xFFFF3B3B, GRAY = 0xFFA4A9B4, WHITE = 0xFFFFFFFF, GREEN = 0xFF4CD07D, YELLOW = 0xFFFFC04D;
    private static final int CHECK = 2;
    /** Az oldalak ikonjai: ugyanazok, mint a 4.200-as menüsorokon. */
    private static final int[] ICONS = {R.drawable.i4_home, R.drawable.i4_modules, R.drawable.i4_shield, R.drawable.i4_gauge, R.drawable.i4_cpu, R.drawable.i4_thermal, R.drawable.i4_tools};
    private final String[][] PAGES = {
        {L.s("Szia! 👋", "Hi! 👋"), L.s3("Ezzel az appal beállíthatod, mennyire pörögjön a telefonod chipje.\n\nVálaszd ki, hogyan férjen hozzá a telefonhoz:\n\n•  Root: minden funkció megy (Magisk vagy KernelSU kell hozzá)\n•  Shizuku: root nélkül is megy, de órajelet nem tud állítani. Amihez kevés, oda kiírom: Root szükséges\n\nUtána gyorsan megnézem, mi működik. Az csak olvas, semmit nem állít át.", "This app lets you set how hard your phone's chip works.\n\nChoose how it should access the phone:\n\n•  Root: every feature works (needs Magisk or KernelSU)\n•  Shizuku: works without root, but cannot change clocks. Anything it cannot do is marked Root required\n\nThen I will quickly check what works. That only reads, it changes nothing.", "Con esta app puedes ajustar lo fuerte que trabaja el chip de tu teléfono.\n\nElige cómo accede a tu teléfono:\n\n•  Root: funciona todo (hace falta Magisk o KernelSU)\n•  Shizuku: funciona sin root, pero no puede cambiar la frecuencia. Donde haga falta, lo indicaré: Se necesita root\n\nDespués reviso rápidamente qué funciona. Solo lee; no cambia nada.")},
        {L.s3("Így találod meg", "Where to find things", "Dónde encontrar las cosas"), L.s3("Alul hét fül van:\n\n•  Kezdőlap: összkép és gyorsgombok\n•  Chip: CPU és GPU órajel, magok, profilok\n•  Gaming: játékok és a Turbo\n•  Statisztika: élő adatok, grafikonok, napló és a Terhelésteszt\n•  Modulok: Magisk és KernelSU modulok\n•  Frissítés: új verziók és csatornák\n•  Profil: fiók, eszközök, mentés\n\nA beállítások a jobb felső fogaskerékben vannak. A vissza gomb egy lépést visz vissza.", "Seven tabs are at the bottom:\n\n•  Home: overview and quick actions\n•  Chip: CPU and GPU clocks, cores, profiles\n•  Gaming: games and Turbo\n•  Statistics: live data, charts, log and the stress test\n•  Modules: Magisk and KernelSU modules\n•  Update: new versions and channels\n•  Profile: account, tools, backup\n\nSettings is the gear at the top right. Back goes one step back.", "Hay siete pestañas abajo:\n\n•  Inicio: resumen y accesos rápidos\n•  Chip: frecuencias de CPU y GPU, núcleos, perfiles\n•  Gaming: juegos y Turbo\n•  Estadísticas: datos en vivo, gráficos, registro y la prueba de carga\n•  Módulos: módulos de Magisk y KernelSU\n•  Actualización: versiones nuevas y canales\n•  Perfil: cuenta, herramientas, copia de seguridad\n\nLos ajustes están en el engranaje arriba a la derecha. Atrás vuelve un paso.")},
        {L.s("Ellenőrzés", "Check"), ""},
        {L.s("Automata mód", "Auto mode"), L.s("Root szükséges hozzá.\n\nA legegyszerűbb: bekapcsolod, és magától vált.\n\n•  Napi: böngésző, TikTok, chat, hűvösen\n•  Játék: ha elindul egy kiválasztott játék\n•  Töltő: ha töltőn van és ki van kapcsolva a kijelző\n\nA játékokat a „Játékok kiválasztása” gombnál pipálod be, a „Játékok erőssége” gombnál pedig egyenként állítod: Hűvös, Közepes vagy Erős.", "Requires root.\n\nThe easiest way: turn it on and it switches by itself.\n\n•  Daily: browsing, TikTok, chat, kept cool\n•  Game: when a selected game starts\n•  Charging: when plugged in with the screen off\n\nTick your games under “Select games”, then set each one under “Strength per game”: Cool, Medium or Strong.")},
        {L.s("Kártyák és csúszkák", "Cards and sliders"), L.s("Az állításhoz root szükséges, Shizukuval csak nézni tudod.\n\nMinden magcsoportnak és a GPU-nak saját kártyája van.\n\n•  „Most ez él”: ami tényleg be van írva\n•  „Erre állítom”: amit te húzol be\n•  Bal pötty: minimum, jobb pötty: maximum\n\nA húzás után nyomj rá az Alkalmaz gombra, addig nem történik semmi.", "Changing values requires root, with Shizuku you can only look.\n\nEach core group and the GPU has its own card.\n\n•  “Active now”: what is really in effect\n•  “New setting”: what you drag it to\n•  Left dot: minimum, right dot: maximum\n\nPress Apply after dragging. Nothing happens until then.")},
        {L.s("Terhelésteszt", "Stress test"), L.s3("A Statisztika fül tetején a „Terhelésteszt indítása” kártya, vagy a Kezdőlap „Terhelésteszt” csempéje.\n\nKét profilt a pontszámmal hasonlíts össze, ugyanazzal a terheléssel és idővel.\n\n✓ bizonyítottan tartja a korlátot\n? nem lehetett igazolni\n⚠ a rendszer túllépte", "On top of the Statistics tab, the “Start stress test” card, or the “Stress test” tile on Home.\n\nCompare two profiles by score, with the same load and duration.\n\n✓ proven to keep the limit\n? could not be verified\n⚠ the system exceeded it", "Arriba de la pestaña Estadísticas está la tarjeta “Iniciar prueba de carga”, o la casilla “Prueba de carga” en Inicio.\n\nCompara dos perfiles por su puntuación, con la misma carga y tiempo.\n\n✓ demostrado que mantiene el límite\n? no se pudo verificar\n⚠ el sistema lo superó")},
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
        header(p);
        LinearLayout k = newCard();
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

    /** Fejléc: logó, név, lépésszám, alatta a lépéssáv és a cím az ikonnal. */
    private void header(int p) {
        LinearLayout top = new LinearLayout(a);
        top.setGravity(Gravity.CENTER_VERTICAL);
        ImageView logo = new ImageView(a);
        logo.setImageResource(R.mipmap.ic_launcher);
        top.addView(logo, new LinearLayout.LayoutParams(a.px(36), a.px(36)));
        TextView name = a.text("SiliCool", 15, WHITE, true);
        name.setPadding(a.px(10), 0, 0, 0);
        top.addView(name, new LinearLayout.LayoutParams(0, -2, 1));
        TextView step = a.text((p + 1) + " / " + PAGES.length, 12, Theme.accent(), true);
        step.setPadding(a.px(12), a.px(6), a.px(12), a.px(6));
        GradientDrawable pill = new GradientDrawable();
        pill.setCornerRadius(a.px(16));
        pill.setStroke(a.px(1), Theme.accent());
        step.setBackground(pill);
        top.addView(step);
        box.addView(top, a.wide());

        LinearLayout bar = new LinearLayout(a);
        for (int i = 0; i < PAGES.length; i++) {
            View seg = new View(a);
            GradientDrawable g = new GradientDrawable();
            g.setCornerRadius(a.px(3));
            g.setColor(i <= p ? Theme.accent() : 0x33FFFFFF);
            seg.setBackground(g);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, a.px(5), 1);
            lp.setMargins(a.px(2), 0, a.px(2), 0);
            bar.addView(seg, lp);
        }
        LinearLayout.LayoutParams bp = a.wide();
        bp.topMargin = a.px(14);
        box.addView(bar, bp);

        LinearLayout tr = new LinearLayout(a);
        tr.setGravity(Gravity.CENTER_VERTICAL);
        tr.addView(Ui4.badge(a, ICONS[p], 52), new LinearLayout.LayoutParams(a.px(52), a.px(52)));
        TextView title = a.text(PAGES[p][0], 26, WHITE, true);
        title.setPadding(a.px(14), 0, 0, 0);
        tr.addView(title, new LinearLayout.LayoutParams(0, -2, 1));
        LinearLayout.LayoutParams tp = a.wide();
        tp.topMargin = a.px(20);
        box.addView(tr, tp);
    }

    /** Kártya az Újdonságok és a Profil kinézetével: sötét üveglap, piros keret. */
    private LinearLayout newCard() {
        LinearLayout c = a.col();
        c.setPadding(a.px(16), a.px(16), a.px(16), a.px(16));
        Ui4.frame(a, c, false);
        LinearLayout.LayoutParams p = a.wide();
        p.topMargin = a.px(14);
        box.addView(c, p);
        return c;
    }

    /** Gomb: a fő gomb a témaszínnel telt, a többi sötét keret. */
    private void style(Button b, boolean main) {
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TL_BR, main
                ? new int[]{(Theme.solid() & 0x00FFFFFF) | 0xB3000000, (Theme.solid() & 0x00FFFFFF) | 0x40000000}
                : new int[]{0xF01A0606, 0xF0080303});
        g.setCornerRadius(a.px(16));
        g.setStroke(a.px(1), (Theme.accent() & 0x00FFFFFF) | (main ? 0xFF000000 : 0x55000000));
        b.setBackground(g);
        b.setTextColor(WHITE);
        b.setTextSize(15);
        b.setTypeface(main ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
        b.setMinHeight(a.px(52));
    }

    private void add(String s, boolean main, final Runnable r) {
        Button b = a.button(s);
        style(b, main);
        b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { r.run(); } });
        box.addView(b, a.wide());
    }

    /** Telefon és chip felismerése az első lépésnél, a gombok előtt. Csak olvas. */
    private void deviceCard() {
        Device d = Device.get();
        LinearLayout c = newCard();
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
                style(s, false);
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
        if (results != null && ctl.hasAccess() && !ctl.shizuku) moduleCard(k);
        Button b = a.button(L.s("Ellenőrzés újra", "Check again"));
        style(b, false);
        b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { check(); } });
        k.addView(b, a.wide());
    }

    /** Root mellett a SiliCool rendszeralkalmazás-modulja. Az első indításnál, a root-ellenőrzés után ajánljuk. */
    private void moduleCard(final LinearLayout k) {
        k.addView(a.text(L.s3("Rendszeralkalmazás", "System app", "Aplicación del sistema"), 16, WHITE, true));
        k.addView(a.text(L.s3("Root mellett a SiliCool a rendszerpartícióba kerülhet Magisk-modulként. A modul nem írja a /system-et, a Magisk csatolja. Eltávolítás: töröld a modult a rootkezelőben.", "With root, SiliCool can move into the system partition as a Magisk module. The module does not write /system; Magisk mounts it. To remove it, delete the module in your root manager.", "Con root, SiliCool puede pasar a la partición del sistema como módulo de Magisk. El módulo no escribe en /system; Magisk lo monta. Para quitarlo, borra el módulo en tu gestor de root."), 14, GRAY, false));
        if (SystemModule.isSystem(a)) {
            k.addView(a.text(L.s3("Már rendszeralkalmazásként fut.", "Already running as a system app.", "Ya funciona como aplicación del sistema."), 14, GREEN, true));
            return;
        }
        final TextView st = a.text("", 14, GRAY, false);
        final Button b = a.button(L.s3("Modul telepítése", "Install module", "Instalar módulo"));
        style(b, true);
        b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            new android.app.AlertDialog.Builder(a)
                .setTitle(L.s3("Rendszeralkalmazás telepítése?", "Install as a system app?", "¿Instalar como aplicación del sistema?"))
                .setMessage(L.s3("A SiliCool egy Magisk-modult kap, amit a rootkezelő telepít. A modul a rendszer-alkalmazások közé teszi az appot, a /system-et nem írja át. Telepítés után újra kell indítani a telefont. Eltávolítás: töröld a modult a rootkezelőben.", "SiliCool gets a Magisk module that your root manager installs. It places the app among the system apps and does not rewrite /system. A restart is needed after installing. To remove it, delete the module in your root manager.", "SiliCool recibe un módulo de Magisk que instala tu gestor de root. Coloca la app entre las aplicaciones del sistema y no reescribe /system. Hace falta reiniciar tras instalarlo. Para quitarlo, borra el módulo en tu gestor de root."))
                .setNegativeButton(L.s3("Mégse", "Cancel", "Cancelar"), null)
                .setPositiveButton(L.s3("Telepítés", "Install", "Instalar"), new android.content.DialogInterface.OnClickListener() { @Override public void onClick(android.content.DialogInterface d, int w) { startModule(b, st); } })
                .show();
        } });
        k.addView(st);
        k.addView(b, a.wide());
    }

    /** A telepítés indítása a megerősítés után. */
    private void startModule(final Button b, final TextView st) {
            b.setEnabled(false);
            st.setTextColor(GRAY);
            st.setText(L.s3("Telepítés… ne zárd be", "Installing… do not close", "Instalando… no cierres la app"));
            SystemModule.install(a, new SystemModule.Result() { @Override public void done(boolean ok, String msg) {
                b.setEnabled(true);
                st.setTextColor(ok ? GREEN : RED);
                String head = ok ? L.s3("Telepítve. Indítsd újra a telefont.", "Installed. Restart the phone.", "Instalado. Reinicia el teléfono.") : L.s3("Nem sikerült a telepítés", "Installation failed", "No se pudo instalar");
                st.setText(msg.isEmpty() ? head : head + "\n" + msg);
            } });
    }

    /** Eredmény vagy hiba érkezett. */
    void update(String lines) {
        if (lines != null) results = lines.split("\n");
        else if (!checking || ctl.error == null || ctl.connecting) return;
        checking = false;
        if (page == CHECK) show(CHECK);
    }
}
