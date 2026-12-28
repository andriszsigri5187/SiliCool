package hu.andris.silicool;

/**
 * Terhelés-alapú automatikus profil: alapból Hűvös. Ha a CPU-terhelés tartósan magas, Közepesre vált;
 * ha tartósan alacsony, visszaáll Hűvösre. Csak döntést hoz, a magokhoz maga nem nyúl.
 */
final class AutoLoad {
    static final int HIGH = 70, LOW = 40;
    static final long UP_MS = 15000, DOWN_MS = 60000;
    private long highSince = -1, lowSince = -1;
    private int level = Engine.REST;

    int level() { return level; }

    /**
     * Az új szint. load: a legterheltebb CPU-mag százaléka, −1 ha nincs adat (ilyenkor marad). hot: igaz, ha a chip a hőkorlát közelében van;
     * ilyenkor nem lép feljebb.
     */
    int step(int load, boolean hot, long now) {
        if (load < 0) return level;
        if (load >= HIGH) {
            lowSince = -1;
            if (highSince < 0) highSince = now;
            if (!hot && level != Engine.MEDIUM && now - highSince >= UP_MS) level = Engine.MEDIUM;
        } else if (load < LOW) {
            highSince = -1;
            if (lowSince < 0) lowSince = now;
            if (level != Engine.REST && now - lowSince >= DOWN_MS) level = Engine.REST;
        } else {
            highSince = -1;
            lowSince = -1;
        }
        return level;
    }

    void reset() { highSince = lowSince = -1; level = Engine.REST; }
}
