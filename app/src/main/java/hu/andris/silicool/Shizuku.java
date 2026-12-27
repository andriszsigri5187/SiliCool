package hu.andris.silicool;

import android.os.*;
import java.io.*;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/**
 * Kis Shizuku-kliens a hivatalos Shizuku-API (MIT, RikkaW) protokollja alapján.
 * A hívásszámok az IShizukuService.aidl / IRemoteProcess.aidl fájlokból jönnek (azonosító + 1).
 */
final class Shizuku {
    private static final String SERVICE = "moe.shizuku.server.IShizukuService", PROCESS = "moe.shizuku.server.IRemoteProcess", APP = "moe.shizuku.server.IShizukuApplication";
    private static final int NEW_PROCESS = 8, REQUEST_PERMISSION = 15, CHECK_PERMISSION = 16, ATTACH = 18;
    private static volatile IBinder binder;
    private static volatile CountDownLatch answer;
    private static volatile boolean allowed;

    private static final Binder CLIENT = new Binder() {
        { attachInterface(null, APP); }
        @Override protected boolean onTransact(int code, Parcel data, Parcel reply, int flags) throws RemoteException {
            if (code == 2) { data.enforceInterface(APP); return true; } // bindApplication: az adatait nem használjuk
            if (code == 3) { // dispatchRequestPermissionResult
                data.enforceInterface(APP);
                data.readInt();
                Bundle b = data.readInt() != 0 ? Bundle.CREATOR.createFromParcel(data) : null;
                allowed = b != null && b.getBoolean("shizuku:request-permission-reply-allowed", false);
                CountDownLatch l = answer;
                if (l != null) l.countDown();
                return true;
            }
            return super.onTransact(code, data, reply, flags);
        }
    };

    private interface Args { void write(Parcel p); }

    private static Parcel call(IBinder b, String iface, int code, Args a) throws RemoteException {
        Parcel d = Parcel.obtain(), r = Parcel.obtain();
        try {
            d.writeInterfaceToken(iface);
            if (a != null) a.write(d);
            if (!b.transact(code, d, r, 0)) throw new RemoteException(L.s("nem támogatott hívás: ", "unsupported call: ") + code);
            r.readException();
            return r;
        } catch (RemoteException e) { r.recycle(); throw e; }
        catch (RuntimeException e) { r.recycle(); throw e; }
        finally { d.recycle(); }
    }

    static void received(final IBinder b, final String pkg) {
        IBinder old = binder;
        if (old != null && old.pingBinder()) return;
        try {
            call(b, SERVICE, ATTACH, new Args() { @Override public void write(Parcel p) {
                Bundle args = new Bundle();
                args.putInt("shizuku:attach-api-version", 13);
                args.putString("shizuku:attach-package-name", pkg);
                p.writeStrongBinder(CLIENT);
                p.writeInt(1);
                args.writeToParcel(p, 0);
            } }).recycle();
            binder = b;
        } catch (RemoteException e) { binder = null; }
        catch (RuntimeException e) { binder = null; }
    }

    /** Megvárja a kapcsolatot és az engedélyt, majd elindít egy shellt a Shizuku jogaival. Háttérszálról hívandó. */
    static java.lang.Process openShell() throws RootShell.ShellException {
        try {
            for (int i = 0; i < 30 && (binder == null || !binder.pingBinder()); i++) Thread.sleep(100);
            IBinder b = binder;
            if (b == null || !b.pingBinder())
                throw new RootShell.ShellException(L.s("A Shizuku nem fut, vagy túl régi. Nyisd meg a Shizuku appot, indítsd el a szolgáltatást, aztán kapcsolódj újra.", "Shizuku is not running, or it is too old. Open the Shizuku app, start the service, then reconnect."));
            Parcel r = call(b, SERVICE, CHECK_PERMISSION, null);
            boolean ok = r.readInt() != 0;
            r.recycle();
            if (!ok) {
                allowed = false;
                CountDownLatch l = new CountDownLatch(1);
                answer = l;
                call(b, SERVICE, REQUEST_PERMISSION, new Args() { @Override public void write(Parcel p) { p.writeInt(1); } }).recycle();
                if (!l.await(60, TimeUnit.SECONDS)) throw new RootShell.ShellException(L.s("Nem jött válasz a Shizuku engedélykérésére. Próbáld újra.", "No answer to the Shizuku permission request. Try again."));
                if (!allowed) throw new RootShell.ShellException(L.s("A Shizuku-hozzáférés meg lett tagadva. A Shizuku appban, az engedélyezett appoknál kapcsold be.", "Shizuku access was denied. Turn it on under authorized apps in Shizuku."));
            }
            r = call(b, SERVICE, NEW_PROCESS, new Args() { @Override public void write(Parcel p) {
                p.writeStringArray(new String[]{"sh"});
                p.writeStringArray(null);
                p.writeString(null);
            } });
            IBinder proc = r.readStrongBinder();
            r.recycle();
            if (proc == null) throw new RootShell.ShellException(L.s("A Shizuku nem tudott parancssort indítani.", "Shizuku could not start a shell."));
            return new Remote(proc);
        } catch (InterruptedException e) { throw new RootShell.ShellException(L.s("Megszakítva.", "Interrupted.")); }
        catch (RemoteException e) { throw new RootShell.ShellException(L.s("Megszakadt a kapcsolat a Shizukuval.", "Lost the connection to Shizuku.")); }
        catch (RuntimeException e) { throw new RootShell.ShellException(L.s("A Shizuku visszautasította a kérést: ", "Shizuku rejected the request: ") + e.getMessage()); }
    }

    private static final class Remote extends java.lang.Process {
        private final IBinder p;
        private final OutputStream out;
        private final InputStream in;
        Remote(IBinder p) throws RemoteException {
            this.p = p;
            out = new ParcelFileDescriptor.AutoCloseOutputStream(fd(1));
            in = new ParcelFileDescriptor.AutoCloseInputStream(fd(2));
        }
        private ParcelFileDescriptor fd(int code) throws RemoteException {
            Parcel r = call(p, PROCESS, code, null);
            try {
                if (r.readInt() == 0) throw new RemoteException("nincs adatcsatorna");
                return ParcelFileDescriptor.CREATOR.createFromParcel(r);
            } finally { r.recycle(); }
        }
        @Override public OutputStream getOutputStream() { return out; }
        @Override public InputStream getInputStream() { return in; }
        @Override public InputStream getErrorStream() { return new ByteArrayInputStream(new byte[0]); }
        @Override public int waitFor() { return 0; }
        @Override public int exitValue() { return 0; }
        @Override public void destroy() {
            try { call(p, PROCESS, 6, null).recycle(); } catch (RemoteException ignored) { } catch (RuntimeException ignored) { }
            try { in.close(); } catch (IOException ignored) { }
        }
    }
}
