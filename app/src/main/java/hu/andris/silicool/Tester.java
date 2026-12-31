package hu.andris.silicool;

import android.app.AlertDialog;
import android.content.*;
import android.text.InputType;
import android.view.View;
import android.widget.*;

/** A Beállítások „Tesztelői program” és „Fejlesztői eszközök” kártyája. */
final class Tester {
    private static final int GRAY = 0xFFA4A9B4, WHITE = 0xFFFFFFFF;

    static String name(int level) { return level == Pass.CREATOR ? L.s("Készítői", "Creator") : level == Pass.DEV ? L.s("Fejlesztői", "Developer") : level == Pass.BETA ? L.s("Béta", "Beta") : L.s("Stabil", "Stable"); }

    static void build(final MainActivity a, final Controller ctl, LinearLayout k, int level) {
        k.addView(a.text(L.s("Nálad most: ", "Your level: ") + name(level), 17, WHITE, true));
        k.addView(a.text(L.s3("•  Stabil: kipróbált, működő verziók\n•  Béta: előbb megkapod az új verziót, van fiók mentéssel, appkezelő, hőfokgrafikon és gyors hibajelentés\n•  Fejlesztői: ezeken felül root-modulkezelő (Magisk, KernelSU), saját és átírható profilok, kísérleti funkciók, részletes napló, fejlesztői verziók\n\nA helyek száma korlátozott, belépni csak a készítőtől kapott kóddal lehet.",
            "•  Stable: tested, working versions\n•  Beta: you get new versions earlier, with an account and backup, app control, temperature chart and quick bug report\n•  Developer: all that plus a Magisk and KernelSU module manager, your own and editable profiles, experimental features, detailed log, developer versions\n\nPlaces are limited, and you can join only with a code from the developer.",
            "•  Estable: versiones probadas y en funcionamiento\n•  Beta: recibes antes las versiones nuevas; incluye cuenta con copia de seguridad, gestor de apps, gráfico de temperatura y envío rápido de errores\n•  Desarrollador: además, gestor de módulos de root (Magisk y KernelSU), perfiles propios y modificables, funciones experimentales, registro detallado y versiones de desarrollo\n\nLas plazas son limitadas y solo se puede entrar con un código que te dé el creador."), 14, GRAY, false));
        final TextView slots = a.text(L.s("Szabad helyek betöltése…", "Loading free places…"), 14, WHITE, false);
        k.addView(slots);
        new Thread("slots") { @Override public void run() {
            String r;
            try { r = Slots.format(Updater.get(Slots.URL)); }
            catch (Exception e) {
                r = "HTTP 404".equals(e.getMessage()) ? L.s("Még nincs szabad-hely adat.", "No free place data yet.")
                    : L.s("Most nem látom a szabad helyeket. Van internet?", "I cannot see the free places right now. Are you online?");
            }
            final String text = r;
            a.runOnUiThread(new Runnable() { @Override public void run() { if (!a.isFinishing()) slots.setText(text); } });
        } }.start();
        final boolean p = ctl.pending();
        if (level == Pass.STABLE) {
            if (p) k.addView(a.text(L.s("A kódod jó (", "Your code is fine (") + name(ctl.code()) + L.s("). Már csak be kell lépned.", "). You only need to sign in."), 15, 0xFFFBBF24, true), a.wide());
            Button b = a.button(p ? L.s("Belépés vagy új fiók", "Sign in or create an account") : L.s("Van már tesztelői fiókom", "I already have a tester account"));
            a.paint(b, p);
            k.addView(b, a.wide());
            b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { Account.login(a, ctl); } });
        }
        if (level == Pass.DEV && !ctl.alpha() && !p) {
            Button ab = a.button(L.s("Alfa kulcs kérése", "Request an alpha key"));
            a.paint(ab, false);
            k.addView(ab, a.wide());
            ab.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { a.link(BOT + "alfa"); } });
        }
        for (int l = Pass.BETA; l <= Pass.DEV; l++) {
            if (l <= ctl.code()) continue;
            final int want = l;
            Button b = a.button(L.s("Jelentkezés: ", "Apply: ") + name(l));
            k.addView(b, a.wide());
            b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { apply(a, want); } });
        }
        if (level < Pass.CREATOR) {
            Button b = a.button(L.s("Kód beírása", "Enter a code"));
            a.paint(b, true);
            k.addView(b, a.wide());
            b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { enter(a, ctl); } });
        }
        if (level > Pass.STABLE || ctl.pending()) {
            Button b = a.button(L.s("Kilépés a programból", "Leave the program"));
            k.addView(b, a.wide());
            b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
                a.dialog(L.s("Kilépés", "Leave"), L.s("Visszaállsz a stabil szintre. A kódoddal később újra beléphetsz.", "You go back to the stable level. You can return later with the same code."), L.s("Kilépek", "Leave"),
                    new Runnable() { @Override public void run() { ctl.leave(); a.recreate(); } });
            } });
        }
    }

    static final String BOT = "https://t.me/silicool_test_bot?start=";

    /** A jelentkezést a Telegram-bot kezeli; az app semmit nem küld el magától. */
    private static void apply(final MainActivity a, final int level) {
        String warn = level == Pass.DEV ? L.s("A fejlesztői verziók hibásak lehetnek, saját felelősségre használd.\n\n", "Developer versions can be broken, use them at your own risk.\n\n") : "";
        new AlertDialog.Builder(a).setTitle(L.s("Jelentkezés: ", "Apply: ") + name(level))
            .setMessage(warn + L.s("Megnyílik a SiliCool Telegram-botja. Nyomd meg az Indítás gombot, válaszolj pár kérdésre, és ha elfogadnak, ott kapod meg a kódodat. Ha nem válaszol azonnal, később pótolja.",
                "This opens the SiliCool Telegram bot. Press Start, answer a few questions, and if you are accepted you get your code there. If it does not answer right away, it will catch up later."))
            .setNegativeButton(L.s("Mégse", "Cancel"), null)
            .setPositiveButton("Telegram", new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { a.link(BOT + (level == Pass.DEV ? "dev" : "beta")); } }).show();
    }

    private static void enter(final MainActivity a, final Controller ctl) {
        final EditText e = new EditText(a);
        e.setHint("BETA-XXXX-XXXX-XXXX");
        e.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_CHARACTERS | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        e.setSingleLine(true);
        ClipData c = ((ClipboardManager) a.getSystemService(Context.CLIPBOARD_SERVICE)).getPrimaryClip();
        if (c != null && c.getItemCount() > 0) e.setText(Pass.clean(String.valueOf(c.getItemAt(0).coerceToText(a))));
        new AlertDialog.Builder(a).setTitle(L.s("Tesztelői kód", "Tester code")).setMessage(L.s("Írd be vagy illeszd be a kapott kódot. Internet kell hozzá.", "Type or paste the code you received. You need to be online.")).setView(e)
            .setNegativeButton(L.s("Mégse", "Cancel"), null)
            .setPositiveButton(L.s("Belépés", "Join"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
                final String t = e.getText().toString();
                Toast.makeText(a, L.s("Ellenőrzöm…", "Checking…"), Toast.LENGTH_SHORT).show();
                new Thread("pass") { @Override public void run() {
                    int l = -1;
                    try { l = ctl.enter(t); } catch (Exception x) { if ("HTTP 404".equals(x.getMessage())) l = -2; }
                    final int r = l;
                    a.runOnUiThread(new Runnable() { @Override public void run() {
                        if (a.isDestroyed()) return;
                        Toast.makeText(a, r > 0 ? L.s("Kész, a szinted: ", "Done, your level: ") + name(r) : r == 0 ? L.s("Ez a kód nem érvényes. Ha most kaptad, próbáld újra pár perc múlva", "This code is not valid. If you just got it, try again in a few minutes") : r == -2 ? L.s("Még nincs élesített kód", "No codes are active yet") : L.s("Nem értem el a kódlistát. Van internet?", "Could not reach the code list. Are you online?"), Toast.LENGTH_LONG).show();
                        if (r > 0 && ctl.pending()) Account.login(a, ctl); else if (r > 0) a.recreate();
                    } });
                } }.start();
            } }).show();
    }

    /** Visszaadja a nyers szenzorok szövegmezőjét, amit a főképernyő frissít. */
    static TextView tools(final MainActivity a, final Controller ctl, LinearLayout k) {
        final Button early = a.button("");
        final Runnable show = new Runnable() { @Override public void run() {
            early.setText(L.s("Előrelátó hővédelem (kísérleti): ", "Predictive heat guard (experimental): ") + (ctl.engine.early ? L.s("BE", "ON") : L.s("KI", "OFF")));
            a.paint(early, ctl.engine.early);
        } };
        show.run();
        early.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { ctl.setEarly(!ctl.engine.early); show.run(); } });
        k.addView(early, a.wide());
        k.addView(a.text(L.s("Gyors melegedésnél már a beállított hőküszöb előtt visszavesz. Csak hűteni tud, és csak beállított profil mellett működik.", "When the chip heats up fast, it slows down before your heat limit is reached. It can only cool, and works only with an active profile."), 13, GRAY, false));
        Button log = a.button(L.s("Részletes napló", "Detailed log"));
        k.addView(log, a.wide());
        log.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            final String s = ctl.trace.text();
            a.dialog(L.s("Részletes napló", "Detailed log"), s.isEmpty() ? L.s("Még üres.", "Empty so far.") : s, L.s("Másolás", "Copy"), new Runnable() { @Override public void run() { copy(a, s); } });
        } });
        Button probe = a.button(L.s("Frissítési értesítés próbája", "Test the update notice"));
        k.addView(probe, a.wide());
        probe.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            new Thread("probe") { @Override public void run() {
                Updater.Release r = null;
                Exception err = null;
                try { r = Updater.check("0", Pass.DEV); } catch (Exception e) { err = e; }
                final Updater.Release x = r;
                final Exception why = err;
                a.runOnUiThread(new Runnable() { @Override public void run() {
                    if (a.isFinishing()) return;
                    if (x == null) { Toast.makeText(a, Updater.failText(why), Toast.LENGTH_LONG).show(); return; }
                    a.updateBadge(true);
                    if (!UpdateJob.show(a, x)) Toast.makeText(a, L.s("A telefon nem engedi az értesítést. Beállítások → Értesítések → SiliCool", "Notifications are blocked. Settings → Notifications → SiliCool"), Toast.LENGTH_LONG).show();
                } });
            } }.start();
        } });
        k.addView(a.text(L.s("Nyers szenzorok, élőben", "Raw sensors, live"), 15, WHITE, true), a.wide());
        TextView raw = a.text("", 12, GRAY, false);
        raw.setTypeface(android.graphics.Typeface.MONOSPACE);
        k.addView(raw);
        return raw;
    }

    private static void copy(Context a, String s) {
        ((ClipboardManager) a.getSystemService(Context.CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("SiliCool", s));
        Toast.makeText(a, L.s("Kimásolva", "Copied"), Toast.LENGTH_SHORT).show();
    }
}
