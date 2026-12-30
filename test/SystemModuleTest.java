package hu.andris.silicool;

import java.io.*;
import java.util.zip.*;

/** A rendszeralkalmazás-modul ZIP-jének ellenőrzése: a meglévő Modules.inspect is elfogadja-e. */
public final class SystemModuleTest {
    static void check(boolean cond, String what) {
        if (!cond) throw new AssertionError(what);
        System.out.println("OK  " + what);
    }

    public static void main(String[] args) throws Exception {
        File dir = File.createTempFile("sysmod", "");
        dir.delete();
        dir.mkdirs();
        File apk = new File(dir, "fake.apk");
        byte[] payload = "PK-fake-apk-payload".getBytes("UTF-8");
        FileOutputStream fo = new FileOutputStream(apk);
        fo.write(payload);
        fo.close();

        File zip = new File(dir, "module.zip");
        ModuleZip.write(apk, zip);

        ZipFile z = new ZipFile(zip);
        try {
            check(z.getEntry("module.prop") != null, "module.prop van");
            check(z.getEntry("customize.sh") != null, "customize.sh van");
            check(z.getEntry("service.sh") != null, "service.sh van");
            check(z.getEntry("uninstall.sh") != null, "uninstall.sh van");
            check(z.getEntry(ModuleZip.APK) != null, "APK a system/app/SiliCool/ alatt van");

            InputStream in = z.getInputStream(z.getEntry(ModuleZip.APK));
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] b = new byte[4096];
            int n;
            while ((n = in.read(b)) != -1) bo.write(b, 0, n);
            in.close();
            check(java.util.Arrays.equals(bo.toByteArray(), payload), "az APK tartalma egyezik a forrással");
        } finally {
            z.close();
        }

        Modules.Module m = Modules.inspect(zip);
        check(ModuleZip.ID.equals(m.id), "Modules.inspect felismeri az azonosítót: " + m.id);
        check(ModuleZip.VER.equals(m.version), "verzió: " + m.version);
        check(m.installer, "a modul telepítőszkriptet jelez");
        check(m.boot, "a modul indítási szkriptet jelez");
        check(m.system, "a modul rendszerfájlt jelez");
        check(!Modules.conflicts(m), "nem ütközik a figyelmeztető névvel");

        String prop = ModuleZip.moduleProp();
        check(prop.contains("versionCode=" + ModuleZip.VERCODE + "\n"), "versionCode a module.prop-ban");
        check(ModuleZip.customize().contains("-lt 29"), "customize.sh ellenőrzi az Android 10+ verziót");
        check(!ModuleZip.customize().contains("/system/bin") && !ModuleZip.service().contains("mount "), "a szkriptek nem írják a /system-et");

        System.out.println("SystemModuleTest: minden ellenőrzés sikeres");
    }
}
