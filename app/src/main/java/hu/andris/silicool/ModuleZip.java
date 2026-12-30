package hu.andris.silicool;

import java.io.*;
import java.util.zip.*;

/**
 * A rendszeralkalmazás-modul ZIP-je: Magisk-modul, ami a SiliCool APK-t a system/app/SiliCool/ alá teszi.
 * Systemless: a Magisk csatolja, a /system partíciót nem írjuk. Android-függőség nélkül, teszthez is.
 */
final class ModuleZip {
    static final String ID = "silicool_system";
    static final String PKG = "hu.andris.silicool";
    static final String VER = "4.200.1.0.BETA";
    static final int VERCODE = 83;
    static final String APK = "system/app/SiliCool/SiliCool.apk";
    static final String LOG = "/data/adb/silicool/log.txt";

    static String moduleProp() {
        return "id=" + ID + "\n"
            + "name=SiliCool rendszeralkalmazás\n"
            + "version=" + VER + "\n"
            + "versionCode=" + VERCODE + "\n"
            + "author=andriszsigri5187\n"
            + "description=A SiliCool rendszeralkalmazásként fut (systemless, a /system nincs átírva). Eltávolítás: töröld a modult a rootkezelőben.\n";
    }

    static String customize() {
        return "if [ \"$API\" -lt 29 ]; then abort \"! Android 10 vagy újabb kell.\"; fi\n"
            + "REPLACE=\"/system/app/SiliCool\"\n"
            + "ui_print \"- SiliCool rendszeralkalmazás telepítése\"\n"
            + "mkdir -p /data/adb/silicool\n"
            + "echo \"$(date) install API=$API\" >> " + LOG + "\n"
            + "set_perm_recursive $MODPATH/system/app/SiliCool 0 0 0755 0644\n";
    }

    static String service() {
        return "#!/system/bin/sh\n"
            + "until [ \"$(getprop sys.boot_completed)\" = 1 ]; do sleep 5; done\n"
            + "mkdir -p /data/adb/silicool\n"
            + "echo \"$(date) boot: $(pm path " + PKG + " 2>/dev/null)\" >> " + LOG + "\n";
    }

    static String uninstall() {
        return "#!/system/bin/sh\n"
            + "echo \"$(date) uninstall\" >> " + LOG + "\n";
    }

    /** Összeállítja a modul ZIP-et a megadott APK-ból. */
    static void write(File apk, File out) throws IOException {
        ZipOutputStream z = new ZipOutputStream(new BufferedOutputStream(new FileOutputStream(out)));
        try {
            text(z, "module.prop", moduleProp());
            text(z, "customize.sh", customize());
            text(z, "service.sh", service());
            text(z, "uninstall.sh", uninstall());
            z.putNextEntry(new ZipEntry(APK));
            InputStream in = new FileInputStream(apk);
            try {
                byte[] b = new byte[65536];
                int n;
                while ((n = in.read(b)) != -1) z.write(b, 0, n);
            } finally {
                in.close();
            }
            z.closeEntry();
        } finally {
            z.close();
        }
    }

    private static void text(ZipOutputStream z, String name, String s) throws IOException {
        z.putNextEntry(new ZipEntry(name));
        z.write(s.getBytes("UTF-8"));
        z.closeEntry();
    }
}
