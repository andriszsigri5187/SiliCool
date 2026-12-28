package hu.andris.silicool;

import android.content.*;
import android.net.Uri;
import java.io.*;
import java.text.SimpleDateFormat;
import java.util.*;

/** Fájl mentése a Download/SiliCool/ mappába a rendszer médiatárán át; tárhely-engedély nem kell. */
final class Downloads {
    static String save(Context c, String prefix, String ext, String mime, String body) throws IOException {
        String name = prefix + "-" + new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.ROOT).format(new Date()) + ext;
        ContentValues v = new ContentValues();
        v.put("_display_name", name);
        v.put("mime_type", mime);
        v.put("relative_path", "Download/SiliCool");
        Uri u = c.getContentResolver().insert(Uri.parse("content://media/external/downloads"), v);
        if (u == null) throw new IOException("insert");
        try (OutputStream o = c.getContentResolver().openOutputStream(u)) { o.write(body.getBytes("UTF-8")); }
        return "Download/SiliCool/" + name;
    }
}
