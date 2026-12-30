package hu.sajat.osb;

import android.os.Environment;
import android.os.StatFs;
import java.util.Locale;

/**
 * Automatikus adatterület a betöltött GSI-hez. A kép mérete és a szabad hely alapján ajánl GB-ot,
 * vagy megmondja, miért nem sikerült. A MainActivity.preflight() hívja, ugyanazzal a képlettel,
 * mint a saját figyelmeztetése, így a kettő nem mond ellent egymásnak.
 */
public final class Auto {
    private static final long GIB = 1L << 30;
    private static final long RESERVE = 2L * GIB;   // a telefon saját tartaléka
    private static final long MIN_GB = 8, MAX_GB = 32;

    /** Egy számítás eredménye: ok esetén az ajánlott GB, és mindig a magyarázat. */
    static final class Plan {
        final boolean ok;
        final int gb;
        final String text;
        Plan(boolean ok, int gb, String text) { this.ok = ok; this.gb = gb; this.text = text; }
    }

    /** Ajánlott adatméret GB-ban; ha nem számolható, a jelenlegi érték marad. */
    public static int gb(String name, long size, int current, boolean noRoot) {
        try {
            long free = freeBytes();
            if (free < 0) return current;
            Plan p = plan(name, size, noRoot, free);
            return p.ok ? p.gb : current;
        } catch (Throwable t) {
            return current;
        }
    }

    /** A magyarázat a figyelmeztetés elé: miért ez az érték, vagy miért nem sikerült. */
    public static String note(String name, long size, boolean noRoot) {
        try {
            long free = freeBytes();
            if (free < 0) return "\n\n" + pick(
                "Nem tudtam lemérni a szabad helyet, ezért az adatterület automatikus mérete nem számolható.",
                "I could not measure the free space, so the automatic data size cannot be worked out.",
                "No pude medir el espacio libre, así que el tamaño automático de datos no se puede calcular.");
            return "\n\n" + plan(name, size, noRoot, free).text;
        } catch (Throwable t) {
            return "";
        }
    }

    /** Szabad hely a /data partíción; -1, ha nem olvasható. */
    private static long freeBytes() {
        try {
            return new StatFs(Environment.getDataDirectory().getPath()).getAvailableBytes();
        } catch (Throwable t) {
            return -1;
        }
    }

    /** Tiszta számítás: a szabad helyet kapja paraméterként, így tesztelhető. */
    static Plan plan(String name, long size, boolean noRoot, long free) {
        String lower = name.toLowerCase(Locale.ROOT);
        boolean archive = !lower.endsWith(".img");                       // xz, gz, zip, 7z
        boolean half = noRoot || lower.endsWith(".zip") || lower.endsWith(".7z");
        if (size <= 0) return new Plan(false, 0, pick(
            "Nem tudtam megmérni a GSI fájlt (a mérete ismeretlen), ezért az adatterületet nem tudom automatikusan megadni. Állítsd be kézzel.",
            "I could not measure the GSI file (its size is unknown), so I cannot set the data size automatically. Set it by hand.",
            "No pude medir el archivo GSI (su tamaño es desconocido), así que no puedo fijar el tamaño de datos automáticamente. Ajústalo a mano."));

        long base = archive ? 3 * size : size;                           // a kép kicsomagolt mérete
        long system = base + (half ? base / 2 : 0);                      // amit a DSU a rendszerre foglal
        long fixed = system + RESERVE;
        long maxGb = (free - fixed) / GIB;
        String est = archive ? pick(" A kép tömörített, ezért a méretét becsültük.",
                                    " The image is compressed, so its size is an estimate.",
                                    " La imagen está comprimida, así que su tamaño es una estimación.") : "";
        if (maxGb < MIN_GB) {
            long need = fixed + MIN_GB * GIB;
            return new Plan(false, 0, pick(
                "Nincs elég szabad hely: legalább " + gbs(need) + " GB kell (a rendszer kb. " + gbs(system) + " GB, plusz " + MIN_GB + " GB adat és 2 GB tartalék), szabad: " + gbs(free) + " GB." + est,
                "Not enough free space: at least " + gbs(need) + " GB is needed (the system about " + gbs(system) + " GB, plus " + MIN_GB + " GB data and a 2 GB reserve), free: " + gbs(free) + " GB." + est,
                "No hay suficiente espacio libre: se necesitan al menos " + gbs(need) + " GB (el sistema unos " + gbs(system) + " GB, más " + MIN_GB + " GB de datos y 2 GB de reserva), libres: " + gbs(free) + " GB." + est));
        }
        int ideal = (int) Math.max(MIN_GB, Math.min(MAX_GB, maxGb / 2));
        return new Plan(true, ideal, pick(
            "Automatikus adatterület: " + ideal + " GB. A rendszer kb. " + gbs(system) + " GB, a szabad hely " + gbs(free) + " GB; a többi a telefon tartaléka marad." + est,
            "Automatic data size: " + ideal + " GB. The system takes about " + gbs(system) + " GB, free space is " + gbs(free) + " GB; the rest stays as the phone's reserve." + est,
            "Tamaño de datos automático: " + ideal + " GB. El sistema ocupa unos " + gbs(system) + " GB, el espacio libre es " + gbs(free) + " GB; lo demás queda como reserva del teléfono." + est));
    }

    private static String gbs(long bytes) {
        return String.format(Locale.US, "%.1f", bytes / (double) GIB);
    }

    /** A DSU saját nyelvválasztója (Tr.lang): en, de, különben magyar. */
    private static String pick(String hu, String en, String de) {
        String l = Tr.lang;
        if ("en".equals(l)) return en;
        if ("de".equals(l)) return de;
        return hu;
    }
}
