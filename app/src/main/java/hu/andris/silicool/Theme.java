package hu.andris.silicool;

import android.content.SharedPreferences;
import android.graphics.*;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;

/** Kiemelőszín és háttér. 5.0: a piros helyett navy-kék és lila árnyalatok. A figyelmeztetések a lila/sárga árnyalatokat használják. */
final class Theme {
    /** Élénk szín vonalakhoz és címekhez. */
    static final int[] BRIGHT = {0xFFFF3B3B, 0xFFA78BFA, 0xFF38BDF8, 0xFF34D399, 0xFFFF9F0A, 0xFFFACC15};
    /** Vöröses-lila kártyakeret (5.0 vizuális rendszer): vékony, finom fényű. */
    static final int CARD_STROKE = 0x80B03A6E;
    /** Sötétebb változat gombokhoz, amin a fehér felirat is jól olvasható. */
    private static final int[] SOLID = {0xFFC92A2A, 0xFF6D3FE0, 0xFF0A78B5, 0xFF0B7F56, 0xFFC2690A, 0xFF8F6A00};
    private static final int[] STYLE = {R.style.App, R.style.App_Purple, R.style.App_Blue, R.style.App_Green, R.style.App_Pink, R.style.App_Yellow};
    /** Pro-témák (arany, ezüst). Külön tömb és külön mentés, így a coin-vásárolt témák indexe nem változik. */
    static final int[] PRO_BRIGHT = {0xFFF5C451, 0xFFCBD5E1};
    private static final int[] PRO_SOLID = {0xFF9A7408, 0xFF475569};
    private static final int[] PRO_STYLE = {R.style.App_Yellow, R.style.App};
    static int color;
    static boolean gray;
    /** Megjelenési stílus: 0 = SiliCool 2.x Classic (sima háttér), 1 = 4.0 Classic (jelenlegi), 2 = 4.1 Neon (erős neon-keret). Csak a külső kinézet változik. */
    static int skin = 1;
    /** Titkos színséma: a Rendszerinformáció oldalon hétszeri koppintással. Csak megjelenítés. */
    static boolean secret;
    private static final int SECRET_BRIGHT = 0xFF00E5A0, SECRET_SOLID = 0xFF00805A;
    /** Igaz, ha van érvényes Pro-licenc. Licenc nélkül a Pro-témák zárva maradnak. */
    static boolean proOn;
    /** Igaz, ha a Pro-témák választhatók (licenc vagy ingyenes időszak). */
    static boolean proUnlocked() { return proOn || Coins.ALL_FREE; }
    /** A választott Pro-téma indexe, vagy -1, ha nincs (vagy nincs licenc). */
    static int proColor = -1;

    static void load(SharedPreferences p) {
        // 5.0 PRE-BETA: egyszeri átállás a piros neon alapra (a felhasználó későbbi választása érintetlen)
        if (!p.getBoolean("v51red", false)) p.edit().putInt("themeColor", 0).putBoolean("v51red", true).apply();
        color = Math.max(0, Math.min(BRIGHT.length - 1, p.getInt("themeColor", 0)));
        gray = p.getBoolean("themeGray", false);
        skin = Math.max(0, Math.min(2, p.getInt("skin", 1)));
        secret = p.getBoolean("secretColor", false);
        proOn = Entitlement.pkg(p.getString("proToken", null), System.currentTimeMillis() / 1000L, Entitlement.PUBLIC_KEY) != null || ProCode.accepted(p);
        proColor = proUnlocked() ? p.getInt("themePro", -1) : -1;
        if (proColor >= PRO_BRIGHT.length) proColor = -1;
    }
    static String proName(int i) {
        return i == 0 ? L.s("Arany", "Gold") : L.s("Ezüst", "Silver");
    }
    static String name(int i) {
        return i == 0 ? L.s("Piros", "Red") : i == 1 ? L.s("Lila", "Purple") : i == 2 ? L.s("Kék", "Blue") : i == 3 ? L.s("Zöld", "Green") : i == 4 ? L.s("Narancs", "Orange") : L.s("Sárga", "Yellow");
    }
    static int accent() { if (secret) return SECRET_BRIGHT; return proColor >= 0 ? PRO_BRIGHT[proColor] : BRIGHT[color]; }
    static int solid() { if (secret) return SECRET_SOLID; return proColor >= 0 ? PRO_SOLID[proColor] : SOLID[color]; }
    static int style() { if (secret) return R.style.App_Green; return proColor >= 0 ? PRO_STYLE[proColor] : STYLE[color]; }
    static int bg(boolean gray) { return gray ? 0xFF1B1D25 : 0xFF0B0B0F; }
    static int bg() { return bg(gray); }

    /** Háttér két elmosott fényfolttal: jobb felül és bal alul. */
    /** 5.0: az app háttere a fekete-vörös háttérkép sötét átfedéssel; a skin 0 sima színt kap. */
    static Drawable background(android.content.Context c) {
        if (skin == 0) return new ColorDrawable(bg());
        return c.getResources().getDrawable(R.drawable.bg_app);
    }

    static Drawable background() {
        if (skin == 0) return new ColorDrawable(bg());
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
