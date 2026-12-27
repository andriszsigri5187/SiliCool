package hu.andris.silicool;

import java.util.ArrayList;
import java.util.List;

/** A statisztika CSV-formája: fejléc, sorszám, egy tizedesjegy, hiányzó érték üres cella. */
public final class TraceCsvTest {
    private static int ok, bad;

    private static void check(String name, boolean cond) {
        if (cond) ok++;
        else { bad++; System.out.println("FAIL: " + name); }
    }

    public static void main(String[] a) {
        List<float[]> pts = new ArrayList<float[]>();
        pts.add(new float[]{41.5f, 12.5f});
        pts.add(new float[]{Float.NaN, Float.NaN});
        pts.add(new float[]{67.0f, 0f});

        String csv = Trace.toCsv(pts);
        check("fejléc első sor", csv.startsWith("index,cpu_temp_c,load_percent\n"));
        check("sorok a várt alakban", csv.equals("index,cpu_temp_c,load_percent\n1,41.5,12.5\n2,,\n3,67.0,0.0\n"));
        check("üres lista csak fejléc", Trace.toCsv(new ArrayList<float[]>()).equals("index,cpu_temp_c,load_percent\n"));
        check("tizedesvessző nincs a számban", !Trace.toCsv(pts).contains("41,5"));

        System.out.println("TraceCsvTest " + ok + "/" + (ok + bad) + " ok");
        if (bad > 0) System.exit(1);
    }
}
