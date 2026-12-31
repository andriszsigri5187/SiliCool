package hu.andris.silicool;

import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.widget.*;
import java.util.List;

/**
 * Frissítés-követő: csatornánként a kiadások dátuma és újdonságai.
 * Az adat a Firestore tracker/updates dokumentumából jön (ha nincs, a releases repó updates.json-je).
 * A készítő a kulcsával szerkesztheti; az írást a Firestore-szabály védi.
 */
public final class UpdateLogPage extends ToolPage {
    private String raw;

    @Override String title() { return L.s3("Frissítés-követő", "Update tracker", "Seguimiento de actualizaciones"); }
    @Override String subtitle() { return L.s3("Megjelenési dátumok és újdonságok", "Release dates and what's new", "Fechas de publicación y novedades"); }
    @Override int icon() { return R.drawable.tool_monitor; }

    @Override void fill() {
        final TextView loading = text(L.s3("Betöltés…", "Loading…", "Cargando…"), 14, GRAY, false);
        root.removeAllViews();
        card(root).addView(loading);
        final Handler ui = new Handler(Looper.getMainLooper());
        final boolean alpha = ctl().alpha();
        final int level = ctl().level();
        new Thread(new Runnable() { @Override public void run() {
            String body = null;
            try { body = Cloud.readTracker(); } catch (Exception e) { body = null; }
            if (body == null) { try { body = Updater.get(UpdateLog.URL); } catch (Exception e) { body = null; } }
            final String data = body;
            ui.post(new Runnable() { @Override public void run() {
                if (isFinishing()) return;
                if (data == null) { loading.setText(L.s3("Nem sikerült betölteni. Van internet?", "Could not load it. Are you online?", "No se pudo cargar. ¿Hay internet?")); return; }
                raw = data;
                root.removeAllViews();
                show(UpdateLog.visibleSorted(UpdateLog.parse(data), level, alpha));
                Ui4.row(UpdateLogPage.this, root, R.drawable.i4_user, L.s3("Szerkesztés", "Edit", "Editar"), L.s3("Csak a készítő kulcsával", "Creator key only", "Solo con la clave del creador"), new Runnable() { @Override public void run() { askKey(); } });
            } });
        } }).start();
    }

    private void show(List<UpdateLog.Entry> list) {
        if (list.isEmpty()) {
            card(root).addView(text(L.s3("Még nincs bejegyzés.", "No entries yet.", "Aún no hay entradas."), 14, WHITE, false));
            return;
        }
        String last = "";
        for (UpdateLog.Entry e : list) {
            if (!e.channel.equals(last)) { root.addView(label(e.channel)); last = e.channel; }
            LinearLayout c = card(root);
            c.addView(text(e.version + "   " + e.date, 16, WHITE, true));
            String note = L.s3(e.hu, e.en, e.es);
            c.addView(text(note.isEmpty() ? "—" : note, 14, GRAY, false));
        }
    }

    private void askKey() {
        final EditText k = new EditText(this);
        k.setSingleLine(true);
        k.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        new android.app.AlertDialog.Builder(this)
            .setTitle(L.s3("Szerkesztő kulcs", "Editor key", "Clave del editor"))
            .setView(k)
            .setPositiveButton(L.s("Tovább", "Continue"), new android.content.DialogInterface.OnClickListener() { @Override public void onClick(android.content.DialogInterface d, int w) {
                if (!Owner.ok(k.getText().toString())) { Toast.makeText(UpdateLogPage.this, L.s("Hibás kulcs", "Wrong key"), Toast.LENGTH_LONG).show(); return; }
                openEditor();
            } })
            .setNegativeButton(L.s("Mégse", "Cancel"), null)
            .show();
    }

    private void openEditor() {
        root.removeAllViews();
        if (!ctl().cloud.signedIn() || !Owner.UID.equals(ctl().cloud.uid)) {
            card(root).addView(text(L.s3("Ehhez be kell lépned a készítői Cloud-fiókkal (Profil → Cloud).", "Sign in with the creator Cloud account first (Profile → Cloud).", "Primero inicia sesión con la cuenta de creador (Perfil → Cloud)."), 14, WHITE, false));
            Ui4.row(this, root, R.drawable.i4_info, L.s("Vissza", "Back"), "", new Runnable() { @Override public void run() { fill(); } });
            return;
        }
        LinearLayout c = card(root);
        c.addView(text(L.s3("JSON szerkesztése", "Edit JSON", "Editar JSON"), 12, GRAY, false));
        final EditText ed = new EditText(this);
        ed.setText(raw == null ? "[]" : raw);
        ed.setMinLines(12);
        ed.setGravity(android.view.Gravity.TOP);
        ed.setTextSize(13);
        c.addView(ed);
        Ui4.row(this, root, R.drawable.i4_reset, L.s3("Mentés", "Save", "Guardar"), L.s3("Azonnal látszik minden felhasználónak", "Visible to everyone right away", "Visible para todos al instante"), new Runnable() { @Override public void run() { save(ed.getText().toString()); } });
        Ui4.row(this, root, R.drawable.i4_info, L.s("Mégse", "Cancel"), "", new Runnable() { @Override public void run() { fill(); } });
    }

    private void save(final String text) {
        if (UpdateLog.parse(text).isEmpty()) { Toast.makeText(this, L.s("Hibás JSON, nem mentem", "Bad JSON, not saved"), Toast.LENGTH_LONG).show(); return; }
        final Handler ui = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() { @Override public void run() {
            String err = null;
            try { ctl().cloud.writeTracker(text); } catch (Exception e) { err = e.getMessage() == null ? e.getClass().getSimpleName() : e.getMessage(); }
            final String msg = err;
            ui.post(new Runnable() { @Override public void run() {
                if (isFinishing()) return;
                if (msg != null) { Toast.makeText(UpdateLogPage.this, L.s("Nem sikerült menteni: ", "Could not save: ") + msg, Toast.LENGTH_LONG).show(); return; }
                raw = text;
                Toast.makeText(UpdateLogPage.this, L.s("Mentve", "Saved"), Toast.LENGTH_SHORT).show();
                fill();
            } });
        } }).start();
    }

    private Controller ctl() { return Controller.get(this); }
}
