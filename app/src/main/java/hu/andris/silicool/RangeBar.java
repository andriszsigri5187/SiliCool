package hu.andris.silicool;

import android.content.Context;
import android.graphics.*;
import android.view.MotionEvent;
import android.view.View;

/** Kétfogantyús csúszka: bal = minimum, jobb = maximum. Csak a listaindexeken áll meg. */
final class RangeBar extends View {
    interface OnChange { void changed(); }
    int count = 2, floor, lo, hi = 1;
    OnChange listener;
    private int active; // 1 = min, 2 = max
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float dp;

    RangeBar(Context c) { super(c); dp = c.getResources().getDisplayMetrics().density; }

    void setup(int count, int floor) { this.count = count; this.floor = floor; }
    void set(int lo, int hi) { if (active == 0) { this.lo = lo; this.hi = hi; invalidate(); } }

    private float x(int i) { float m = 14 * dp; return m + (getWidth() - 2 * m) * i / (count - 1); }

    @Override protected void onMeasure(int w, int h) { setMeasuredDimension(MeasureSpec.getSize(w), (int) (48 * dp)); }

    @Override protected void onDraw(Canvas c) {
        float y = getHeight() / 2f, a = x(lo), b = x(hi);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeWidth(6 * dp);
        p.setColor(0xFF33363D);
        c.drawLine(x(0), y, x(count - 1), y, p);
        p.setColor(isEnabled() ? Theme.accent() : 0xFF666666);
        c.drawLine(a, y, b, y, p);
        p.setColor(0xFFB9BEC8);
        c.drawCircle(a, y, (active == 1 ? 12 : 9) * dp, p);
        p.setColor(Color.WHITE);
        c.drawCircle(b, y, (active == 2 ? 14 : 11) * dp, p);
    }

    @Override public boolean onTouchEvent(MotionEvent e) {
        if (!isEnabled()) return false;
        int act = e.getActionMasked();
        if (act == MotionEvent.ACTION_DOWN) {
            float da = Math.abs(e.getX() - x(lo)), db = Math.abs(e.getX() - x(hi));
            if (Math.min(da, db) > 32 * dp) return false; // görgetés közben ne ugorjon az érték
            active = da == db ? (e.getX() < x(lo) ? 1 : 2) : da < db ? 1 : 2;
            getParent().requestDisallowInterceptTouchEvent(true);
        } else if (act == MotionEvent.ACTION_MOVE && active != 0) {
            int i = Math.round((e.getX() - x(0)) / (x(count - 1) - x(0)) * (count - 1));
            i = Math.max(0, Math.min(count - 1, i));
            if (active == 1) lo = Math.min(i, hi); else hi = Math.max(Math.max(i, lo), floor);
            if (listener != null) listener.changed();
        } else if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) active = 0;
        invalidate();
        return true;
    }
}
