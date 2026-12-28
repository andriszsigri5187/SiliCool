package hu.andris.silicool;

import java.util.*;
import java.util.regex.*;

/** Játékfigyelés: belépéskor Gaming-korlátok + uclamp + takarítás, kilépéskor az előző állapot. */
final class Turbo {
    static final int BOOST = 50, MAX_RETRY = 5;
    static final Pattern PKG = Pattern.compile("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+");
    private static final Pattern FG = Pattern.compile("\\su\\d+ ([A-Za-z0-9_.]+)/");
    private static final Pattern VAL = Pattern.compile("\\d{1,3}(\\.\\d{1,2})?|max");

    private final Engine e;
    private final String file;
    volatile boolean enabled, active, autoRest, resting;
    private Map<String, Engine.Limit> restBase;
    boolean boost = true, autoClean;
    Set<String> games = new HashSet<String>(), kill = new HashSet<String>();
    /** A takarítás ezeket sosem állítja le: a kezdőképernyőt és a rendszerappokat. */
    Set<String> protectedApps = new HashSet<String>();
    /** Játékonként: Engine.REST = Hűvös, MEDIUM = Közepes, GAMING = Erős. */
    Map<String, Integer> modes = new HashMap<String, Integer>();
    private String current = "";
    volatile int mode = Engine.MEDIUM;

    /** A most futó, listázott játék csomagneve; üres, ha nincs. */
    String game() { return active ? current : ""; }
    int modeOf(String pkg) {
        Integer m = modes.get(pkg);
        if (m != null) return m;
        return pkg.equals("com.roblox.client") ? Engine.REST : Engine.MEDIUM;
    }

    volatile String status = "", boostStatus = "";
    String original;                    // az uclamp gyári értéke, amíg mi felülírjuk
    private Map<String, Engine.Limit> base;
    private boolean limitsOn;
    private int misses, fails;

    Turbo(Engine e) { this.e = e; file = e.root + "/dev/cpuctl/top-app/cpu.uclamp.min"; }

    static String parseForeground(List<String> lines) {
        for (String l : lines) { Matcher m = FG.matcher(l); if (m.find()) return m.group(1); }
        return "";
    }

    String foreground() throws RootShell.ShellException {
        // </dev/null: különben a parancs elnyelné a shell bemenetét
        return parseForeground(e.sh.run("dumpsys activity activities </dev/null | grep -m1 -E 'topResumedActivity=|ResumedActivity:'"));
    }

    boolean watching() { return enabled || autoRest || active || resting; }

    /** Teljes kör: letéve + töltőn = pihenő profil, különben játékfigyelés. */
    void poll(String fg, boolean screenOn, boolean plugged) throws RootShell.ShellException {
        boolean rest = autoRest && !screenOn && plugged;
        if (rest && !resting) {
            if (active) leave();
            restBase = e.desired;
            resting = e.apply(e.profile(Engine.REST)) == null;
        } else if (!rest && resting) endRest();
        if (!resting) poll(fg);
    }

    private boolean wasOff;
    /**
     * Igaz, ha Automata mellett a kézzel választott Töltő profilról vissza kell térni a Napira: a kijelző azóta
     * kikapcsolt, és most újra használják a telefont. Enélkül a Töltő ragadna be alapnak.
     */
    boolean backToDaily(boolean screenOn, int profile) {
        if (!screenOn) { wasOff = true; return false; }
        boolean woke = wasOff;
        wasOff = false;
        return woke && autoRest && profile == Engine.REST;
    }
    void picked() { wasOff = false; }

    void endRest() throws RootShell.ShellException {
        if (!resting) return;
        resting = false;
        if (restBase == null) e.restore(); else e.resume(restBase);
        restBase = null;
    }

    void poll(String fg) throws RootShell.ShellException {
        if (!enabled) { if (active) leave(); return; }
        if (games.contains(fg)) {
            misses = 0;
            if (!active) {
                base = e.desired;
                active = true;
                limitsOn = false;
                fails = 0;
                if (autoClean) clean(fg);
            }
            if (!e.canWrite()) { status = L.s("Játék fut. Órajelet csak roottal tudok állítani", "A game is running. Clocks can only be changed with root") + (autoClean ? L.s(", a háttértakarítás lefutott", ", background cleanup is done") : ""); return; }
            if (!fg.equals(current) || mode != modeOf(fg)) { current = fg; mode = modeOf(fg); limitsOn = false; }
            if (!limitsOn) limitsOn = e.apply(e.profile(mode)) == null;
            boolean cool = limitsOn && !e.throttled;
            setBoost(boost && cool && mode == Engine.GAMING); // hűvös és közepes módban nem hajtjuk feljebb
            status = cool ? L.s("Turbó aktív", "Turbo active") : L.s("Játék fut, de túl meleg a chip vagy nincs hőadat – várok", "A game is running, but the chip is too hot or there is no temperature data. Waiting");
        } else if (active && ++misses >= 2) leave(); // egy pillanatnyi váltás még nem kilépés
        if (!active) status = games.isEmpty() ? L.s("Válassz legalább egy játékot", "Select at least one game") : L.s("Figyelek, játékra várok", "Watching, waiting for a game");
    }

    /** Terhelés-alapú automatikus profil. Játék nélkül, a kijelző bekapcsolt állapotában működik. */
    boolean loadOn;
    final AutoLoad auto = new AutoLoad();
    private boolean loadSet, loadHad;
    private int loadMode = -1;
    /** Kézi profil után igaz: az automatika szünetel, amíg a kapcsolót újra be nem kapcsolják. */
    volatile boolean loadHold;
    private Map<String, Engine.Limit> loadBase;
    volatile String loadStatus = "";

    void pollLoad(boolean screenOn) throws RootShell.ShellException {
        if (!loadOn || loadHold || active || resting || !screenOn || !e.ready) { loadSet = false; return; }
        int load = -1;
        for (Engine.Domain d : e.domains) if (!d.gpu) load = Math.max(load, d.usage);
        boolean hot = e.throttled || e.hottest() >= e.threshold;
        int want = auto.step(load, hot, System.currentTimeMillis());
        if (!e.canWrite()) { loadStatus = L.s("A magokat csak roottal tudom állítani", "Clocks need root to change"); return; }
        if (!loadSet || want != loadMode) {
            if (!loadHad) { loadBase = e.desired; loadHad = true; }
            loadMode = want;
            loadSet = e.apply(e.profile(want)) == null;
        }
        loadStatus = (want == Engine.MEDIUM ? L.s("Automatikus: Közepes", "Auto: Medium") : L.s("Automatikus: Hűvös", "Auto: Cool")) + (load >= 0 ? " · " + load + "%" : "");
    }

    /** Kézi profilválasztáskor az automatika félreáll; a kézzel választott beállítás marad. */
    void holdLoad() {
        if (!loadOn) return;
        loadHold = true;
        loadSet = false;
        loadHad = false;
        loadBase = null;
        loadMode = -1;
        auto.reset();
        loadStatus = L.s("Kézi profil él, az automatika szünetel", "Manual profile is active, auto is paused");
    }

    /** Kikapcsoláskor visszaáll az előző beállítás. */
    void stopLoad() throws RootShell.ShellException {
        auto.reset();
        loadSet = false;
        loadMode = -1;
        if (loadHad) {
            if (e.canWrite()) { if (loadBase == null) e.restore(); else e.resume(loadBase); }
            loadHad = false;
            loadBase = null;
        }
        loadStatus = "";
    }

    void leave() throws RootShell.ShellException {
        setBoost(false);
        if (active) { if (base == null) e.restore(); else e.resume(base); }
        active = limitsOn = false;
        base = null;
        current = "";
        misses = 0;
        status = "";
    }

    void setBoost(boolean on) throws RootShell.ShellException {
        if (!e.canWrite()) { boostStatus = ""; return; }
        if (!on) {
            if (original != null) { e.sh.run("echo " + original + " > " + file); original = null; }
            boostStatus = "";
            return;
        }
        String now = read();
        if (!VAL.matcher(now).matches()) { boostStatus = L.s("Játék-elsőbbség: a kernel nem támogatja", "Game priority: not supported by the kernel"); return; }
        if (original == null) original = now;
        if (pct(now) >= BOOST) { fails = 0; boostStatus = L.s("Játék-elsőbbség: ✓ él", "Game priority: ✓ active"); return; }
        if (fails >= MAX_RETRY) { boostStatus = L.s("Játék-elsőbbség: ✗ a rendszer visszaírja", "Game priority: ✗ the system reverts it"); return; }
        fails++;
        e.sh.run("echo " + BOOST + " > " + file);
        boostStatus = pct(read()) >= BOOST ? L.s("Játék-elsőbbség: ✓ él", "Game priority: ✓ active") : L.s("Játék-elsőbbség: ✗ nem maradt meg", "Game priority: ✗ did not stick");
    }

    boolean supported() throws RootShell.ShellException { return VAL.matcher(read()).matches(); }

    /** Összeomlás után: a korábban elmentett gyári érték visszaírása. */
    void recover(String saved) throws RootShell.ShellException {
        if (saved != null && VAL.matcher(saved).matches()) e.sh.run("echo " + saved + " > " + file);
    }

    /** Igaz, ha a takarítás kihagyja a csomagot: a most nyitott app, a játék, a védett app vagy hibás név. */
    static boolean skipClean(String p, String keep, Set<String> games, Set<String> protectedApps) {
        return p.equals(keep) || games.contains(p) || protectedApps.contains(p) || !PKG.matcher(p).matches();
    }

    int clean(String keep) throws RootShell.ShellException {
        int n = 0;
        for (String p : kill) {
            if (skipClean(p, keep, games, protectedApps)) continue;
            e.sh.run("am force-stop " + p + " </dev/null");
            n++;
        }
        return n;
    }

    private String read() throws RootShell.ShellException {
        List<String> l = e.sh.run("cat " + file + " </dev/null");
        return l.isEmpty() ? "" : l.get(0).trim();
    }
    private static float pct(String s) {
        if (s.equals("max")) return 100;
        try { return Float.parseFloat(s); } catch (NumberFormatException x) { return -1; }
    }
}
