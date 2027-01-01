package hu.andris.silicool;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.*;
import android.graphics.drawable.GradientDrawable;
import android.view.*;
import android.widget.*;

/** A 4.0-s felület elemei: menüsorok, gyorsgombok, gyűrű és élő grafikon. Csak kinézet, logika nincs benne. */
final class Ui4 {
    private static final int WHITE = 0xFFFFFFFF, SOFT = 0xFFB4B8C2;

    static ImageView icon(Page a, int res, int color) {
        ImageView i = new ImageView(a);
        i.setImageResource(res);
        i.setImageTintList(ColorStateList.valueOf(color));
        return i;
    }

    static void frame(Page a, View v, boolean on) {
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TL_BR, on
                ? new int[]{(Theme.solid() & 0x00FFFFFF) | 0xB3000000, (Theme.solid() & 0x00FFFFFF) | 0x40000000}
                : Theme.gray ? new int[]{0xF0333641, 0xF0262832} : new int[]{0xD2171419, 0xBE0B0A0E});
        g.setCornerRadius(a.px(16));
        g.setStroke(a.px(1), on ? (Theme.accent() & 0x00FFFFFF) | 0xFF000000 : Theme.CARD_STROKE);
        v.setBackground(g);
    }

    /** Ikon halvány színes körben: a sorok és a kártyák így jobban elkülönülnek. */
    static View badge(Page a, int res, int size) {
        FrameLayout f = new FrameLayout(a);
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor((Theme.accent() & 0x00FFFFFF) | 0x2A000000);
        f.setBackground(g);
        int in = Math.round(size * 0.55f);
        f.addView(icon(a, res, Theme.accent()), new FrameLayout.LayoutParams(a.px(in), a.px(in), Gravity.CENTER));
        return f;
    }

    /** Egy menüsor: ikon, cím, alcím, a végén nyíl vagy saját elem. Az alcím a visszaadott tömb második eleme. */
    static final class Row {
        LinearLayout view;
        TextView title, sub, end;
    }

    static Row row(Page a, LinearLayout parent, int res, String title, String subtitle, final Runnable tap) {
        Row r = new Row();
        r.view = new LinearLayout(a);
        r.view.setGravity(Gravity.CENTER_VERTICAL);
        r.view.setPadding(a.px(14), a.px(12), a.px(14), a.px(12));
        frame(a, r.view, false);
        r.view.addView(badge(a, res, 40), new LinearLayout.LayoutParams(a.px(40), a.px(40)));
        LinearLayout t = a.col();
        t.setPadding(a.px(14), 0, a.px(8), 0);
        t.addView(r.title = a.text(title, 16, WHITE, true));
        t.addView(r.sub = a.text(subtitle, 12, SOFT, false));
        r.view.addView(t, new LinearLayout.LayoutParams(0, -2, 1));
        r.view.addView(r.end = a.text("›", 22, SOFT, false));
        if (tap != null) r.view.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tap.run(); } });
        parent.addView(r.view, a.wide());
        return r;
    }

    /** Kapcsoló kinézet a sor végén. */
    static void toggle(Page a, Row r, boolean on) {
        r.end.setText(on ? "BE" : "KI");
        if (L.en || L.es) r.end.setText(on ? "ON" : "OFF");
        r.end.setTextSize(12);
        r.end.setTypeface(Typeface.DEFAULT_BOLD);
        r.end.setTextColor(WHITE);
        r.end.setPadding(a.px(12), a.px(5), a.px(12), a.px(5));
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(a.px(14));
        g.setColor(on ? Theme.solid() : 0x33FFFFFF);
        r.end.setBackground(g);
    }

    /** Négyzetes gyorsgomb a kezdőlapon. */
    static void tile(Page a, LinearLayout row, int res, String name, final Runnable tap) {
        LinearLayout t = a.col();
        t.setGravity(Gravity.CENTER);
        t.setPadding(a.px(4), a.px(12), a.px(4), a.px(10));
        frame(a, t, false);
        t.addView(icon(a, res, Theme.accent()), new LinearLayout.LayoutParams(a.px(28), a.px(28)));
        TextView n = a.text(name, 12, WHITE, false);
        n.setGravity(Gravity.CENTER);
        n.setSingleLine(true);
        t.addView(n);
        t.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { tap.run(); } });
        row.addView(t, a.weight());
    }

    /** Kis mérőkártya a gyűrű mellett. */
    static TextView stat(Page a, LinearLayout column, int res, String name) {
        LinearLayout s = new LinearLayout(a);
        s.setGravity(Gravity.CENTER_VERTICAL);
        s.setPadding(a.px(10), a.px(10), a.px(10), a.px(10));
        frame(a, s, false);
        s.addView(badge(a, res, 36), new LinearLayout.LayoutParams(a.px(36), a.px(36)));
        LinearLayout t = a.col();
        t.setPadding(a.px(10), 0, 0, 0);
        t.addView(a.text(name, 11, SOFT, false));
        TextView v = a.text("–", 14, WHITE, true);
        v.setSingleLine(true);
        t.addView(v);
        s.addView(t);
        LinearLayout.LayoutParams p = a.wide();
        p.topMargin = a.px(6);
        column.addView(s, p);
        return v;
    }

    /** Százalékos gyűrű; -1 = nincs adat. */
    static final class Ring extends View {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private int value = -1;
        private final String caption;
        Ring(Context c, String caption) { super(c); this.caption = caption; }
        void set(int v) { if (v != value) { value = v; setContentDescription(caption + " " + (v < 0 ? "–" : v + "%")); invalidate(); } }
        @Override protected void onDraw(Canvas c) {
            float d = getResources().getDisplayMetrics().density, w = getWidth(), h = getHeight();
            float s = Math.min(w, h), stroke = 13 * d, rad = s / 2 - stroke, x = w / 2, y = h / 2;
            RectF o = new RectF(x - rad, y - rad, x + rad, y + rad);
            p.setShader(null);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(stroke);
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setColor(0x26FFFFFF);
            c.drawArc(o, 135, 270, false, p);
            if (value > 0) {
                p.setColor((Theme.accent() & 0x00FFFFFF) | 0x55000000);
                p.setStrokeWidth(stroke * 1.7f);
                c.drawArc(o, 135, 2.7f * Math.min(100, value), false, p);
                p.setColor(Theme.accent());
                p.setStrokeWidth(stroke);
                c.drawArc(o, 135, 2.7f * Math.min(100, value), false, p);
            }
            p.setStyle(Paint.Style.FILL);
            p.setTextAlign(Paint.Align.CENTER);
            p.setColor(WHITE);
            p.setTypeface(Typeface.DEFAULT_BOLD);
            p.setTextSize(rad * .55f);
            c.drawText(value < 0 ? "–" : value + "%", x, y + rad * .12f, p);
            p.setTypeface(Typeface.DEFAULT);
            p.setColor(SOFT);
            p.setTextSize(12 * d);
            c.drawText(caption, x, y + rad * .42f, p);
        }
    }

    /** A CPU és a GPU terhelésének utolsó mérései. */
    static final class LoadChart extends View {
        private static final int N = 60, GPU = 0xFF8B93FF;
        private final int[] cpu = new int[N], gpu = new int[N];
        private int size;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        LoadChart(Context c) { super(c); }
        void add(int c, int g) {
            if (size == N) { System.arraycopy(cpu, 1, cpu, 0, N - 1); System.arraycopy(gpu, 1, gpu, 0, N - 1); size--; }
            cpu[size] = c; gpu[size] = g; size++;
            invalidate();
        }
        @Override protected void onDraw(Canvas c) {
            float d = getResources().getDisplayMetrics().density;
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(d);
            p.setColor(0x1FFFFFFF);
            for (int i = 1; i < 4; i++) c.drawLine(0, getHeight() * i / 4f, getWidth(), getHeight() * i / 4f, p);
            line(c, cpu, Theme.accent(), d);
            line(c, gpu, GPU, d);
        }
        private void line(Canvas c, int[] v, int color, float d) {
            path.rewind();
            boolean pen = false;
            for (int i = 0; i < size; i++) {
                if (v[i] < 0) { pen = false; continue; }
                float x = getWidth() * i / (float) (N - 1), y = getHeight() - 2 * d - (getHeight() - 4 * d) * Math.min(100, v[i]) / 100f;
                if (pen) path.lineTo(x, y); else path.moveTo(x, y);
                pen = true;
            }
            p.setColor(color);
            p.setStrokeWidth(2 * d);
            c.drawPath(path, p);
        }
    }
}
