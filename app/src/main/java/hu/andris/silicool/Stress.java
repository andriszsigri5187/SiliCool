package hu.andris.silicool;

import java.util.*;

/** Terhelés és kiértékelés, Android-függőség nélkül. */
final class Stress {
    /** CPU-terhelés: magonként egy számoló szál. */
    static final class Cpu {
        private static final int GAP = 16; // külön gyorsítótár-sor szálanként
        interface Tid { int get(); }
        Tid tid;
        volatile int[] tids = new int[0];
        private volatile boolean run;
        private java.util.concurrent.atomic.AtomicLongArray ops;
        static volatile double sink;

        void start(int threads) {
            stop();
            run = true;
            final java.util.concurrent.atomic.AtomicLongArray a = new java.util.concurrent.atomic.AtomicLongArray(threads * GAP);
            ops = a;
            final int[] ids = new int[threads];
            tids = ids;
            for (int i = 0; i < threads; i++) {
                final int slot = i * GAP, n = i;
                Thread t = new Thread("stress-" + i) { @Override public void run() {
                    if (tid != null) ids[n] = tid.get();
                    double x = 1.1 + slot;
                    long h = 1469598103934665603L + slot;
                    while (run && ops == a) {
                        for (int k = 0; k < 20000; k++) {
                            x = x * 1.0000001 + Math.sqrt(x + k) * 1e-6;
                            h = (h ^ k) * 1099511628211L;
                            h ^= h >>> 29;
                        }
                        if (x > 1e9) x = 1.1;
                        a.lazySet(slot, a.get(slot) + 1);
                    }
                    sink = x + h;
                } };
                t.setDaemon(true);
                t.start();
            }
        }
        void stop() { run = false; }
        long total() {
            java.util.concurrent.atomic.AtomicLongArray a = ops;
            long s = 0;
            if (a != null) for (int i = 0; i < a.length(); i += GAP) s += a.get(i);
            return s;
        }
    }

    static final int STOP = 90, STOP_NOW = 97, STOP_BATTERY = 43;

    /** Egy teszt mérései. */
    static final class Stats {
        final List<Float> temp = new ArrayList<Float>();
        final List<Float> speed = new ArrayList<Float>(); // % a teszt legjobb pillanatához képest; NaN = nincs mérés
        private final List<Double> cpu = new ArrayList<Double>(), gpu = new ArrayList<Double>();
        private double cpuBase, gpuBase;
        float startTemp = Float.NaN, maxTemp = Float.NaN;
        final Map<String, Long> peak = new HashMap<String, Long>();
        private int hot, blind;

        /** Leállási okot ad vissza, vagy null-t, ha mehet tovább. A sebesség < 0, ha az az egység nincs tesztelve. */
        String add(long ms, float chip, float battery, double cpuRate, double gpuRate) {
            cpuBase = Math.max(cpuBase, cpuRate);
            gpuBase = Math.max(gpuBase, gpuRate);
            if (cpuRate >= 0) cpu.add(cpuRate);
            if (gpuRate >= 0) gpu.add(gpuRate);
            float s = cpuRate >= 0 ? cpuSpeed() : gpuSpeed();
            speed.add(s);
            temp.add(chip);
            if (Float.isNaN(chip)) return ++blind >= 3 ? L.s("Leállítva: nem olvasható a hőmérséklet", "Stopped: the temperature is not readable") : null;
            blind = 0;
            if (Float.isNaN(startTemp)) startTemp = chip;
            maxTemp = Float.isNaN(maxTemp) ? chip : Math.max(maxTemp, chip);
            hot = chip >= STOP ? hot + 1 : 0;
            if (chip >= STOP_NOW || hot >= 2) return L.s("Leállítva: a chip elérte a ", "Stopped: the chip reached ") + Math.round(chip) + L.s(" °C-ot", " °C");
            if (!Float.isNaN(battery) && battery >= STOP_BATTERY) return L.s("Leállítva: az akku elérte a ", "Stopped: the battery reached ") + Math.round(battery) + L.s(" °C-ot", " °C");
            return null;
        }
        private static float ratio(List<Double> l, double base) {
            if (l.isEmpty() || base <= 0) return Float.NaN;
            int n = Math.min(3, l.size());
            double s = 0;
            for (int i = l.size() - n; i < l.size(); i++) s += l.get(i);
            return (float) Math.min(100, 100 * s / n / base);
        }
        float cpuSpeed() { return ratio(cpu, cpuBase); }
        float gpuSpeed() { return ratio(gpu, gpuBase); }
        void peak(String id, long f) { Long p = peak.get(id); if (f > 0 && (p == null || f > p)) peak.put(id, f); }

        /** Csak azt igazolja, amit a mérés tényleg bizonyít. */
        static String limitCheck(long peak, long limit, long factory, boolean moved) {
            if (peak > limit * 1.03) return L.s("⚠ túllépte a korlátot", "⚠ exceeded the limit");
            if (limit >= factory) return L.s("nincs korlátozva", "not limited");
            if (!moved) return L.s("? nem változott az órajel, ezért nem igazolható", "? the clock never changed, so this cannot be verified");
            return peak >= limit * 0.95 ? L.s("✓ elérte, de nem lépte túl", "✓ reached the limit but did not exceed it") : L.s("? el sem érte a korlátot, nem igazolható", "? never reached the limit, cannot be verified");
        }

        static String verdict(float s) {
            if (Float.isNaN(s)) return L.s("nincs adat", "no data");
            return Math.round(s) + "% – " + (s >= 90 ? L.s("stabil, bírja", "stable") : s >= 75 ? L.s("kicsit lassult", "slowed a little") : L.s("erősen visszavett", "slowed a lot"));
        }
    }
}
