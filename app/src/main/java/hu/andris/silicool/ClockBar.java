package hu.andris.silicool;

import android.content.Context;
import android.graphics.*;
import android.view.View;

/** Élő órajel a 0 – gyári maximum skálán; a kiemelt sáv a most érvényes (módosított) min–max tartomány. */
final class ClockBar extends View {
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF r = new RectF();
    private final float dp;
    private float min, max, cur;

    ClockBar(Context c) { super(c); dp = c.getResources().getDisplayMetrics().density; }

    static float part(long v, long top) { return v <= 0 || top <= 0 ? 0 : Math.min(1f, v / (float) top); }

    void set(long min, long max, long cur, long top) {
        this.min = part(min, top); this.max = part(max, top); this.cur = part(cur, top);
        invalidate();
    }

    @Override protected void onMeasure(int w, int h) { setMeasuredDimension(MeasureSpec.getSize(w), (int) (18 * dp)); }

    private void bar(Canvas c, float a, float b, float half, int color) {
        float y = getHeight() / 2f, w = getWidth();
        p.setColor(color);
        r.set(a * w, y - half * dp, b * w, y + half * dp);
        c.drawRoundRect(r, half * dp, half * dp, p);
    }

    @Override protected void onDraw(Canvas c) {
        bar(c, 0, 1, 2, 0xFF33363D);
        if (max > min) bar(c, min, max, 5, (Theme.accent() & 0x00FFFFFF) | 0x66000000);
        if (cur > 0) bar(c, 0, cur, 2, Theme.accent());
        if (max > 0) {
            float w = getWidth(), x = Math.min(max * w, w - 2 * dp);
            p.setColor(Color.WHITE);
            c.drawRect(x - dp, 0, x + dp, getHeight(), p); // módosított maximum jele
        }
    }
}
