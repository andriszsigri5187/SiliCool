package hu.andris.silicool;

/** A hőmérséklet-napló tiszta logikája: hozzáadás, 90 napos vágás, átlagok, sérült sorok. */
public final class TempLogTest {
    static void check(boolean ok, String what) {
        if (!ok) throw new AssertionError("HIBA: " + what);
        System.out.println("ok: " + what);
    }

    public static void main(String[] args) {
        long now = 1_800_000_000_000L;
        String log = "";
        log = TempLog.add(log, now - 2 * TempLog.HOUR, 300);   // 30.0 °C, 2 órája
        log = TempLog.add(log, now - TempLog.HOUR, 320);       // 32.0 °C, 1 órája
        log = TempLog.add(log, now, 340);                      // 34.0 °C, most
        check(TempLog.parse(log).size() == 3, "három sor került a naplóba");
        check(Math.abs(TempLog.average(log, now, TempLog.DAY) - 32.0) < 1e-9, "24 órás átlag 32.0 °C");
        check(TempLog.count(log, now, TempLog.DAY) == 3, "24 órában három minta van");

        // Régi minta (100 nap) kimarad az átlagból, és a hozzáadáskor eldobódik.
        String old = TempLog.add("", now - 100 * TempLog.DAY, 900);
        check(Double.isNaN(TempLog.average(old, now, TempLog.DAY)), "régi minta nem számít a napi átlagba");
        String pruned = TempLog.add(old, now, 250);
        check(TempLog.parse(pruned).size() == 1, "90 napnál régebbi sor eldobódik írás közben");

        // Heti és havi ablak: 10 nappal ezelőtti minta csak a havi átlagba számít.
        String wide = TempLog.add("", now - 10 * TempLog.DAY, 400);
        wide = TempLog.add(wide, now, 200);
        check(Math.abs(TempLog.average(wide, now, 7 * TempLog.DAY) - 20.0) < 1e-9, "heti átlag csak a friss mintát nézi");
        check(Math.abs(TempLog.average(wide, now, 30 * TempLog.DAY) - 30.0) < 1e-9, "havi átlag mindkét mintát nézi");

        // Sérült sorok kimaradnak, nem dobnak hibát.
        String bad = "abc\n12,\n" + now + ",310\n\n";
        check(TempLog.parse(bad).size() == 1, "sérült és üres sorok kimaradnak");
        check(TempLog.parse(null).isEmpty(), "null napló üres listát ad");
    }
}
