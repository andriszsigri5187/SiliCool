package hu.andris.silicool;

import android.app.AlertDialog;
import android.os.Bundle;
import android.view.*;
import android.widget.*;
import java.util.*;
import java.util.concurrent.*;

/** Az oldalsávból nyíló beépített eszközök kerete: fejléc, saját shell és háttérszál. */
abstract class ToolPage extends Page {
    static final int GRAY = 0xFFA4A9B4, GOOD = 0xFF4ADE80, WARN = 0xFFFBBF24, BAD = 0xFFFF6B6B;
    LinearLayout root;
    Controller ctl;
    private RootShell sh;
    private final ExecutorService q = Executors.newSingleThreadExecutor();
    boolean busy;

    interface Work<T> { T run(RootShell sh) throws Exception; }
    interface Done<T> { void got(T r); }

    abstract String title();
    abstract String subtitle();
    abstract int icon();
    abstract void fill();

    @Override protected void onCreate(Bundle b) {
        ctl = Controller.get(this); // nyelv
        Theme.load(getSharedPreferences("cc", 0));
        setTheme(Theme.style());
        super.onCreate(b);
        sh = Controller.shell(ctl.shizuku);
        getWindow().setStatusBarColor(Theme.bg());
        getWindow().setNavigationBarColor(Theme.bg());
        LinearLayout shell = col();
        shell.setFitsSystemWindows(true);
        shell.setBackground(Theme.background(this));
        ScrollView sv = new ScrollView(this);
        sv.setVerticalScrollBarEnabled(false);
        shell.addView(sv, new LinearLayout.LayoutParams(-1, 0, 1));
        root = col();
        root.setPadding(px(16), px(16), px(16), px(32));
        sv.addView(root);
        LinearLayout top = row(root), names = col();
        top.setGravity(Gravity.CENTER_VERTICAL);
        Button back = button("‹");
        back.setTextSize(24);
        back.setContentDescription(L.s("Vissza", "Back"));
        back.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { finish(); } });
        top.addView(back, new LinearLayout.LayoutParams(px(46), px(46)));
        ImageView i = new ImageView(this);
        i.setImageResource(icon());
        LinearLayout.LayoutParams ip = new LinearLayout.LayoutParams(px(46), px(46));
        ip.setMargins(px(12), 0, px(12), 0);
        top.addView(i, ip);
        names.addView(text(title(), 22, WHITE, true));
        names.addView(text(subtitle(), 13, GRAY, false));
        top.addView(names, new LinearLayout.LayoutParams(0, -2, 1));
        fill();
        setContentView(shell);
    }
    @Override protected void onDestroy() {
        final RootShell s = sh;
        q.execute(new Runnable() { @Override public void run() { s.close(); } });
        q.shutdown();
        super.onDestroy();
    }

    /** Háttérben futtat; az eredmény vagy a hiba szövege a felület szálán érkezik. */
    <T> void go(final Work<T> w, final Done<T> ok, final Done<String> bad) {
        if (q.isShutdown()) return;
        q.execute(new Runnable() { @Override public void run() {
            T r = null; String e = null;
            try { r = w.run(sh); } catch (Exception x) { e = x.getMessage() == null ? x.getClass().getSimpleName() : x.getMessage(); }
            final T res = r; final String err = e;
            runOnUiThread(new Runnable() { @Override public void run() { if (isDestroyed()) return; if (err == null) ok.got(res); else bad.got(err); } });
        } });
    }
    void tell(String title, String body) { if (!isFinishing()) new AlertDialog.Builder(this).setTitle(title).setMessage(body).setPositiveButton(L.s("Rendben", "OK"), null).show(); }
    void toast(String s) { Toast.makeText(this, s, Toast.LENGTH_LONG).show(); }
    Button add(LinearLayout parent, String s, boolean main, final Runnable r) {
        Button b = button(s);
        paint(b, main);
        parent.addView(b, wide());
        b.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (busy) toast(L.s("Egy pillanat, még dolgozom", "One moment, still working")); else r.run(); } });
        return b;
    }
}
