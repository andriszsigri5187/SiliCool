package hu.andris.silicool;

import org.json.JSONObject;

/** A töltési sebesség számítása és a Island JSON ellenőrzése. */
public final class ChargeSpeedTest {
    private static int ok, bad;

    private static void check(String name, boolean cond) {
        if (cond) ok++;
        else { bad++; System.out.println("FAIL: " + name); }
    }

    public static void main(String[] args) throws Exception {
        check("2 A at 4 V is 8 W", Math.abs(ChargeSpeed.watts(2000000, 4000) - 8.0) < 1e-9);
        check("negative current gives the same W", Math.abs(ChargeSpeed.watts(-2000000, 4000) - 8.0) < 1e-9);
        check("zero current is 0 W", ChargeSpeed.watts(0, 4000) == 0.0);
        check("missing voltage gives -1", ChargeSpeed.watts(2000000, 0) == -1);
        check("absurd voltage gives -1", ChargeSpeed.watts(2000000, 50000) == -1);
        check("error sentinel gives -1", ChargeSpeed.watts(Integer.MIN_VALUE, 4000) == -1);

        check("text has one decimal", ChargeSpeed.text(12.34).equals("12.3 W"));
        check("detail has all parts", ChargeSpeed.detail(78, 3950, 23.4f).equals("78% · 3.95 V · 23.4 °C"));
        check("detail without data is empty", ChargeSpeed.detail(-1, -1, Float.NaN).isEmpty());
        check("detail skips missing temperature", ChargeSpeed.detail(50, 4000, Float.NaN).equals("50% · 4.00 V"));

        check("source role means giving", ChargeSpeed.giving("[source] sink"));
        check("sink role is not giving", !ChargeSpeed.giving("source [sink]"));
        check("sink-only role is not giving", !ChargeSpeed.giving("[sink]"));
        check("empty role is not giving", !ChargeSpeed.giving(""));
        check("missing role is not giving", !ChargeSpeed.giving(null));

        JSONObject j = new JSONObject(ChargeSpeed.island("Töltés", "12.3 W", "78%"));
        JSONObject p = j.getJSONObject("param_v2");
        check("protocol is 1", p.getInt("protocol") == 1);
        check("ticker is the speed", p.getString("ticker").equals("12.3 W"));
        check("updatable is on", p.getBoolean("updatable"));
        check("float popup is off", !p.getBoolean("enableFloat"));
        JSONObject island = p.getJSONObject("param_island");
        check("island property is 1", island.getInt("islandProperty") == 1);
        JSONObject text = island.getJSONObject("bigIslandArea").getJSONObject("imageTextInfoLeft").getJSONObject("textInfo");
        check("island title", text.getString("title").equals("Töltés"));
        check("island content", text.getString("content").equals("78%"));

        System.out.println("ChargeSpeedTest " + ok + "/" + (ok + bad) + " ok");
        if (bad > 0) System.exit(1);
    }
}
