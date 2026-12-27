package hu.andris.silicool;

import android.app.AlertDialog;
import android.view.View;
import android.widget.*;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.*;

/** A Beállítások „Pro” kártyája: a Pro-állapot, a Pro-licenc útja és a statisztika CSV-exportja. Licenc nélkül zárva marad. */
final class ProCard {
    private static final int GRAY = 0xFFA4A9B4, WHITE = 0xFFFFFFFF;

    static void build(final MainActivity a, final Controller ctl, LinearLayout k) {
        final boolean on = Theme.proOn;
        if (on) {
            long exp = Entitlement.expiry(a.prefs().getString("proToken", null), System.currentTimeMillis() / 1000L, Entitlement.PUBLIC_KEY);
            String until = new SimpleDateFormat("yyyy-MM-dd", Locale.ROOT).format(new Date(exp * 1000L));
            k.addView(a.text(L.s("Pro: aktív", "Pro: active") + "  •  " + L.s("lejár: ", "expires: ") + until, 17, WHITE, true));
        } else {
            k.addView(a.text(L.s("Pro: nincs aktív licenc", "Pro: no active licence"), 17, WHITE, true));
        }
        k.addView(a.text(L.s("A Pro-témák és a statisztika CSV-exportja csak érvényes licenccel nyílnak meg.",
            "The Pro themes and the statistics CSV export open only with a valid licence."), 14, GRAY, false));

        Button how = a.button(L.s("Hogyan kapok Pro-licencet?", "How do I get a Pro licence?"));
        k.addView(how, a.wide());
        how.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            new AlertDialog.Builder(a).setTitle(L.s("Pro-licenc", "Pro licence"))
                .setMessage(L.s("A Pro-licencet a SiliCool Pro Telegram-botjában kapod meg.", "You get the Pro licence in the SiliCool Pro Telegram bot."))
                .setPositiveButton(L.s("Rendben", "OK"), null).show();
        } });

        Button csv = a.button(L.s("Statisztika exportálása (CSV)", "Export statistics (CSV)"));
        csv.setEnabled(on);
        k.addView(csv, a.wide());
        csv.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { export(a, ctl); } });
    }

    /** A mérési pontok mentése az app saját mappájába. Licenc nélkül nem ír. */
    private static void export(MainActivity a, Controller ctl) {
        if (!Theme.proOn) return;
        try {
            File dir = a.getExternalFilesDir(null);
            if (dir == null) dir = a.getFilesDir();
            File f = new File(dir, "silicool-statisztika-" + new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.ROOT).format(new Date()) + ".csv");
            FileOutputStream o = new FileOutputStream(f);
            try { o.write(ctl.trace.csv().getBytes("UTF-8")); } finally { o.close(); }
            Toast.makeText(a, L.s("Mentve: ", "Saved: ") + f.getAbsolutePath(), Toast.LENGTH_LONG).show();
        } catch (IOException e) {
            Toast.makeText(a, L.s("Nem sikerült a mentés.", "Could not save the file."), Toast.LENGTH_LONG).show();
        }
    }
}
