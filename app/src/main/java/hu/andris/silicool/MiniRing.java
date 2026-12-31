package hu.andris.silicool;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;

/** Körös mérő a főoldalhoz: a kitöltött ív a százalékot mutatja, a közepén a szám. -1 esetén „–”. */
final class MiniRing extends View {
    private final Paint track = new Paint(Paint.ANTI_ALIAS_FLAG), arc = new Paint(Paint.ANTI_ALIAS_FLAG), txt = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF box = new RectF();
    private final float stroke;
    private int pct = -1;

    MiniRing(Context c, int accent) {
        super(c);
        float d = c.getResources().getDisplayMetrics().density;
        stroke = 9f * d;
        track.setStyle(Paint.Style.STROKE);
        track.setStrokeWidth(stroke);
        track.setColor(0x22FFFFFF);
        arc.setStyle(Paint.Style.STROKE);
        arc.setStrokeCap(Paint.Cap.ROUND);
        arc.setStrokeWidth(stroke);
        arc.setColor(accent);
        txt.setColor(0xFFFFFFFF);
        txt.setTextAlign(Paint.Align.CENTER);
        txt.setFakeBoldText(true);
        txt.setTextSize(15f * d);
    }

    void set(int p) {
        if (p == pct) return;
        pct = p;
        setContentDescription(pct < 0 ? "–" : pct + "%");
        invalidate();
    }

    @Override protected void onDraw(Canvas cv) {
        float w = getWidth(), h = getHeight(), inset = stroke / 2f + 2f;
        box.set(inset, inset, w - inset, h - inset);
        cv.drawArc(box, 0, 360, false, track);
        if (pct >= 0) cv.drawArc(box, -90, Math.min(100, pct) * 3.6f, false, arc);
        String s = pct < 0 ? "–" : pct + "%";
        cv.drawText(s, w / 2f, h / 2f - (txt.descent() + txt.ascent()) / 2f, txt);
    }
}
