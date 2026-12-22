package hu.andris.silicool;

import android.content.SharedPreferences;
import android.graphics.*;
import android.graphics.drawable.Drawable;

/** Kiemelőszín és háttér. A figyelmeztetések és a hőfok mindig piros marad, mert ott a színnek jelentése van. */
final class Theme {
    /** Élénk szín vonalakhoz és címekhez. */
    static final int[] BRIGHT = {0xFFFF3B3B, 0xFFA78BFA, 0xFF38BDF8, 0xFF34D399, 0xFFFF4FB0, 0xFFFACC15};
    /** Sötétebb változat gombokhoz, amin a fehér felirat is jól olvasható. */
    private static final int[] SOLID = {0xFFC92A2A, 0xFF6D3FE0, 0xFF0A78B5, 0xFF0B7F56, 0xFFC2247F, 0xFF8F6A00};
    private static final int[] STYLE = {R.style.App, R.style.App_Purple, R.style.App_Blue, R.style.App_Green, R.style.App_Pink, R.style.App_Yellow};
    static int color;
    static boolean gray;

    static void load(SharedPreferences p) {
        color = Math.max(0, Math.min(BRIGHT.length - 1, p.getInt("themeColor", 0)));
        gray = p.getBoolean("themeGray", false);
    }
    static String name(int i) {
        return i == 0 ? L.s("Piros", "Red") : i == 1 ? L.s("Lila", "Purple") : i == 2 ? L.s("Kék", "Blue") : i == 3 ? L.s("Zöld", "Green") : i == 4 ? L.s("Rózsaszín", "Pink") : L.s("Sárga", "Yellow");
    }
    static int accent() { return BRIGHT[color]; }
    static int solid() { return SOLID[color]; }
    static int style() { return STYLE[color]; }
    static int bg(boolean gray) { return gray ? 0xFF1B1D25 : 0xFF000000; }
    static int bg() { return bg(gray); }

    /** Háttér két elmosott fényfolttal: jobb felül és bal alul. */
    static Drawable background() {
        final int base = bg(), glow = accent() & 0x00FFFFFF;
        return new Drawable() {
            private final Paint a = new Paint(Paint.DITHER_FLAG), b = new Paint(Paint.DITHER_FLAG);
            @Override protected void onBoundsChange(Rect r) {
                float w = Math.max(1, r.width()), h = r.height();
                a.setShader(new RadialGradient(w * .95f, h * .10f, w * .95f, new int[]{0xA6000000 | glow, 0x4D000000 | glow, glow}, new float[]{0, .5f, 1}, Shader.TileMode.CLAMP));
                b.setShader(new RadialGradient(0, h * .95f, w * .75f, new int[]{0x80000000 | glow, 0x30000000 | glow, glow}, new float[]{0, .5f, 1}, Shader.TileMode.CLAMP));
            }
            @Override public void draw(Canvas c) {
                c.drawColor(base);
                c.drawRect(getBounds(), a);
                c.drawRect(getBounds(), b);
            }
            @Override public void setAlpha(int v) { }
            @Override public void setColorFilter(ColorFilter f) { }
            @Override public int getOpacity() { return PixelFormat.OPAQUE; }
        };
    }
}
