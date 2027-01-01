package hu.andris.silicool;

import android.os.Handler;
import android.os.SystemClock;
import android.view.*;
import android.widget.*;
import java.util.Locale;

/** A Terhelésteszt fül. Csak előtérben fut; elhagyáskor leáll. */
final class StressPage {
    private final String[] MODES = {"CPU", "GPU", L.s("Mindkettő", "Both")};
    private static final int[] MINUTES = {1, 5, 8, 10, 20};
    private static final int RED = 0xFFFF3B3B, GRAY = 0xFFA4A9B4, WHITE = 0xFFFFFFFF;

    final LinearLayout view;
    private final MainActivity a;
    private final Controller ctl;
    private final Button[] modes = new Button[3], mins = new Button[MINUTES.length];
    private final Button go;
    private final TextView big, live, result;
    private final Chart chart;
    private final FrameLayout glBox;
    private final Stress.Cpu cpu = new Stress.Cpu();
    private final Handler h = new Handler();
    private GpuLoad gpu;
    private Stress.Stats st;
    private int mode = 2, minutes = 1;
    boolean running;
    private long began, lastMs, lastCpu, lastGpu;

    StressPage(MainActivity act, Controller c) {
        a = act; ctl = c;
        view = a.col();
        view.addView(a.label(L.s("Mit terheljen?", "What to stress?")));
        LinearLayout r = a.row(view);
        for (int i = 0; i < 3; i++) {
            final int n = i;
            r.addView(modes[i] = a.button(MODES[i]), a.weight());
            modes[i].setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (!running) { mode = n; paint(); } } });
        }
        view.addView(a.label(L.s("Meddig?", "How long?")));
        r = a.row(view);
        for (int i = 0; i < MINUTES.length; i++) {
            final int n = MINUTES[i];
            r.addView(mins[i] = a.button(n + L.s(" perc", " min")), a.weight());
            mins[i].setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (!running) { minutes = n; paint(); } } });
        }
        view.addView(go = a.button(""), a.wide());
        go.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (running) stop(L.s("Leállítottad", "You stopped it")); else ask(); } });

        LinearLayout k = a.card(view);
        k.addView(big = a.text(L.s("Készen áll", "Ready"), 24, WHITE, true));
        k.addView(chart = new Chart(a), a.wide());
        k.addView(a.text(L.s("Piros: chip hőfoka (°C)   Fehér: sebesség (%)", "Red: chip temperature (°C)   White: speed (%)"), 13, GRAY, false));
        k.addView(live = a.text("", 14, WHITE, false));
        k.addView(glBox = new FrameLayout(a), a.wide());
        LinearLayout e = a.card(view);
        e.addView(a.text(L.s("Eredmény", "Result"), 15, Theme.accent(), true));
        e.addView(result = a.text(L.s("Még nem futott teszt.", "No test has run yet."), 14, WHITE, false));
        view.addView(a.text(L.s("Magától leáll, ha a chip tartósan eléri a ", "Stops by itself if the chip stays at ") + Stress.STOP + L.s(" °C-ot, az akku a ", " °C, the battery reaches ") + Stress.STOP_BATTERY
            + L.s(" °C-ot, vagy ha kilépsz erről a fülről. A gyári hővédelem végig működik. A grafikon sebessége az adott teszt legjobb pillanatához viszonyít. Két profilt a pontszámmal hasonlíts össze, ugyanazzal a terheléssel és idővel.", " °C, or you leave this tab. The built-in heat protection stays on throughout. Speed on the chart is relative to the best moment of that test. Compare two profiles by score, with the same load and duration."), 13, GRAY, false));
        paint();
    }

    private void paint() {
        for (int i = 0; i < modes.length; i++) a.paint(modes[i], mode == i);
        for (int i = 0; i < mins.length; i++) a.paint(mins[i], minutes == MINUTES[i]);
        go.setText(running ? L.s("Leállítás", "Stop") : L.s("Teszt indítása", "Start test"));
        a.paint(go, running);
    }

    private String blocker() {
        Engine e = ctl.engine;
        float t = e.hottest();
        if (!e.ready || ctl.error != null) return L.s("Előbb kapcsolódj roottal vagy Shizukuval.", "Connect with root or Shizuku first.");
        if (Float.isNaN(t)) return L.s("Nem olvasható a chip hőfoka, így nem indítok tesztet.", "The chip temperature is not readable, so I will not start a test.") + (e.canWrite() ? "" : L.s(" Root szükséges hozzá.", " It requires root.")) + "";
        if (t >= 65) return L.s("Még meleg a chip (", "The chip is still hot (") + Math.round(t) + L.s(" °C). Várj, míg 65 °C alá hűl.", " °C). Wait until it cools below 65 °C.");
        if (ctl.charge.charging()) return L.s("Húzd le a töltőről: töltés közben az akku túlmelegedhet.", "Unplug the charger: the battery can overheat while charging.");
        if (ctl.charge.temp >= 39) return L.s("Meleg az akku (", "The battery is warm (") + Math.round(ctl.charge.temp) + L.s(" °C). Hagyd hűlni.", " °C). Let it cool down.");
        if (ctl.charge.percent >= 0 && ctl.charge.percent < 15) return L.s("15% alatti akkuval nem indítom.", "I will not start below 15% battery.");
        return null;
    }

    private void ask() {
        String b = blocker();
        if (b != null) { Toast.makeText(a, b, Toast.LENGTH_LONG).show(); return; }
        a.dialog(L.s("Terhelésteszt", "Stress test"), minutes + L.s(" percig teljesen leterheli: ", " min of full load on: ") + MODES[mode] + L.s(".\nMost ezzel a profillal fut: ", ".\nCurrent profile: ") + MainActivity.name(ctl.profile)
            + L.s(".\n\nA telefon meleg lesz és gyorsan merül. Vedd le a tokot, és ne takard le.", ".\n\nThe phone will get hot and drain quickly. Remove the case and do not cover it."), L.s("Indítás", "Start"), new Runnable() { @Override public void run() { start(); } });
    }

    private void start() {
        if (running) return;
        String b = blocker();
        if (b != null) { Toast.makeText(a, b, Toast.LENGTH_LONG).show(); return; }
        running = true;
        st = new Stress.Stats();
        chart.stats = st;
        result.setText(L.s("Fut a teszt…", "Test running…"));
        a.getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        if (mode != 1) {
            cpu.tid = new Stress.Cpu.Tid() { @Override public int get() { return android.os.Process.myTid(); } };
            cpu.start(Runtime.getRuntime().availableProcessors());
            h.postDelayed(pin, 400);
        }
        lowSum.clear(); lowN = 0;
        if (mode != 0) glBox.addView(gpu = new GpuLoad(a), new FrameLayout.LayoutParams(-1, a.px(150)));
        began = lastMs = SystemClock.elapsedRealtime();
        lastCpu = lastGpu = 0;
        paint();
        h.postDelayed(clock, 1000);
    }

    private final java.util.Map<String, Integer> lowSum = new java.util.HashMap<String, Integer>();
    private int lowN;
    private final Runnable pin = new Runnable() { @Override public void run() { if (running) ctl.pin(cpu.tids.clone()); } };

    private final Runnable clock = new Runnable() { @Override public void run() {
        if (!running) return;
        long now = SystemClock.elapsedRealtime(), left = minutes * 60000L - (now - began);
        if (left <= 0) { stop(L.s("Végigfutott", "Completed")); return; }
        if (now - lastMs > 8000) { stop(L.s("Leállítva: nem jön friss hőadat", "Stopped: no fresh temperature data")); return; }
        big.setText(String.format(Locale.ROOT, L.s("Hátravan %d:%02d", "%d:%02d left"), left / 60000, left / 1000 % 60));
        h.postDelayed(this, 1000);
    } };

    /** Minden friss mérésnél hívja az Activity. */
    void sample() {
        if (!running) return;
        if (ctl.error != null) { stop(L.s("Leállítva: ", "Stopped: ") + ctl.error); return; }
        long now = SystemClock.elapsedRealtime(), dt = now - lastMs;
        if (dt < 1000) return;
        long c = cpu.total(), g = gpu == null ? 0 : gpu.work;
        Engine e = ctl.engine;
        String why = st.add(now - began, e.hottest(), ctl.charge.temp, mode == 1 ? -1 : (c - lastCpu) * 1000.0 / dt, mode == 0 ? -1 : (g - lastGpu) * 1000.0 / dt);
        lastMs = now; lastCpu = c; lastGpu = g;
        StringBuilder s = new StringBuilder("Chip: " + MainActivity.deg(e.hottest()) + L.s("   Akku: ", "   Battery: ") + MainActivity.deg(ctl.charge.temp));
        if (mode != 1) s.append(L.s("\nCPU sebesség: ", "\nCPU speed: ")).append(pct(st.cpuSpeed()));
        if (mode != 0) s.append(L.s("\nGPU sebesség: ", "\nGPU speed: ")).append(gpu != null && gpu.failed ? L.s("a GPU-teszt nem indult el", "the GPU test did not start") : pct(st.gpuSpeed()));
        lowN++;
        for (Engine.Domain d : e.domains) {
            st.peak(d.id, d.cur);
            if (d.usage >= 0) lowSum.put(d.id, (lowSum.containsKey(d.id) ? lowSum.get(d.id) : 0) + d.usage);
            s.append('\n').append(d.gpu ? L.s3("GPU órajel", "GPU clock", "Reloj de GPU") : d.title).append(": ").append(d.cur > 0 ? MainActivity.ghz(d, d.cur) : L.s("nincs adat", "no data"))
             .append(d.max > 0 ? "  /  max " + MainActivity.ghz(d, d.max) : "").append(d.usage < 0 ? "" : "  •  " + d.usage + "%");
        }
        if (e.throttled) s.append(L.s("\nAz app hővédelme most visszavesz", "\nThe app's heat guard is slowing it down"));
        live.setText(s);
        chart.invalidate();
        if (why != null) stop(why);
    }

    void stop(String why) {
        if (!running) return;
        running = false;
        cpu.stop();
        h.removeCallbacks(clock);
        h.removeCallbacks(pin);
        long cpuWork = cpu.total(), gpuWork = gpu == null ? 0 : gpu.work;
        boolean gpuFail = gpu != null && gpu.failed;
        glBox.removeAllViews();
        gpu = null;
        a.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        long sec = (SystemClock.elapsedRealtime() - began) / 1000;
        big.setText(L.s("Kész", "Done"));
        StringBuilder s = new StringBuilder(why + " (" + sec + L.s(" mp)", " s)"));
        s.append(L.s("\nProfil: ", "\nProfile: ")).append(MainActivity.name(ctl.profile));
        s.append(L.s("\nHőfok: ", "\nTemperature: ")).append(MainActivity.deg(st.startTemp)).append(L.s(" → legmagasabb ", " → peak ")).append(MainActivity.deg(st.maxTemp));
        if (sec < 20) s.append(L.s("\nTúl rövid volt a sebesség értékeléséhez.", "\nToo short to judge the speed."));
        else {
            if (mode != 1) s.append(L.s("\nCPU erő: ", "\nCPU score: ")).append(score("cpu" + mode, cpuWork / sec)).append(L.s("\nCPU a végén: ", "\nCPU at the end: ")).append(Stress.Stats.verdict(st.cpuSpeed()));
            if (mode != 0 && !gpuFail) s.append(L.s("\nGPU erő: ", "\nGPU score: ")).append(score("gpu" + mode, gpuWork / sec));
            if (mode != 0) s.append(L.s("\nGPU a végén: ", "\nGPU at the end: ")).append(gpuFail ? L.s("nem indult el", "did not start") : Stress.Stats.verdict(st.gpuSpeed()));
        }
        s.append(L.s("\n\nLegnagyobb mért órajel:", "\n\nHighest measured clock:"));
        for (Engine.Domain d : ctl.engine.domains) {
            Long p = st.peak.get(d.id);
            if (p == null) continue;
            s.append('\n').append(d.title).append(": ").append(MainActivity.ghz(d, p));
            if (d.target != null) s.append(L.s(" / korlát ", " / limit ")).append(MainActivity.ghz(d, d.target.max)).append("\n   ").append(Stress.Stats.limitCheck(p, d.target.max, d.hi(), d.moved));
            else if (d.gpu && !d.moved) s.append(L.s("\n   ? végig ugyanaz a szám, lehet, hogy nem élő adat", "\n   ? the number never changed, it may not be live data"));
            if ((d.gpu ? mode != 0 : mode != 1) && lowN > 0 && lowSum.containsKey(d.id) && lowSum.get(d.id) / lowN < 85)
                s.append(L.s("\n   átlagos terhelés csak ", "\n   average load only ")).append(lowSum.get(d.id) / lowN).append(L.s("%, nem volt teljesen kihajtva", "%, it was not fully loaded"));
        }
        result.setText(s);
        chart.invalidate();
        paint();
    }

    private String score(String key, long points) {
        long b = ctl.best(key, points);
        return points + L.s(" pont", " pts") + (b <= 0 ? L.s(" (első mérés)", " (first run)") : points >= b ? L.s(" (új legjobb, eddig ", " (new best, previously ") + b + ")" : L.s(" (az eddigi legjobb, ", " (best so far ") + b + L.s(" pont ", " pts, this is ") + 100 * points / b + L.s("%-a)", "% of it)"));
    }

    private static String pct(float v) { return Float.isNaN(v) ? L.s("mérem…", "measuring…") : Math.round(v) + "%"; }
}
