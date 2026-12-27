package hu.andris.silicool;

import java.io.*;
import java.util.*;
import java.util.concurrent.*;

/** Egyetlen, tartós root-shell. Csak az Engine rögzített parancsait futtatja. */
final class RootShell {
    static final class ShellException extends Exception {
        ShellException(String m) { super(m); }
    }
    private static final String EOF = "\u0000EOF";
    interface Launcher { Process open() throws ShellException; }
    private Launcher launcher;
    private boolean needRoot;
    private boolean root = true;    // Magisk vagy Shizuku: csak az üzenetekhez
    volatile int uid = -1;          // 0 = root, 2000 = Shizuku (ADB-jog)
    /** A su keresési helyei: a PATH-on keresett „su” után a szokásos rendszerhelyek. */
    static final String[] SU_PATHS = {"su", "/system/bin/su", "/system/xbin/su", "/sbin/su"};
    private Process proc;
    private Writer in;
    private BlockingQueue<String> out;
    private int seq;

    RootShell(final String binary, boolean needRoot) {
        this.needRoot = needRoot;
        launcher = new Launcher() { @Override public Process open() throws ShellException {
            // Több helyet is megnézünk: a su a PATH-on kívül is lehet, és a valódi hibaszöveget kiírjuk.
            String why = "";
            for (String c : binary.equals("su") ? SU_PATHS : new String[]{binary}) {
                try { return new ProcessBuilder(c).redirectErrorStream(true).start(); }
                catch (IOException e) { why = c + ": " + e.getMessage(); }
            }
            throw new ShellException(L.s3("Nincs su parancs – a telefon nem rootolt, vagy nem fut a root-kezelő (Magisk, KernelSU vagy APatch).", "No su command found. The phone is not rooted, or the root manager (Magisk, KernelSU or APatch) is not running.", "No hay comando su: el teléfono no tiene root o el gestor de root (Magisk, KernelSU o APatch) no está en marcha.") + " (" + why + ")");
        } };
    }
    RootShell(Launcher l) { launcher = l; root = needRoot = false; }

    /** Hozzáférési mód váltása; a régi kapcsolatot lezárja. */
    synchronized void use(RootShell other) {
        close();
        launcher = other.launcher; needRoot = other.needRoot; root = other.root;
    }

    synchronized void open() throws ShellException {
        if (proc != null) return;
        proc = launcher.open();
        in = new OutputStreamWriter(proc.getOutputStream());
        final BlockingQueue<String> q = new LinkedBlockingQueue<String>();
        out = q;
        final BufferedReader r = new BufferedReader(new InputStreamReader(proc.getInputStream()));
        Thread t = new Thread("root-reader") {
            @Override public void run() {
                try { String l; while ((l = r.readLine()) != null) q.add(l); } catch (IOException ignored) { }
                q.add(EOF);
            }
        };
        t.setDaemon(true);
        t.start();
        // Hosszabb várakozás: itt ugrik fel a root-kezelő (Magisk, KernelSU vagy APatch) engedélykérése.
        List<String> id = raw("exec 2>/dev/null; id -u", 40000,
                root ? L.s3("A root-kérés időtúllépés miatt megszakadt. Engedélyezd a root-kezelőben (Magisk, KernelSU vagy APatch), majd próbáld újra.", "The root request timed out. Allow it in your root manager (Magisk, KernelSU or APatch), then try again.", "La petición de root se cortó por tiempo de espera. Permítela en tu gestor de root (Magisk, KernelSU o APatch) y vuelve a intentarlo.") : L.s("A Shizuku nem válaszolt időben.", "Shizuku did not respond in time."));
        uid = id.isEmpty() ? -1 : (int) Engine.num(id.get(id.size() - 1));
        if (needRoot && !(id.size() > 0 && id.get(id.size() - 1).trim().equals("0"))) {
            close();
            throw new ShellException(L.s3("A root-hozzáférés meg lett tagadva. Engedélyezd az appot a root-kezelőben (Magisk, KernelSU vagy APatch).", "Root access was denied. Allow the app in your root manager (Magisk, KernelSU or APatch).", "Se denegó el acceso root. Permite la app en tu gestor de root (Magisk, KernelSU o APatch)."));
        }
    }

    synchronized List<String> run(String cmd) throws ShellException { return run(cmd, 8000); }
    synchronized List<String> run(String cmd, long timeoutMs) throws ShellException {
        open();
        return raw(cmd, timeoutMs, L.s("A parancs nem válaszolt időben.", "The command did not respond in time."));
    }

    private List<String> raw(String cmd, long timeoutMs, String timeoutMsg) throws ShellException {
        String end = "__END_" + (++seq) + "__";
        List<String> res = new ArrayList<String>();
        try {
            in.write(cmd + "\necho " + end + "\n");
            in.flush();
        } catch (IOException e) {
            close();
            throw lost();
        }
        long until = System.nanoTime() + timeoutMs * 1000000L;
        try {
            while (true) {
                String l = out.poll(Math.max(1, (until - System.nanoTime()) / 1000000L), TimeUnit.MILLISECONDS);
                if (l == null) { close(); throw new ShellException(timeoutMsg); }
                if (l.equals(EOF)) {
                    close();
                    throw lost();
                }
                if (l.equals(end)) return res;
                res.add(l);
            }
        } catch (InterruptedException e) {
            close();
            throw new ShellException(L.s("Megszakítva.", "Interrupted."));
        }
    }

    private ShellException lost() {
        return new ShellException(root ? L.s("A root-hozzáférés megszakadt vagy meg lett tagadva.", "Root access was lost or denied.") : L.s("Megszakadt a kapcsolat a Shizukuval. Nézd meg, fut-e, aztán kapcsolódj újra.", "Lost the connection to Shizuku. Check that it is running, then reconnect."));
    }

    synchronized void close() {
        if (proc != null) { try { in.close(); } catch (IOException ignored) { } proc.destroy(); }
        proc = null;
        uid = -1;
    }
}
