package hu.andris.silicool;

import android.content.Context;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.widget.Toast;

/** Indításkor ellenőrzi, hogy a telepített APK a kiadási kulcsunkkal van-e aláírva. Root mellett csak visszatartás, nem biztonság. */
final class Integrity {
    private Integrity() {}

    /** true, ha a kulcs egyezik. Ha az aláírást nem lehet olvasni, engedi: ne zárjon ki valódi felhasználót egy furcsa ROM-on. */
    static boolean genuine(Context c) {
        try {
            Signature[] s = c.getPackageManager()
                .getPackageInfo(c.getPackageName(), PackageManager.GET_SIGNATURES).signatures;
            if (s == null || s.length != 1) return false;
            return Sig.trusted(Sig.sha256Hex(s[0].toByteArray()));
        } catch (Exception e) {
            return true;
        }
    }

    static void refuse(Context c) {
        Toast.makeText(c, L.s3(
            "Ez a SiliCool nem a hivatalos kiadás, ezért nem indul el. Töltsd le a GitHubról.",
            "This SiliCool is not the official release, so it will not start. Download it from GitHub.",
            "Este SiliCool no es la versión oficial, por eso no se inicia. Descárgalo desde GitHub."),
            Toast.LENGTH_LONG).show();
    }
}
