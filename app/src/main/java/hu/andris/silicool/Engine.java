package hu.andris.silicool;

import java.util.*;
import java.util.regex.Pattern;

/** Hardverfelismerés, olvasás, írás visszaolvasással, hővédelem. Nincs Android-függősége, így PC-n is tesztelhető. */
final class Engine {
    static final int ECO = 0, BALANCED = 1, GAMING = 2, CUSTOM = 3, DAILY = 4, REST = 5, MEDIUM = 6;
    static final int HYST = 8, MAX_RETRY = 5;
    /** Ennyi mag mindig fut; ennél kevesebbre nem lehet kikapcsolni egyet sem. */
    static final int MIN_ON = 4;

    static final class Domain {
        String id, title, path, minFile, maxFile, curFile, governor = "";
        boolean gpu;
        int[] cpus = new int[0];
        long[] freqs = new long[0];
        long div;
        // élő adatok
        long cur = -1, min = -1, max = -1;
        String source = "";          // honnan jön az órajel
        private long firstSeen = -1;
        boolean moved;               // változott-e már a mért órajel (élő adat bizonyítéka)
        int usage = -1;
        // vezérlés
        Limit target;
        int fails, over;
        boolean gaveUp;
        String status = "";

        boolean controllable() { return freqs.length > 1 && min >= 0 && max >= 0; }
        /** A mag ki van kapcsolva (eltűnik a policy-könyvtára), vagy nem olvasható: ilyenkor nem írunk bele. */
        boolean absent() { return !gpu && min < 0 && max < 0 && cur < 0; }
        long lo() { return freqs[0]; }
        long hi() { return freqs[freqs.length - 1]; }
        long mhz(long v) { return Math.round(v / (double) div); }
        /** A legkisebb választható maximum: 30% alá nem engedjük, hogy a telefon használható maradjon. */
        int maxFloorIndex() { return indexAtLeast(0.30); }
        int indexAtLeast(double part) {
            for (int i = 0; i < freqs.length; i++) if (freqs[i] >= hi() * part) return i;
            return freqs.length - 1;
        }
        int indexOf(long f) { return Arrays.binarySearch(freqs, f); }
    }
    static final class Limit {
        final long min, max;
        Limit(long min, long max) { this.min = min; this.max = max; }
    }
    /** Egy logikai mag. Ki- és bekapcsolható, ha van online kapcsolója és nem a 0-s (induló) mag. */
    static final class Core {
        final int cpu;
        final String path;
        final boolean switchable;
        boolean online = true;
        long cur = -1;   // kHz, csak ha a mag be van kapcsolva
        int usage = -1;  // %, csak ha be van kapcsolva és van statisztika
        Core(int cpu, String path, boolean switchable) { this.cpu = cpu; this.path = path; this.switchable = switchable; }
    }

    final RootShell sh;
    final String root; // tesztnél ál-sysfs mappa, élesben ""
    List<Domain> domains = new ArrayList<Domain>();
    List<Core> cores = new ArrayList<Core>();
    private final List<String> zones = new ArrayList<String>();
    private final Map<String, String> zoneType = new HashMap<String, String>();
    private final Map<Integer, long[]> lastStat = new HashMap<Integer, long[]>();
    float cpuTemp = Float.NaN, gpuTemp = Float.NaN; // legmelegebb valódi mag-, ill. GPU-szenzor
    float cpuAvg = Float.NaN, gpuLast = Float.NaN;
    private float guardTemp = Float.NaN;            // minden chipszenzor maximuma, a hővédelemhez
    volatile String sensors = "";
    String bootId = "";
    Map<String, Limit> desired; // null = gyári tartomány, nincs beavatkozás
    boolean throttled;
    int threshold = 80;
    boolean ready;

    /** 0 = erős, 1 = közepes, 2 = gyengébb chip. Ökölszabály a leggyorsabb mag gyári maximuma alapján. */
    int tier;
    String tierName() { String[] hu = {"erős", "közepes", "gyengébb"}, en = {"strong", "mid-range", "weaker"}, es = {"fuerte", "medio", "más débil"}; return (L.es ? es : L.en ? en : hu)[tier]; } //L
    /** Gyengébb chipet kevésbé fogunk vissza, hogy használható maradjon. */
    private double cap(double v) { return v + (1 - v) * (tier == 0 ? 0 : tier == 1 ? .35 : .70); }

    static String needRoot() { return L.s("Root szükséges ehhez", "This requires root"); } //L
    private boolean writable;
    /** Órajelet csak valódi root írhat; Shizukuval (ADB-jog) minden csak olvasható. */
    boolean canWrite() { return writable; }

    void reset() {
        ready = writable = throttled = false;
        desired = null;
        domains = new ArrayList<Domain>();
        cores = new ArrayList<Core>();
        zones.clear(); zoneType.clear(); lastStat.clear();
        cpuTemp = gpuTemp = cpuAvg = gpuLast = guardTemp = Float.NaN;
        sensors = "";
        sh.close();
    }

    Engine(RootShell sh, String root) { this.sh = sh; this.root = root; }

    private static final String READ = "cc_rd(){ v=; [ -r \"$1\" ] && read -r v < \"$1\"; }\n";
    private static final Pattern P_CPU = Pattern.compile("/sys/devices/system/cpu/cpufreq/policy\\d{1,2}");
    private static final Pattern P_GPU = Pattern.compile("/sys/class/devfreq/[A-Za-z0-9._:,-]*(mali|kgsl-3d)[A-Za-z0-9._:,-]*");
    private static final Pattern P_ZONE = Pattern.compile("/sys/class/thermal/thermal_zone\\d{1,3}");
    private static final Pattern P_CORE = Pattern.compile("/sys/devices/system/cpu/cpu\\d{1,3}");

    void discover() throws RootShell.ShellException {
        ready = false;
        String s = READ
            + "cc_rd " + root + "/proc/sys/kernel/random/boot_id; echo \"B|$v\"\n"
            + "for p in " + root + "/sys/devices/system/cpu/cpufreq/policy*; do [ -d \"$p\" ] || continue\n"
            + "cc_rd $p/related_cpus; a=$v; cc_rd $p/scaling_governor; g=$v; cc_rd $p/scaling_available_frequencies; f=$v\n"
            + "[ -z \"$f\" ] && [ -r $p/stats/time_in_state ] && while read -r x y; do f=\"$f $x\"; done < $p/stats/time_in_state\n"
            + "cc_rd $p/cpuinfo_min_freq; m=$v; cc_rd $p/cpuinfo_max_freq; echo \"P|$p|$a|$g|$f|$m|$v\"; done\n"
            + "for p in " + root + "/sys/class/devfreq/*mali* " + root + "/sys/class/devfreq/*kgsl-3d*; do [ -d \"$p\" ] || continue\n"
            + "cc_rd $p/governor; g=$v; cc_rd $p/available_frequencies; echo \"G|$p||$g|$v\"; done\n"
            + "for p in " + root + "/sys/devices/system/cpu/cpu[0-9]*; do [ -d \"$p\" ] || continue\n"
            + "cc_rd $p/online; w=0; [ -n \"$v\" ] && [ -w \"$p/online\" ] && w=1; echo \"A|${p##*/cpu}|$w|$p\"; done\n"
            + "for p in " + root + "/sys/class/thermal/thermal_zone*; do cc_rd $p/type; [ -n \"$v\" ] && echo \"Z|$p|$v\"; done";
        List<Domain> found = new ArrayList<Domain>();
        zones.clear(); zoneType.clear(); lastStat.clear();
        boolean haveGpu = false;
        TreeMap<Integer, Core> cpuMap = new TreeMap<Integer, Core>();
        for (String line : sh.run(s)) {
            String[] c = line.split("\\|", -1);
            if (c[0].equals("B") && c.length > 1) bootId = c[1].trim();
            else if (c[0].equals("Z") && c.length > 2 && ok(P_ZONE, c[1])) {
                String t = c[2].toLowerCase(Locale.ROOT);
                if (t.contains("gpu") || t.contains("cpu") || t.contains("soc")) { zones.add(c[1]); zoneType.put(c[1], t); }
            } else if (c[0].equals("A") && c.length > 3 && ok(P_CORE, c[3])) {
                int n = (int) num(c[1]);
                if (n >= 0) cpuMap.put(n, new Core(n, c[3], n != 0 && c[2].equals("1")));
            } else if ((c[0].equals("P") && c.length > 4 && ok(P_CPU, c[1]))
                    || (c[0].equals("G") && !haveGpu && c.length > 4 && ok(P_GPU, c[1]))) {
                Domain d = new Domain();
                d.path = c[1];
                d.gpu = c[0].equals("G");
                d.governor = c[3].trim();
                d.freqs = parseFreqs(c[4]);
                d.id = d.gpu ? "gpu" : d.path.substring(d.path.lastIndexOf('/') + 1);
                if (d.gpu) {
                    haveGpu = true;
                    d.title = "GPU"; d.div = 1000000;
                    d.minFile = "min_freq"; d.maxFile = "max_freq"; d.curFile = "cur_freq";
                } else {
                    if (d.freqs.length < 2 && c.length > 6) d.freqs = steps(num(c[5]), num(c[6]));
                    d.cpus = parseCpus(c[2]);
                    d.title = d.cpus.length == 0 ? "CPU" : d.cpus.length == 1 ? "CPU " + d.cpus[0]
                            : "CPU " + d.cpus[0] + "–" + d.cpus[d.cpus.length - 1];
                    d.div = 1000;
                    d.minFile = "scaling_min_freq"; d.maxFile = "scaling_max_freq"; d.curFile = "scaling_cur_freq";
                }
                found.add(d);
            }
        }
        cores = new ArrayList<Core>(cpuMap.values());
        long top = 0;
        for (Domain d : found) if (!d.gpu && d.freqs.length > 0) top = Math.max(top, d.mhz(d.hi()));
        tier = top == 0 || top >= 3000 ? 0 : top >= 2400 ? 1 : 2;
        writable = sh.uid == 0;
        if (!writable) for (Domain d : found) d.status = L.s("🔒 Root szükséges a módosításhoz", "🔒 Root required to change this");
        domains = found;
        ready = true;
        read();
    }

    private boolean ok(Pattern p, String path) {
        return path.startsWith(root) && p.matcher(path.substring(root.length())).matches();
    }

    void read() throws RootShell.ShellException {
        StringBuilder s = new StringBuilder(READ);
        for (int i = 0; i < domains.size(); i++) {
            Domain d = domains.get(i);
            s.append("cc_rd ").append(d.path).append('/').append(d.curFile).append("; a=$v; cc_rd ")
             .append(d.path).append('/').append(d.minFile).append("; b=$v; cc_rd ")
             .append(d.path).append('/').append(d.maxFile).append("; c=$v; v=; ").append(d.gpu ? "" : "cc_rd " + d.path + "/cpuinfo_cur_freq; ").append("echo \"D|").append(i).append("|$a|$b|$c|$v\"\n");
        }
        for (Core k : cores)
            s.append("cc_rd ").append(k.path).append("/online; o=$v; cc_rd ").append(k.path).append("/cpufreq/scaling_cur_freq; echo \"K|").append(k.cpu).append("|$o|$v\"\n");
        for (int i = 0; i < zones.size(); i++)
            s.append("cc_rd ").append(zones.get(i)).append("/temp; echo \"T|").append(i).append("|$v\"\n");
        s.append("while read -r a b; do case $a in cpu) ;; cpu*) echo \"C|$a|$b\";; *) break;; esac; done < ").append(root).append("/proc/stat\n");
        s.append("cc_rd ").append(root).append("/sys/kernel/ged/hal/gpu_utilization; [ -z \"$v\" ] && cc_rd ").append(root).append("/sys/class/kgsl/kgsl-3d0/gpu_busy_percentage; echo \"U|$v\"\ncc_rd ").append(root).append("/sys/kernel/ged/hal/current_freqency; echo \"F|$v\"");
        float ct = Float.NaN, gt = Float.NaN, soc = Float.NaN, all = Float.NaN, sum = 0;
        int cnt = 0;
        StringBuilder list = new StringBuilder();
        Map<Integer, long[]> stat = new HashMap<Integer, long[]>();
        int gpuUse = -1;
        String ged = "";
        for (String line : sh.run(s.toString())) {
            String[] c = line.split("\\|", -1);
            if (c[0].equals("D") && c.length > 4) {
                Domain d = domains.get(Integer.parseInt(c[1]));
                d.cur = num(c[2]); d.min = num(c[3]); d.max = num(c[4]);
                d.source = d.gpu ? "devfreq" : "kernel";
                long hw = c.length > 5 ? num(c[5]) : -1;
                if (hw > 0 && d.freqs.length > 0 && hw <= d.hi() * 1.1) { d.cur = hw; d.source = "hardver"; }
            } else if (c[0].equals("T") && c.length > 2) {
                long v = num(c[2]);
                String type = zoneType.get(zones.get(Integer.parseInt(c[1])));
                boolean good = v > 1000 && v <= 125000; // különben hibás vagy kikapcsolt szenzor
                list.append(type).append(": ").append(good ? String.format(Locale.ROOT, "%.1f °C", v / 1000f) : L.s("pihen / nincs adat", "idle / no data")).append('\n');
                if (!good) continue;
                float t = v / 1000f;
                all = max(all, t);
                if (type.contains("gpu")) gt = max(gt, t);
                else if (isCore(type)) { ct = max(ct, t); sum += t; cnt++; }
                else soc = max(soc, t);
            } else if (c[0].equals("C") && c.length > 2) {
                String[] n = c[2].trim().split("\\s+");
                long total = 0;
                for (int i = 0; i < Math.min(8, n.length); i++) total += Math.max(0, num(n[i]));
                if (n.length > 4) stat.put((int) num(c[1].substring(3)), new long[]{total, num(n[3]) + num(n[4])});
            } else if (c[0].equals("K") && c.length > 3) {
                for (Core k : cores) if (k.cpu == num(c[1])) { k.online = !c[2].trim().equals("0"); k.cur = k.online ? num(c[3]) : -1; }
            } else if (c[0].equals("F") && c.length > 1) {
                ged = c[1];
            } else if (c[0].equals("U") && c.length > 1) {
                long u = num(c[1].trim().split("\\s+")[0]);
                if (u >= 0 && u <= 100) gpuUse = (int) u;
            }
        }
        cpuTemp = cnt > 0 ? ct : soc;
        cpuAvg = cnt > 0 ? sum / cnt : Float.NaN;
        gpuTemp = gt;
        if (!Float.isNaN(gt)) gpuLast = gt;
        guardTemp = all;
        sensors = list.toString();
        for (Domain d : domains) {
            if (d.gpu) {
                long f = gedFreq(ged, d);
                if (f > 0) { d.cur = f; d.source = "MediaTek GED"; }
                d.usage = gpuUse;
            }
            if (d.cur > 0) { if (d.firstSeen < 0) d.firstSeen = d.cur; else if (d.cur != d.firstSeen) d.moved = true; }
            if (d.gpu) continue;
            long tot = 0, idle = 0;
            for (int cpu : d.cpus) {
                long[] a = lastStat.get(cpu), b = stat.get(cpu);
                if (a == null || b == null || b[0] <= a[0]) continue;
                tot += b[0] - a[0];
                idle += Math.max(0, b[1] - a[1]);
            }
            d.usage = tot <= 0 ? -1 : (int) Math.max(0, Math.min(100, 100 - 100 * idle / tot));
        }
        for (Core k : cores) {
            long[] a = lastStat.get(k.cpu), b = stat.get(k.cpu);
            k.usage = !k.online || a == null || b == null || b[0] <= a[0] ? -1
                    : (int) Math.max(0, Math.min(100, 100 - 100 * Math.max(0, b[1] - a[1]) / (b[0] - a[0])));
        }
        lastStat.clear(); lastStat.putAll(stat);
        if (zones.isEmpty()) readThermalService();
    }

    private static final Pattern P_THERMAL = Pattern.compile("Temperature\\{mValue=(-?[0-9.]+), mType=(\\d+), mName=([^,}]+)");
    /** Root nélkül a hőzónák zártak: ilyenkor az Android saját hőszolgáltatása ad értéket. */
    private void readThermalService() throws RootShell.ShellException {
        boolean live = false;
        float ct = Float.NaN, gt = Float.NaN, sum = 0;
        int cnt = 0;
        StringBuilder list = new StringBuilder();
        for (String l : sh.run("dumpsys thermalservice </dev/null")) {
            if (l.contains("Current temperatures from HAL")) { live = true; continue; }
            if (l.contains("Current cooling devices")) break;
            java.util.regex.Matcher m = P_THERMAL.matcher(l);
            if (!live || !m.find()) continue;
            float v;
            try { v = Float.parseFloat(m.group(1)); } catch (NumberFormatException x) { continue; }
            if (v <= 1 || v > 125) continue;
            list.append(m.group(3)).append(": ").append(String.format(Locale.ROOT, "%.1f °C", v)).append('\n');
            if (m.group(2).equals("0")) { ct = max(ct, v); sum += v; cnt++; }
            else if (m.group(2).equals("1")) gt = max(gt, v);
        }
        cpuTemp = ct; gpuTemp = gt;
        cpuAvg = cnt > 1 ? sum / cnt : Float.NaN;
        if (!Float.isNaN(gt)) gpuLast = gt;
        guardTemp = Float.isNaN(ct) ? gt : max(ct, gt);
        sensors = list.toString();
    }

    /** A GED "index frekvencia" alakban, kHz-ben ad értéket; csak a GPU tartományába eső számot fogadjuk el. */
    static long gedFreq(String s, Domain d) {
        if (d.freqs.length == 0) return -1;
        for (String x : s.trim().split("[^0-9]+")) {
            long v = num(x);
            for (long k = 1; k <= 1000; k *= 1000) if (v * k >= d.lo() * 0.5 && v * k <= d.hi() * 1.1) return v * k;
        }
        return -1;
    }

    /** Egy mag ki- vagy bekapcsolása (root kell). Hibaszöveget ad vissza, vagy null-t, ha sikerült. */
    String setCore(Core k, boolean on) throws RootShell.ShellException {
        if (!writable) return needRoot();
        read();
        if (!k.switchable) return L.s("Ezt a magot nem lehet kikapcsolni.", "This core cannot be switched off.");
        if (k.online == on) return null;
        if (!on && onlineCount() <= MIN_ON) return L.s3("Legalább " + MIN_ON + " magnak mindig futnia kell.", "At least " + MIN_ON + " cores must stay on.", "Al menos " + MIN_ON + " núcleos deben seguir activos.");
        sh.run("echo " + (on ? 1 : 0) + " > " + k.path + "/online");
        read();
        // Ha van aktív profil, újraírjuk: a visszakapcsolt mag policy-ja gyári korláttal indul.
        if (desired != null) retarget();
        return k.online == on ? null : L.s("A rendszer nem engedte a változtatást.", "The system did not allow the change.");
    }

    int onlineCount() {
        int n = 0;
        for (Core k : cores) if (k.online) n++;
        return n;
    }

    /** A kikapcsolt magok visszakapcsolása; a gyári állapot visszaállítása ezzel kezdődik. */
    private void coresOn() throws RootShell.ShellException {
        StringBuilder s = new StringBuilder();
        for (Core k : cores) if (k.switchable && !k.online) s.append("echo 1 > ").append(k.path).append("/online; ");
        if (s.length() == 0) return;
        sh.run(s.toString());
        read();
    }

    /** A terhelő szálakat egy-egy maghoz köti; csak a saját folyamat szálazonosítóit kapja. */
    void pin(int[] tids) throws RootShell.ShellException {
        if (!writable) return;
        StringBuilder s = new StringBuilder();
        for (int i = 0; i < tids.length; i++) if (tids[i] > 0) s.append("taskset -p ").append(Integer.toHexString(1 << i)).append(' ').append(tids[i]).append(" </dev/null >/dev/null\n");
        if (s.length() > 0) sh.run(s.toString());
    }

    float hottest() {
        return guardTemp;
    }
    private static float max(float a, float b) { return Float.isNaN(a) ? b : Float.isNaN(b) ? a : Math.max(a, b); }
    /** Valódi magszenzor-e, nem alaplapi, burkolati vagy számított érték. */
    static boolean isCore(String type) {
        return type.contains("cpu") && !type.matches(".*(pcb|board|skin|ntc|virtual|shell|batt|charg).*");
    }

    /** Fejlesztői szinten átírt profilok. Az Eco nem írható át, mert abból dolgozik a hővédelem. */
    volatile Map<Integer, Map<String, Limit>> over = new HashMap<Integer, Map<String, Limit>>();

    Map<String, Limit> profile(int p) {
        Map<String, Limit> o = p == ECO || p == BALANCED ? null : over.get(p), base = builtIn(p);
        return o == null ? base : Presets.fit(domains, base, o);
    }
    private Map<String, Limit> builtIn(int p) {
        Map<String, Limit> m = new LinkedHashMap<String, Limit>();
        Domain first = null, last = null;
        for (Domain d : domains) if (!d.gpu) { if (first == null) first = d; last = d; }
        for (Domain d : domains) {
            if (!d.controllable()) continue;
            if (p == ECO) m.put(d.id, new Limit(d.lo(), d.freqs[d.indexAtLeast(cap(d.gpu ? 0.50 : 0.60))]));
            // Játék: a CPU legfelső, leginkább melegítő 10%-a nélkül, teljes GPU-val
            else if (p == GAMING) m.put(d.id, new Limit(d.freqs[d.indexAtLeast(d.gpu ? 0.30 : 0.35)], d.gpu ? d.hi() : d.freqs[d.indexAtLeast(0.90)]));
            // Napi: gyors kis magok, visszafogott nagy magok és GPU
            else if (p == DAILY) m.put(d.id, new Limit(d.lo(), d.freqs[d.indexAtLeast(cap(d.gpu ? 0.55 : d == first ? 0.85 : d == last ? 0.65 : 0.72))]));
            // Közepes játék: nincs megemelt minimum, visszafogott CPU, közepesen erős GPU
            else if (p == MEDIUM) m.put(d.id, new Limit(d.lo(), d.freqs[d.indexAtLeast(cap(d.gpu ? 0.65 : 0.55))]));
            else if (p == REST) m.put(d.id, new Limit(d.lo(), d.freqs[tier == 0 ? d.maxFloorIndex() : d.indexAtLeast(tier == 1 ? 0.40 : 0.55)]));
            else m.put(d.id, new Limit(d.lo(), d.hi()));
        }
        return m;
    }

    /** Csak a kernel saját frekvencialistájából enged értéket. Hibaszöveget ad vissza, vagy null-t, ha rendben. */
    String validate(Map<String, Limit> m) {
        boolean raises = false;
        for (Domain d : domains) {
            Limit l = m.get(d.id);
            if (l == null) continue;
            if (!d.controllable()) return d.title + L.s(": a kernel nem ad hozzá vezérlést.", ": the kernel offers no control for this.");
            if (d.indexOf(l.min) < 0 || d.indexOf(l.max) < 0 || l.min > l.max || d.indexOf(l.max) < d.maxFloorIndex())
                return d.title + L.s(": nem támogatott érték.", ": unsupported value.");
            if (l.min > d.lo()) raises = true;
        }
        float t = hottest();
        if (raises && Float.isNaN(t)) return L.s("Nem olvasható a hőmérséklet, ezért minimum órajelet most nem emelek.", "The temperature is not readable, so I will not raise the minimum clock.");
        if (raises && t >= threshold - HYST) return L.s("Most túl meleg a chip (", "The chip is too hot right now (") + Math.round(t) + L.s(" °C) a minimum órajel emeléséhez. Várj, míg lehűl.", " °C) to raise the minimum clock. Let it cool down first.");
        return null;
    }

    String apply(Map<String, Limit> m) throws RootShell.ShellException {
        if (!writable) return needRoot();
        read();
        String err = validate(m);
        if (err != null) return err;
        desired = m;
        throttled = false;
        retarget();
        return null;
    }

    /** Korábban már ellenőrzött beállítás folytatása; ha forró a chip, rögtön visszafogva. */
    void resume(Map<String, Limit> m) throws RootShell.ShellException {
        if (!writable) return;
        read();
        desired = m;
        throttled = hottest() >= threshold;
        retarget();
    }

    /** Kernel szerinti teljes tartomány visszaírása; ezután az app nem avatkozik be. */
    void restore() throws RootShell.ShellException {
        if (!writable) { desired = null; return; }
        desired = null;
        throttled = false;
        coresOn();
        for (Domain d : domains) if (d.controllable()) write(d, new Limit(d.lo(), d.hi()));
        read();
        for (Domain d : domains) {
            d.target = null; d.gaveUp = false; d.fails = d.over = 0;
            d.status = !d.controllable() ? "" : d.max > 0 && d.max < d.hi() ? L.s("Gyári – a rendszer most lejjebb fogja", "Stock, the system is limiting it now") : L.s("Gyári tartomány", "Stock range");
        }
    }

    /** Nyelvváltás után az állapotszövegek frissítése. */
    void relabel() {
        for (Domain d : domains) {
            if (!writable) d.status = L.s("🔒 Root szükséges a módosításhoz", "🔒 Root required to change this");
            else if (d.target == null) d.status = d.status.isEmpty() ? "" : d.max > 0 && d.controllable() && d.max < d.hi() ? L.s("Gyári – a rendszer most lejjebb fogja", "Stock, the system is limiting it now") : L.s("Gyári tartomány", "Stock range");
            else judge(d);
        }
    }

    private void retarget() throws RootShell.ShellException {
        Map<String, Limit> eco = profile(ECO);
        for (Domain d : domains) {
            Limit l = desired.get(d.id);
            d.target = l == null || !d.controllable() ? null
                    : throttled ? new Limit(d.lo(), Math.min(l.max, eco.get(d.id).max)) : l;
            d.fails = d.over = 0;
            d.gaveUp = false;
            if (d.target != null) write(d, d.target);
        }
        read();
        for (Domain d : domains) judge(d);
    }

    private void write(Domain d, Limit l) throws RootShell.ShellException {
        if (d.absent()) return;
        // Sorrend: minimum le, maximum, majd minimum – így sosem lesz min > max.
        sh.run("echo " + d.lo() + " > " + d.path + "/" + d.minFile
            + "; echo " + l.max + " > " + d.path + "/" + d.maxFile
            + "; echo " + l.min + " > " + d.path + "/" + d.minFile);
    }

    /** true, ha a beállítás nem érvényesül, és újra kell írni. */
    private boolean judge(Domain d) {
        if (d.target == null) return false;
        if (d.absent()) { d.status = L.s("A mag ki van kapcsolva, vagy nem olvasható", "The core is switched off or unreadable"); return false; }
        boolean maxLost = d.max < 0 || d.max > d.target.max, minLost = d.min < d.target.min;
        if (maxLost || minLost) { d.status = L.s("✗ A rendszer felülírta", "✗ Overwritten by the system"); return true; }
        d.over = d.cur > d.target.max * 1.03 ? d.over + 1 : 0;
        d.status = d.over >= 3 ? L.s("⚠ Beírva, de az órajel túllépi – más vezérli", "⚠ Applied, but the clock exceeds it. Something else controls it")
                : d.max < d.target.max ? L.s("✓ Beírva, a rendszer még lejjebb fogja", "✓ Applied, the system limits it even lower") : L.s("✓ Beírva és visszaolvasva", "✓ Applied and verified");
        return false;
    }

    /** Egy mérési kör: olvasás, hővédelem, szükség esetén újraírás. */
    /** Kísérleti: gyors melegedésnél már a küszöb előtt visszavesz. Csak hűteni tud, a küszöböt nem emeli. */
    volatile boolean early;
    private float lastT = Float.NaN;
    private long lastNs;
    /** Ennyit melegedne a chip a következő 5 másodpercben, ha így folytatódna. */
    private float rise(float t) {
        long now = System.nanoTime();
        float dt = (now - lastNs) / 1e9f, r = Float.isNaN(lastT) || dt < .5f || dt > 15 ? 0 : Math.max(0, (t - lastT) / dt * 5);
        lastT = t; lastNs = now;
        return r;
    }

    void tick() throws RootShell.ShellException {
        read();
        if (desired == null) return;
        float t = hottest(), up = Float.isNaN(t) ? 0 : rise(t);
        if (!throttled && !Float.isNaN(t) && (t >= threshold || early && t > threshold - HYST && t + up >= threshold)) { throttled = true; retarget(); return; }
        if (throttled && !Float.isNaN(t) && t <= threshold - HYST) { throttled = false; retarget(); return; }
        boolean wrote = false;
        for (Domain d : domains) {
            if (!judge(d)) { d.fails = 0; d.gaveUp = false; continue; }
            // Ha a rendszer lejjebb vette a maximumot (pl. gyári hővédelem), azt soha nem emeljük vissza.
            if (d.max >= 0 && d.max < d.target.max) { d.status = L.s("A rendszer korlátoz, nem írom felül", "The system is limiting it, I will not override"); continue; }
            if (d.fails >= MAX_RETRY) { d.gaveUp = true; d.status = L.s("✗ A rendszer mindig visszaírja", "✗ The system keeps reverting it"); continue; }
            d.fails++;
            write(d, d.target);
            wrote = true;
        }
        if (wrote) { read(); for (Domain d : domains) if (!d.gaveUp && d.target != null) judge(d); }
    }

    String diagnostics() throws RootShell.ShellException {
        StringBuilder b = new StringBuilder(L.s("SiliCool – diagnosztika\n", "SiliCool – diagnostics\n"));
        for (Domain d : domains) {
            b.append('\n').append(d.title).append("  ").append(d.path.substring(root.length())).append("\n  governor: ").append(d.governor)
             .append("\n  most/min/max: ").append(d.cur).append(" / ").append(d.min).append(" / ").append(d.max).append(L.s("  forrás: ", "  source: ")).append(d.source).append(d.moved ? L.s(" (élő)", " (live)") : L.s(" (még nem változott)", " (no change seen yet)")).append(L.s("\n  értékek: ", "\n  values: "));
            for (long f : d.freqs) b.append(d.mhz(f)).append(' ');
            if (d.target != null) b.append(L.s("\n  kért: ", "\n  requested: ")).append(d.target.min).append(" – ").append(d.target.max);
            b.append(L.s("\n  állapot: ", "\n  status: ")).append(d.status).append('\n');
        }
        for (Core k : cores) b.append("CPU ").append(k.cpu).append(k.switchable ? "" : L.s(" (nem kapcsolható)", " (not switchable)"))
             .append(": ").append(k.online ? k.cur + " kHz" : L.s("kikapcsolva", "off")).append(", ").append(k.usage).append("%\n");
        b.append("\nCPU ").append(cpuTemp).append(" °C, GPU ").append(gpuTemp).append(L.s(" °C\n\nHőzónák / MediaTek GPU-felület (csak olvasás):\n", " °C\n\nThermal zones / MediaTek GPU interface (read only):\n"));
        String s = READ + "for p in " + root + "/sys/class/thermal/thermal_zone*; do cc_rd $p/type; a=$v; cc_rd $p/temp; echo \"$a $v\"; done\n"
            + "ls " + root + "/sys/class/devfreq " + root + "/proc/gpufreqv2\n"
            + "for f in " + root + "/sys/kernel/ged/hal/current_freqency " + root + "/sys/kernel/ged/hal/gpu_utilization; do cc_rd $f; echo \"${f##*/} = $v\"; done\nls " + root + "/sys/kernel/ged/hal\necho uclamp; cat " + root + "/dev/cpuctl/top-app/cpu.uclamp.min\nhead -n 40 " + root + "/proc/gpufreqv2/gpufreq_status\nhead -n 80 " + root + "/proc/gpufreqv2/gpu_working_opp_table";
        for (String l : sh.run(s)) b.append(l).append('\n');
        return b.toString();
    }

    static long num(String s) { try { return Long.parseLong(s.trim()); } catch (NumberFormatException e) { return -1; } }

    static long[] parseFreqs(String s) {
        TreeSet<Long> t = new TreeSet<Long>();
        for (String x : s.trim().split("\\s+")) { long v = num(x); if (v > 0) t.add(v); }
        long[] r = new long[t.size()];
        int i = 0;
        for (long v : t) r[i++] = v;
        return r;
    }
    static long[] steps(long lo, long hi) {
        if (lo <= 0 || hi <= lo) return new long[0];
        StringBuilder b = new StringBuilder().append(lo).append(' ').append(hi);
        for (long f = (lo / 100000 + 1) * 100000; f < hi; f += 100000) b.append(' ').append(f);
        return parseFreqs(b.toString());
    }
    static int[] parseCpus(String s) {
        TreeSet<Integer> t = new TreeSet<Integer>();
        for (String x : s.trim().split("[\\s,]+")) {
            String[] p = x.split("-");
            long a = num(p[0]), z = p.length > 1 ? num(p[1]) : a;
            for (long i = a; a >= 0 && i <= z && i < 64; i++) t.add((int) i);
        }
        int[] r = new int[t.size()];
        int i = 0;
        for (int v : t) r[i++] = v;
        return r;
    }
}
