package hu.andris.silicool;

import android.widget.*;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/** Hőmérséklet-napló: napi, heti és havi átlag, és az utolsó 24 mérés. Csak a telefonon marad. */
public final class TempPage extends ToolPage {
    @Override String title() { return L.s3("Hőmérséklet-napló", "Temperature log", "Registro de temperatura"); }
    @Override String subtitle() { return L.s3("Óránként mérve, csak a telefonodon", "Measured hourly, stays on your phone", "Medido cada hora, solo en tu teléfono"); }
    @Override int icon() { return R.drawable.tool_monitor; }

    @Override void fill() {
        String log;
        try { log = TempSampler.read(this); } catch (Exception e) { log = ""; }
        final String data = log;
        long now = System.currentTimeMillis();

        LinearLayout a = card(root);
        a.addView(text(L.s3("Akkumulátor átlag", "Battery average", "Promedio de la batería"), 12, GRAY, false));
        a.addView(row(L.s3("Mai (24 óra)", "Today (24 h)", "Hoy (24 h)"), data, now, TempLog.DAY));
        a.addView(row(L.s3("Heti (7 nap)", "Weekly (7 days)", "Semanal (7 días)"), data, now, 7 * TempLog.DAY));
        a.addView(row(L.s3("Havi (30 nap)", "Monthly (30 days)", "Mensual (30 días)"), data, now, 30 * TempLog.DAY));

        LinearLayout b = card(root);
        b.addView(text(L.s3("Utolsó 24 mérés", "Last 24 readings", "Últimas 24 mediciones"), 12, GRAY, false));
        List<long[]> rows = TempLog.parse(data);
        if (rows.isEmpty()) {
            b.addView(text(L.s3("Még nincs mérés. Az első egy órán belül érkezik.", "No readings yet. The first one arrives within an hour.", "Aún no hay mediciones. La primera llega en una hora."), 14, WHITE, false));
            return;
        }
        SimpleDateFormat f = new SimpleDateFormat("MM.dd. HH:mm", Locale.getDefault());
        int from = Math.max(0, rows.size() - 24);
        for (int i = rows.size() - 1; i >= from; i--) {
            long[] r = rows.get(i);
            b.addView(text(f.format(new Date(r[0])) + "   " + String.format(Locale.US, "%.1f °C", r[1] / 10.0), 15, WHITE, false));
        }
    }

    private TextView row(String name, String data, long now, long window) {
        double avg = TempLog.average(data, now, window);
        int n = TempLog.count(data, now, window);
        String value = Double.isNaN(avg) ? L.s3("nincs adat", "no data", "sin datos") : String.format(Locale.US, "%.1f °C", avg) + "  (" + n + ")";
        TextView t = text(name + ":  " + value, 15, WHITE, true);
        t.setPadding(0, px(6), 0, px(6));
        return t;
    }
}
