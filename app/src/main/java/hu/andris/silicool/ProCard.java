package hu.andris.silicool;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.text.InputType;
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
        String token = a.prefs().getString("proToken", null);
        if (on && token != null) {
            long exp = Entitlement.expiry(token, System.currentTimeMillis() / 1000L, Entitlement.PUBLIC_KEY);
            String until = new SimpleDateFormat("yyyy-MM-dd", Locale.ROOT).format(new Date(exp * 1000L));
            k.addView(a.text(L.s("Pro: aktív", "Pro: active") + "  •  " + L.s("lejár: ", "expires: ") + until, 17, WHITE, true));
        } else if (on) {
            k.addView(a.text(L.s3("Pro: aktív, tesztelői kóddal", "Pro: active, with a tester code", "Pro: activo, con código de tester"), 17, WHITE, true));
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

        Button enter = a.button(L.s3("Kód beírása", "Enter a code", "Introducir código"));
        k.addView(enter, a.wide());
        enter.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { enterCode(a, ctl, k); } });

        Button csv = a.button(L.s("Statisztika exportálása (CSV)", "Export statistics (CSV)"));
        csv.setEnabled(on);
        k.addView(csv, a.wide());
        csv.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { export(a, ctl); } });
    }

    /** Kódbeíró ablak. Siker esetén a kártya újrarajzolódik, hibánál üzenet jön. */
    private static void enterCode(final MainActivity a, final Controller ctl, final LinearLayout k) {
        final EditText e = new EditText(a);
        e.setHint("PRO-XXXX-XXXX-XXXX");
        e.setSingleLine(true);
        e.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_CHARACTERS);
        new AlertDialog.Builder(a).setTitle(L.s3("Kód beírása", "Enter a code", "Introducir código")).setView(e)
            .setNegativeButton(L.s3("Mégse", "Cancel", "Cancelar"), null)
            .setPositiveButton(L.s3("Ellenőrzés", "Check", "Comprobar"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
                ProCode.check(a, e.getText().toString(), new ProCode.Result() { @Override public void done(int status) {
                    if (status == ProCode.OK) {
                        Toast.makeText(a, L.s3("Pro aktív. A Pro-témák és a CSV-export nyitva van.", "Pro is active. The Pro themes and the CSV export are open.", "Pro activo. Los temas Pro y la exportación CSV están abiertos."), Toast.LENGTH_LONG).show();
                        k.removeAllViews();
                        build(a, ctl, k);
                    } else report(a, status);
                } });
            } }).show();
    }

    private static void report(MainActivity a, int status) {
        String msg;
        if (status == ProCode.NOT_PRO) msg = L.s3("Ez nem Pro kód. Így néz ki: PRO-XXXX-XXXX-XXXX", "This is not a Pro code. It looks like PRO-XXXX-XXXX-XXXX", "Este no es un código Pro. Tiene este formato: PRO-XXXX-XXXX-XXXX");
        else if (status == ProCode.INVALID) msg = L.s3("Ez a kód nem érvényes. Ha most kaptad, próbáld újra pár perc múlva.", "This code is not valid. If you just got it, try again in a few minutes.", "Este código no es válido. Si acabas de recibirlo, inténtalo de nuevo en unos minutos.");
        else msg = L.s3("Nem értem el a kódlistát. Van internet?", "I could not reach the code list. Is there internet?", "No pude acceder a la lista de códigos. ¿Hay conexión a internet?");
        new AlertDialog.Builder(a).setMessage(msg).setPositiveButton(L.s3("Rendben", "OK", "OK"), null).show();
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
