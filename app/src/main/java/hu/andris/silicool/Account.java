package hu.andris.silicool;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.text.InputType;
import android.view.View;
import android.widget.*;
import java.util.concurrent.*;

/** Tesztelői fiók: belépés, mentés, kijelentkezés, törlés. Minden hálózati művelet egymás után, háttérszálon fut. */
final class Account {
    private static final int GRAY = 0xFFA4A9B4, WHITE = 0xFFFFFFFF, RED = 0xFFFF6B6B;
    static final String PRIVACY = "https://github.com/andriszsigri5187/SiliCool-releases/blob/main/PRIVACY.md";
    private static final ExecutorService Q = Executors.newSingleThreadExecutor();
    private static boolean asking;

    private interface Work { void run() throws Exception; }
    /** ok a felület szálán fut; hiba esetén bad kapja az olvasható szöveget. */
    private static void go(final MainActivity a, final Controller ctl, final Work w, final Runnable ok, final Fail bad) {
        Q.execute(new Runnable() { @Override public void run() {
            Exception x = null;
            try { w.run(); } catch (Exception e) { x = e; }
            final Exception err = x;
            a.runOnUiThread(new Runnable() { @Override public void run() {
                if (err instanceof Cloud.CloudException && ((Cloud.CloudException) err).signedOut()) ctl.signOut();
                if (a.isDestroyed()) return;
                if (err == null) ok.run(); else if (bad != null) bad.got(message(err));
            } });
        } });
    }
    private interface Fail { void got(String s); }

    static String message(Exception e) {
        String c = e instanceof Cloud.CloudException ? ((Cloud.CloudException) e).code : "";
        if (c.isEmpty()) return e instanceof java.io.IOException ? L.s("Nem értem el a szervert. Van internet?", "Could not reach the server. Are you online?") : L.s("Hiba: ", "Error: ") + e.getClass().getSimpleName();
        if (c.equals("EMAIL_EXISTS")) return L.s("Ezzel az email címmel már van fiók, lépj be vele", "This email already has an account, sign in instead");
        if (c.matches("INVALID_LOGIN_CREDENTIALS|EMAIL_NOT_FOUND|INVALID_PASSWORD")) return L.s("Hibás email cím vagy jelszó", "Wrong email or password");
        if (c.matches("INVALID_EMAIL|MISSING_EMAIL")) return L.s("Ez nem jó email cím", "This is not a valid email");
        if (c.matches("WEAK_PASSWORD|PASSWORD_DOES_NOT_MEET_REQUIREMENTS|MISSING_PASSWORD")) return L.s("A jelszó túl gyenge", "The password is too weak");
        if (c.equals("TOO_MANY_ATTEMPTS_TRY_LATER")) return L.s("Túl sok próbálkozás, várj pár percet", "Too many attempts, wait a few minutes");
        if (c.equals("USER_DISABLED")) return L.s("Ezt a fiókot letiltották", "This account is disabled");
        if (c.equals("NO_CODE")) return L.s("Ehhez a fiókhoz nem tartozik érvényes tesztelői kód. Előbb írd be a kódodat", "This account has no valid tester code. Enter your code first");
        if (c.equals("TOO_BIG")) return L.s("Túl sok a mentendő adat, törölj pár saját profilt", "Too much data to save, delete some of your profiles");
        if (c.matches("HTTP (429|5\\d\\d)")) return L.s3("A szerver most nem válaszol rendesen. Próbáld később.", "The server is not responding properly right now. Try again later.", "El servidor no responde bien ahora. Inténtalo más tarde.");
        if (((Cloud.CloudException) e).signedOut()) return L.s("Lejárt a belépésed, lépj be újra", "Your sign-in expired, sign in again");
        return L.s("A szerver hibát adott: ", "Server error: ") + c;
    }

    private static EditText field(MainActivity a, LinearLayout l, String hint, int type) {
        EditText e = new EditText(a);
        e.setHint(hint);
        e.setSingleLine(true);
        e.setInputType(InputType.TYPE_CLASS_TEXT | type);
        l.addView(e, a.wide());
        return e;
    }

    /** Új fiókot csak az hozhat létre, aki már beírt egy tesztelői kódot. */
    static void login(final MainActivity a, final Controller ctl) {
        final boolean canCreate = ctl.pending();
        LinearLayout l = a.col();
        l.setPadding(a.px(22), a.px(4), a.px(22), a.px(4));
        l.addView(a.text(canCreate ? L.s("A tesztelői szintekhez fiók kell, így telefonváltáskor a szinted és a beállításaid is átjönnek.", "The tester levels need an account, so your level and settings follow you to a new phone.")
            : L.s("Lépj be a tesztelői fiókoddal, és visszajönnek a mentett adataid.", "Sign in with your tester account to get your saved data back."), 14, GRAY, false));
        final EditText mail = field(a, l, "Email", InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS), pass = field(a, l, L.s("Jelszó (legalább 8 karakter)", "Password (at least 8 characters)"), InputType.TYPE_TEXT_VARIATION_PASSWORD);
        final TextView msg = a.text("", 14, RED, false);
        l.addView(msg);
        final Button in = a.button(L.s("Belépés", "Sign in")), up = a.button(L.s("Új fiók létrehozása", "Create a new account")), forgot = a.button(L.s("Elfelejtettem a jelszavam", "I forgot my password")), priv = a.button(L.s("Adatkezelés", "Privacy"));
        a.paint(in, !canCreate);
        a.paint(up, true);
        l.addView(in, a.wide());
        if (canCreate) {
            l.addView(up, a.wide());
            l.addView(a.text(L.s("Új fióknál az email címed, a profiljaid, a játéklistád és a beállításaid a Google Firebase szerverére kerülnek. Más nem látja, bármikor törölheted. Ne olyan jelszót adj meg, amit máshol is használsz.",
                "With a new account your email, profiles, game list and settings are stored on Google Firebase. Other users cannot see them and you can delete them any time. Do not reuse a password from elsewhere."), 12, GRAY, false));
        }
        l.addView(forgot, a.wide());
        l.addView(priv, a.wide());
        ScrollView sv = new ScrollView(a);
        sv.addView(l);
        final AlertDialog d = new AlertDialog.Builder(a).setTitle(L.s("Tesztelői fiók", "Tester account")).setView(sv).setNegativeButton(L.s("Később", "Later"), null).create();
        d.setCanceledOnTouchOutside(false);
        final Button[] all = {in, up, forgot};
        final Fail bad = new Fail() { @Override public void got(String s) { msg.setTextColor(RED); msg.setText(s); for (Button b : all) b.setEnabled(true); } };
        View.OnClickListener c = new View.OnClickListener() { @Override public void onClick(View v) {
            final String m = mail.getText().toString().trim(), p = pass.getText().toString();
            if (!m.matches("[^@\\s]+@[^@\\s]+\\.[^@\\s]+")) { bad.got(L.s("Ez nem jó email cím", "This is not a valid email")); return; }
            final boolean create = v == up;
            if (v != forgot && (create ? p.length() < 8 : p.isEmpty())) { bad.got(create ? L.s("A jelszó legyen legalább 8 karakter", "Use at least 8 characters") : L.s("Írd be a jelszavad", "Enter your password")); return; }
            for (Button b : all) b.setEnabled(false);
            msg.setTextColor(GRAY);
            msg.setText(L.s("Egy pillanat…", "One moment…"));
            if (v == forgot) go(a, ctl, new Work() { @Override public void run() throws Exception { Cloud.reset(m); } }, new Runnable() { @Override public void run() {
                bad.got(L.s("Ha van ilyen fiók, küldtünk rá egy levelet. Nézd meg a spam mappát is.", "If this account exists, we sent an email. Check your spam folder too."));
                msg.setTextColor(WHITE);
            } }, bad);
            else {
                final String[] cloud = {null};
                final Cloud k = new Cloud();
                go(a, ctl, new Work() { @Override public void run() throws Exception { k.sign(m, p, create); cloud[0] = create ? null : k.load(); ctl.signIn(k, cloud[0]); } }, new Runnable() { @Override public void run() {
                    d.dismiss();
                    Toast.makeText(a, L.s("Belépve, a szinted: ", "Signed in, your level: ") + Tester.name(ctl.level()), Toast.LENGTH_LONG).show();
                    settle(a, ctl, cloud[0], true, null);
                } }, bad);
            }
        } };
        for (Button b : all) b.setOnClickListener(c);
        priv.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { a.link(PRIVACY); } });
        d.show();
    }

    /** Csendes egyeztetés megnyitáskor és kilépéskor; csak akkor kérdez, ha mindkét helyen változott valami. */
    static void sync(final MainActivity a, final Controller ctl, final boolean manual) {
        if (!ctl.cloud.signedIn() || asking) return;
        final String[] cloud = {null};
        go(a, ctl, new Work() { @Override public void run() throws Exception { cloud[0] = ctl.cloud.load(); } },
            new Runnable() { @Override public void run() { settle(a, ctl, cloud[0], false, manual ? new Runnable() { @Override public void run() { Toast.makeText(a, L.s("Mentve", "Saved"), Toast.LENGTH_SHORT).show(); a.recreate(); } } : null); } },
            manual ? new Fail() { @Override public void got(String s) { Toast.makeText(a, s, Toast.LENGTH_LONG).show(); } } : null);
    }
    private static void settle(final MainActivity a, final Controller ctl, final String cloud, final boolean fresh, final Runnable done) {
        if (!ctl.cloud.signedIn()) return;
        final String here = ctl.snapshot();
        int w = fresh && cloud != null && !ctl.hasOwnData() ? (cloud.equals(here) ? Backup.SAME : Backup.DOWNLOAD) : Backup.decide(here, cloud, ctl.base());
        if (w == Backup.SAME) { ctl.synced(cloud); if (fresh) a.recreate(); else if (done != null) done.run(); }
        else if (w == Backup.DOWNLOAD) { ctl.restore(cloud); if (!fresh) Toast.makeText(a, L.s("Átvettem a másik telefonod mentését", "Loaded the changes from your other phone"), Toast.LENGTH_LONG).show(); a.recreate(); }
        else if (w == Backup.UPLOAD) upload(a, ctl, here, fresh, done);
        else {
            if (a.isFinishing()) return; // a következő megnyitáskor kérdezi meg
            asking = true;
            AlertDialog d = new AlertDialog.Builder(a).setTitle(L.s("Melyik adatokat tartsuk meg?", "Which data should we keep?")).setCancelable(false)
                .setMessage(L.s("A fiókodban más van elmentve, mint ami ezen a telefonon. A másik elveszik.", "Your account has different data than this phone. The other one is lost."))
                .setPositiveButton(L.s("A fiókban lévőt", "The account's"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface g, int i) { ctl.restore(cloud); a.recreate(); } })
                .setNegativeButton(L.s("A telefonon lévőt", "This phone's"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface g, int i) { upload(a, ctl, ctl.snapshot(), true, null); } }).create();
            d.setOnDismissListener(new DialogInterface.OnDismissListener() { @Override public void onDismiss(DialogInterface g) { asking = false; } });
            d.show();
        }
    }
    private static void upload(final MainActivity a, final Controller ctl, final String data, final boolean redraw, final Runnable done) {
        go(a, ctl, new Work() { @Override public void run() throws Exception { ctl.cloud.save(data); ctl.synced(data); } }, new Runnable() { @Override public void run() { if (redraw) a.recreate(); else if (done != null) done.run(); } },
            new Fail() { @Override public void got(String s) { if (redraw || done != null) Toast.makeText(a, L.s("A mentés nem sikerült: ", "Saving failed: ") + s, Toast.LENGTH_LONG).show(); if (redraw) a.recreate(); } });
    }

    static void card(final MainActivity a, final Controller ctl, LinearLayout k) {
        k.addView(a.text(ctl.cloud.email, 16, WHITE, true));
        long t = ctl.syncedAt();
        k.addView(a.text(t == 0 ? L.s("Még nincs mentés", "Not saved yet") : L.s("Utolsó mentés: ", "Last saved: ") + new java.text.SimpleDateFormat("yyyy.MM.dd. HH:mm", L.loc()).format(new java.util.Date(t)), 13, GRAY, false));
        k.addView(a.text(L.s("Magától ment, amikor megnyitod vagy elhagyod az appot. Átjön: saját és átírt profilok, játéklista, leállítandó appok, hőküszöb, téma, nyelv. A bekapcsolt profil és a root-engedély nem.",
            "It saves by itself when you open or leave the app. Included: your profiles, game list, apps to stop, heat limit, theme, language. Not included: the active profile and root permission."), 13, GRAY, false));
        Button now = a.button(L.s("Mentés most", "Save now")), out = a.button(L.s("Kijelentkezés", "Sign out")), del = a.button(L.s("Fiók törlése", "Delete account")), priv = a.button(L.s("Adatkezelés", "Privacy"));
        a.paint(now, true);
        for (Button b : new Button[]{now, out, priv, del}) k.addView(b, a.wide());
        now.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { sync(a, ctl, true); } });
        priv.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { a.link(PRIVACY); } });
        out.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            a.dialog(L.s("Kijelentkezés", "Sign out"), L.s("A tesztelői rész bezárul, amíg újra be nem lépsz. A mentésed megmarad a fiókodban.", "The tester part closes until you sign in again. Your saved data stays in your account."), L.s("Kijelentkezem", "Sign out"),
                new Runnable() { @Override public void run() { ctl.signOut(); a.recreate(); } });
        } });
        del.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { delete(a, ctl); } });
    }
    private static void delete(final MainActivity a, final Controller ctl) {
        LinearLayout l = a.col();
        l.setPadding(a.px(22), 0, a.px(22), 0);
        final EditText p = field(a, l, L.s("Jelszó", "Password"), InputType.TYPE_TEXT_VARIATION_PASSWORD);
        new AlertDialog.Builder(a).setTitle(L.s("Fiók törlése", "Delete account")).setMessage(L.s("Végleg törlődik a fiókod és a felhőben lévő mentésed. A telefonon lévő profilok megmaradnak. A folytatáshoz írd be a jelszavad.", "Your account and cloud data are deleted for good. Profiles on this phone stay. Enter your password to continue.")).setView(l)
            .setNegativeButton(L.s("Mégse", "Cancel"), null).setPositiveButton(L.s("Végleg törlöm", "Delete for good"), new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) {
                final String s = p.getText().toString();
                go(a, ctl, new Work() { @Override public void run() throws Exception { ctl.cloud.delete(s); } }, new Runnable() { @Override public void run() {
                    ctl.signOut();
                    Toast.makeText(a, L.s("A fiókod törölve", "Your account is deleted"), Toast.LENGTH_LONG).show();
                    a.recreate();
                } }, new Fail() { @Override public void got(String m) { Toast.makeText(a, m, Toast.LENGTH_LONG).show(); } });
            } }).show();
    }
}
