package hu.andris.silicool;

import java.util.List;

/** Frissítés-követő: JSON-olvasás, csatornák láthatósága, dátum szerinti rendezés, alfa-kulcs. */
public final class UpdateLogTest {
    static void check(boolean ok, String what) {
        if (!ok) throw new AssertionError("HIBA: " + what);
        System.out.println("ok: " + what);
    }

    static final String JSON = "["
        + "{\"version\":\"4.200.1.0.BETA\",\"channel\":\"BETA\",\"date\":\"2026-12-30\",\"notes\":{\"hu\":\"a\",\"en\":\"A\",\"es\":\"Á\"}},"
        + "{\"version\":\"4.200.2.1.BETA\",\"channel\":\"BETA\",\"date\":\"2026-12-31\",\"notes\":{\"hu\":\"b\",\"en\":\"B\",\"es\":\"B\"}},"
        + "{\"version\":\"4.200.2.0.DEV\",\"channel\":\"PRE-BETA\",\"date\":\"2026-12-31\",\"notes\":{\"hu\":\"c\"}},"
        + "{\"version\":\"4.200.2.1.ALFA\",\"channel\":\"ALFA\",\"date\":\"2026-12-31\",\"notes\":{\"hu\":\"d\"}},"
        + "{\"version\":\"4.100.3.4\",\"channel\":\"STABLE\",\"date\":\"2026-12-01\",\"notes\":{\"hu\":\"e\"}},"
        + "{\"channel\":\"BETA\",\"date\":\"2026-12-31\"},"
        + "{\"version\":\"x\",\"channel\":\"\"}"
        + "]";

    public static void main(String[] args) throws Exception {
        List<UpdateLog.Entry> all = UpdateLog.parse(JSON);
        check(all.size() == 5, "a hibás (verzió vagy csatorna nélküli) bejegyzés kimarad");
        check(UpdateLog.parse("nem json").isEmpty(), "hibás JSON üres listát ad, nem dob hibát");
        check(UpdateLog.parse(null).isEmpty(), "null bemenet üres listát ad");

        List<UpdateLog.Entry> stable = UpdateLog.visibleSorted(all, Pass.STABLE, false);
        check(stable.size() == 2 && stable.stream().noneMatch(e -> e.channel.equals("BETA")), "stabil felhasználó: PRE-BETA és STABLE, BETA nem");

        List<UpdateLog.Entry> beta = UpdateLog.visibleSorted(all, Pass.BETA, false);
        check(beta.size() == 3 && beta.stream().noneMatch(e -> e.channel.equals("STABLE")), "BETA felhasználó: PRE-BETA és BETA, STABLE nem");

        List<UpdateLog.Entry> dev = UpdateLog.visibleSorted(all, Pass.DEV, false);
        check(dev.size() == 1 && dev.get(0).channel.equals("PRE-BETA"), "fejlesztői (alfa-jelző nélkül): csak PRE-BETA");

        List<UpdateLog.Entry> alpha = UpdateLog.visibleSorted(all, Pass.DEV, true);
        check(alpha.size() == 2 && alpha.stream().anyMatch(e -> e.channel.equals("ALFA")), "alfa-jelzővel: PRE-BETA és ALFA");
        check(UpdateLog.visibleSorted(all, Pass.BETA, false).stream().noneMatch(e -> e.channel.equals("ALFA")), "BETA-szint alfa-jelző nélkül nem látja az ALFA-t");
        check(alpha.get(0).date.compareTo(alpha.get(alpha.size() - 1).date) >= 0, "dátum szerint csökkenő sorrend");

        check(Pass.level("ALFA-ABCD-EFGH-JKLM") == Pass.DEV, "ALFA kód DEV szintű");
        check(Pass.isAlpha("ALFA-ABCD-EFGH-JKLM") && !Pass.isAlpha("DEV-ABCD-EFGH-JKLM"), "csak az ALFA kód kap alfa-jelzőt");
        check(Pass.clean("alfa abcd efgh jklm").equals("ALFA-ABCD-EFGH-JKLM"), "az ALFA kód beírása is felismerhető");
        check(!Owner.ok("SZERK-AAAA-BBBB-CCCC"), "tévesz szerkesztő kulcs nem nyit");
        check(!Owner.ok(""), "üres kulcs nem nyit");
        check(Owner.ok("SZERK-") == false && Owner.hash("PROBA").length() == 32, "a szerkesztő kulcs lenyomata 32 hex számjegy");
    }
}
