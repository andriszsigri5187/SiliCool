package hu.andris.silicool;

import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import moe.shizuku.api.BinderContainer;

/** Ide küldi a Shizuku a kapcsolatot. Csak a rendszer-shell hívhatja (lásd a manifest engedélyét). */
public final class ShizukuProvider extends ContentProvider {
    @Override public boolean onCreate() { return true; }
    @Override public Bundle call(String method, String arg, Bundle extras) {
        if (!"sendBinder".equals(method) || extras == null) return null;
        extras.setClassLoader(BinderContainer.class.getClassLoader());
        BinderContainer c = extras.getParcelable("moe.shizuku.privileged.api.intent.extra.BINDER");
        if (c != null && c.binder != null) Shizuku.received(c.binder, getContext().getPackageName());
        return new Bundle();
    }
    @Override public Cursor query(Uri u, String[] p, String s, String[] a, String o) { return null; }
    @Override public String getType(Uri u) { return null; }
    @Override public Uri insert(Uri u, ContentValues v) { return null; }
    @Override public int delete(Uri u, String s, String[] a) { return 0; }
    @Override public int update(Uri u, ContentValues v, String s, String[] a) { return 0; }
}
