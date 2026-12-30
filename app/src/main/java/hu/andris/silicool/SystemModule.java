package hu.andris.silicool;

import android.app.Activity;
import android.content.pm.ApplicationInfo;
import java.io.File;
import java.util.List;

/** Rendszeralkalmazás-modul, Android-oldal: a saját APK-ból modult készít, és root alatt a rootkezelővel telepíti. */
final class SystemModule {
    interface Result { void done(boolean ok, String msg); }

    /** Igaz, ha a SiliCool már rendszeralkalmazásként van telepítve. */
    static boolean isSystem(Activity a) {
        return (a.getApplicationInfo().flags & ApplicationInfo.FLAG_SYSTEM) != 0;
    }

    /** Háttérszálon: modul ZIP készítése, telepítése root alatt. Az eredmény a főszálon érkezik. */
    static void install(final Activity a, final Result r) {
        new Thread(new Runnable() { @Override public void run() {
            final boolean[] ok = {false};
            final String[] msg = {""};
            File zip = new File(a.getCacheDir(), "silicool-system-module.zip");
            RootShell sh = null;
            try {
                ModuleZip.write(new File(a.getApplicationInfo().sourceDir), zip);
                sh = new RootShell("su", true);
                sh.open();
                List<String> out = sh.run(Modules.install(zip.getAbsolutePath()), 300000);
                ok[0] = out.contains("RC=0");
                StringBuilder s = new StringBuilder();
                for (String l : out.subList(Math.max(0, out.size() - 20), out.size())) if (!l.startsWith("RC=")) s.append(l).append('\n');
                msg[0] = s.toString().trim();
            } catch (Exception e) {
                msg[0] = e.getMessage() == null ? "" : e.getMessage();
            } finally {
                if (sh != null) sh.close();
                zip.delete();
            }
            a.runOnUiThread(new Runnable() { @Override public void run() { r.done(ok[0], msg[0]); } });
        } }).start();
    }
}
