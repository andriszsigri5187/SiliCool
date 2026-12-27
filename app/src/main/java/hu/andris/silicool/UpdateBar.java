package hu.andris.silicool;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;

/** Animált haladásjelző: a kitöltés simán csúszik az új értékre, mint a rendszer frissítőjében. */
final class UpdateBar extends View {
    private final Paint track = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF r = new RectF();
    private float shown;               // 0..1, az aktuálisan látszó kitöltés
    private ValueAnimator anim;

    UpdateBar(Context c) {
        super(c);
        track.setColor(0x33FFFFFF);
        fill.setColor(Theme.accent());
        setMinimumHeight((int) (c.getResources().getDisplayMetrics().density * 8));
    }

    /** Új érték: 0–100. A kitöltés animálva megy oda. */
    void setPercent(int p) {
        float to = Math.max(0, Math.min(100, p)) / 100f;
        if (anim != null) anim.cancel();
        anim = ValueAnimator.ofFloat(shown, to);
        anim.setDuration(350);
        anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override public void onAnimationUpdate(ValueAnimator a) {
                shown = (Float) a.getAnimatedValue();
                invalidate();
            }
        });
        anim.start();
    }

    @Override protected void onDraw(Canvas canvas) {
        float h = getHeight(), w = getWidth(), rad = h / 2f;
        r.set(0, 0, w, h);
        canvas.drawRoundRect(r, rad, rad, track);
        if (shown > 0) {
            r.set(0, 0, Math.max(h, w * shown), h);
            canvas.drawRoundRect(r, rad, rad, fill);
        }
    }
}
