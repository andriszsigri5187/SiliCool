package hu.andris.silicool;

import org.json.JSONObject;
import java.util.Locale;

/** Töltési sebesség: csak számítás és szöveg, Android nélkül, így a teszt is futtathatja. */
final class ChargeSpeed {
    private ChargeSpeed() {}

    /**
     * Watt a µA-ből és mV-ből. A jel nem számít (a gyártók máshogy jelölik a töltést).
     * -1, ha nincs használható adat.
     */
    static double watts(int microAmp, int milliVolt) {
        if (microAmp == Integer.MIN_VALUE || milliVolt < 1000 || milliVolt > 20000) return -1;
        return Math.abs((double) microAmp) * milliVolt / 1e9;
    }

    /**
     * Adás-e a telefon egy másiknak (fordított töltés). A Type-C szerep "[source]" jelöléssel mutatja,
     * ha ez a telefon a tápellátó. A hívó felel azért, hogy az akku merüljön, különben a töltés az érvényes.
     */
    static boolean giving(String powerRole) {
        return powerRole != null && powerRole.contains("[source]");
    }

    /** Kijelzett érték, például "12.3 W". */
    static String text(double w) {
        return String.format(Locale.ROOT, "%.1f W", w);
    }

    /** Részletsor: "78% · 3.95 V · 23.4 °C". Ami nincs meg, kimarad. */
    static String detail(int percent, int milliVolt, float tempC) {
        StringBuilder b = new StringBuilder();
        if (percent >= 0) b.append(percent).append('%');
        if (milliVolt > 0) {
            if (b.length() > 0) b.append(" · ");
            b.append(String.format(Locale.ROOT, "%.2f V", milliVolt / 1000.0));
        }
        if (!Float.isNaN(tempC)) {
            if (b.length() > 0) b.append(" · ");
            b.append(String.format(Locale.ROOT, "%.1f °C", tempC));
        }
        return b.toString();
    }

    /**
     * A Xiaomi HyperOS Super Island "miui.focus.param" extra JSON-ja.
     * A kulcsokat a Xiaomi fejlesztői leírásából vettük. Nem hivatalos a külső appoknak,
     * és a telefonon kell ellenőrizni, hogy megjelenik-e.
     */
    static String island(String title, String speed, String detail) throws Exception {
        JSONObject info = new JSONObject().put("title", title).put("content", detail);
        JSONObject left = new JSONObject().put("type", 1).put("textInfo", info);
        JSONObject big = new JSONObject().put("imageTextInfoLeft", left);
        JSONObject island = new JSONObject().put("islandProperty", 1).put("bigIslandArea", big);
        JSONObject p = new JSONObject()
            .put("protocol", 1)
            .put("enableFloat", false) // ne ugorjon fel minden frissítésnél
            .put("updatable", true)
            .put("ticker", speed)      // a státuszsáv szövege
            .put("aodTitle", speed)    // zárolt képernyő
            .put("param_island", island);
        return new JSONObject().put("param_v2", p).toString();
    }
}
