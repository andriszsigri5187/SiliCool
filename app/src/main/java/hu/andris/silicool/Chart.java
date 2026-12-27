package hu.andris.silicool;

import android.content.Context;
import android.graphics.*;
import android.view.View;
import java.util.List;

/** Hőfok (piros, °C) és sebesség (fehér, %) közös 0–100-as skálán. */
final class Chart extends View {
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private final float dp;
    Stress.Stats stats;

    Chart(Context c) { super(c); dp = c.getResources().getDisplayMetrics().density; }
    @Override protected void onMeasure(int w, int h) { setMeasuredDimension(MeasureSpec.getSize(w), (int) (170 * dp)); }

    private float y(float v) { float m = 8 * dp; return m + (getHeight() - 2 * m) * (1 - Math.max(0, Math.min(100, v)) / 100f); }

    private void line(Canvas c, List<Float> l, int color) {
        if (l.size() < 2) return;
        float left = 30 * dp, w = getWidth() - left - 4 * dp;
        path.reset();
        boolean pen = false;
        for (int i = 0; i < l.size(); i++) {
            if (Float.isNaN(l.get(i))) { pen = false; continue; } // hiányzó mérés: szakadás, nem nulla
            float x = left + w * i / (l.size() - 1);
            if (!pen) path.moveTo(x, y(l.get(i))); else path.lineTo(x, y(l.get(i)));
            pen = true;
        }
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setStrokeWidth(2.5f * dp);
        p.setColor(color);
        c.drawPath(path, p);
    }
    @Override protected void onDraw(Canvas c) {
        p.setTextSize(11 * dp);
        for (int v = 0; v <= 100; v += 25) {
            p.setStyle(Paint.Style.FILL);
            p.setColor(0xFFA4A9B4);
            c.drawText(String.valueOf(v), 0, y(v) + 4 * dp, p);
            p.setStrokeWidth(dp);
            p.setColor(0xFF2A2D33);
            c.drawLine(30 * dp, y(v), getWidth(), y(v), p);
        }
        if (stats == null) return;
        line(c, stats.speed, 0xFFFFFFFF);
        line(c, stats.temp, 0xFFFF3B3B);
    }
}
