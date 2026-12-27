package hu.andris.silicool;

/** A szabad helyek kártyájának tesztjei. Telefon nélkül futnak. */
public final class SlotsTest {
    static int n;

    static void check(boolean ok, String what) {
        n++;
        if (!ok) throw new AssertionError("hiba: " + what);
        System.out.println("ok " + what);
    }

    public static void main(String[] args) throws Exception {
        String open = "{\"updated\":\"2026-12-23 22:58\",\"beta\":{\"free\":50,\"given\":0,\"closed\":false},\"dev\":{\"free\":9,\"given\":2,\"closed\":false}}";
        String s = Slots.format(open);
        check(s.contains("2026-12-23 22:58"), "frissítés ideje látszik");
        check(s.contains("Béta: 50 szabad, 0 kiadva"), "béta sor");
        check(s.contains("Fejlesztői: 9 szabad, 2 kiadva"), "fejlesztői sor");
        check(!s.contains("BETA-") && !s.contains("DEV-"), "a kártyán nincs kód");

        String closed = "{\"updated\":\"2026-12-23 23:10\",\"beta\":{\"free\":0,\"given\":50,\"closed\":true},\"dev\":{\"free\":9,\"given\":2,\"closed\":false}}";
        check(Slots.format(closed).contains("Béta: jelentkezés most zárva"), "zárt szint");

        boolean broken = false;
        try { Slots.format("{\"updated\":"); } catch (Exception e) { broken = true; }
        check(broken, "hibás json kivételt dob");

        boolean missing = false;
        try { Slots.format("{\"updated\":\"x\",\"beta\":{\"free\":1,\"given\":0,\"closed\":false}}"); } catch (Exception e) { missing = true; }
        check(missing, "hiányzó fejlesztői szint kivételt dob");

        String withCreator = "{\"updated\":\"2026-12-23 23:20\",\"beta\":{\"free\":50,\"given\":0,\"closed\":false},\"dev\":{\"free\":9,\"given\":2,\"closed\":false},\"creator\":{\"free\":0,\"given\":1,\"closed\":false}}";
        check(Slots.format(withCreator).contains("Készítői: 0 szabad, 1 kiadva"), "készítői sor");
        check(!Slots.format(open).contains("Készítői"), "készítői sor nélkül nincs ilyen sor");

        check(Pass.level("KESZ-ABCD-EFGH-JKLM") == Pass.CREATOR, "KESZ prefix: készítői szint");
        check(Pass.level("DEV-ABCD-EFGH-JKLM") == Pass.DEV, "DEV prefix: fejlesztői szint");
        check(Pass.clean("kesz abcd efgh jklm").equals("KESZ-ABCD-EFGH-JKLM"), "KESZ kód felismerése beírásból");
        check(Pass.create(Pass.CREATOR).startsWith("KESZ-"), "készítői kód létrehozása");

        System.out.println("SlotsTest " + n + "/" + n + " ok");
    }
}
