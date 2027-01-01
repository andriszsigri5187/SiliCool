package hu.andris.silicool;

import android.app.*;
import android.content.*;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.*;
import android.widget.*;

/** Közös kinézet: minden képernyő ezekből az elemekből épül. */
abstract class Page extends Activity {
    static final int WHITE = 0xFFFFFFFF;
    interface Pick { void pick(int i); }

    void dialog(String title, String body, String yes, final Runnable r) {
        new AlertDialog.Builder(this).setTitle(title).setMessage(body).setNegativeButton(L.s("Mégse", "Cancel"), null)
            .setPositiveButton(yes, new DialogInterface.OnClickListener() { @Override public void onClick(DialogInterface d, int w) { r.run(); } }).show();
    }

    Button[] segmented(LinearLayout parent, String[] names, int selected, final Pick p) {
        LinearLayout r = new LinearLayout(this);
        glass(r, 26);
        r.setPadding(px(3), px(6), px(3), px(6));
        parent.addView(r, wide());
        final Button[] bs = new Button[names.length];
        for (int i = 0; i < names.length; i++) {
            final int n = i;
            r.addView(bs[i] = button(names[i]), weight());
            paintNav(bs[i], i == selected);
            bs[i].setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { p.pick(n); } });
        }
        return bs;
    }

    int px(float v) { return Math.round(v * getResources().getDisplayMetrics().density); }
    LinearLayout col() { LinearLayout l = new LinearLayout(this); l.setOrientation(LinearLayout.VERTICAL); return l; }
    LinearLayout row(LinearLayout parent) { LinearLayout l = new LinearLayout(this); parent.addView(l, wide()); return l; }
    LinearLayout.LayoutParams wide() { LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-1, -2); p.topMargin = px(8); return p; }
    LinearLayout.LayoutParams weight() { LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, -2, 1); p.setMargins(px(3), 0, px(3), 0); return p; }
    /** Menüpont: alapból csak halvány ikon és felirat, kiválasztva áttetsző színes kapszula. */
    void paintNav(Button b, boolean on) {
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(px(26));
        g.setColors(on ? new int[]{Theme.solid(), 0xFF2A0809} : new int[]{0x00000000, 0x00000000});
        g.setOrientation(GradientDrawable.Orientation.TOP_BOTTOM);
        if (on) g.setStroke(px(1), Theme.accent());
        b.setBackground(g);
        int c = on ? WHITE : 0xFF9AA0AA;
        b.setTextColor(c);
        b.setTypeface(on ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
        b.setCompoundDrawableTintList(android.content.res.ColorStateList.valueOf(on ? Theme.accent() : c));
        b.setSelected(on);
    }

    /** Üvegszerű felület: sötétített alap, hogy a színes fényfolt fölött is olvasható maradjon. */
    void glass(View v, int radius) {
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TL_BR, Theme.gray ? new int[]{0xF0333641, 0xF0262832} : new int[]{0xD2171419, 0xBE0B0A0E});
        g.setCornerRadius(px(radius));
        g.setStroke(px(1), Theme.skin == 2 ? (Theme.accent() & 0x00FFFFFF) | 0xCC000000 : Theme.CARD_STROKE);
        v.setBackground(g);
    }
    LinearLayout card(LinearLayout parent) {
        LinearLayout l = col();
        l.setPadding(px(16), px(14), px(16), px(14));
        glass(l, 24);
        LinearLayout.LayoutParams p = wide();
        p.topMargin = px(12);
        parent.addView(l, p);
        return l;
    }
    TextView text(String s, int sp, int color, boolean bold) {
        TextView t = new TextView(this);
        t.setText(s); t.setTextSize(sp); t.setTextColor(color);
        if (bold) t.setTypeface(Typeface.DEFAULT_BOLD);
        t.setPadding(0, px(2), 0, px(2));
        return t;
    }
    TextView label(String s) { TextView t = text(s, 12, 0xFFC3C7D0, true); t.setAllCaps(true); t.setLetterSpacing(.07f); t.setPadding(px(2), px(22), 0, px(2)); t.setTag("label"); return t; }
    Button button(String s) {
        Button b = new Button(this);
        b.setText(s); b.setAllCaps(false); b.setTextSize(14); b.setTextColor(WHITE); b.setSingleLine(true);
        b.setMinWidth(0); b.setMinimumWidth(0); b.setPadding(px(4), 0, px(4), 0);
        b.setStateListAnimator(null);
        paint(b, false);
        return b;
    }
    void paint(Button b, boolean on) {
        if (Boolean.valueOf(on).equals(b.getTag())) return;
        b.setTag(on);
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(px(20));
        g.setColor(on ? (Theme.solid() & 0x00FFFFFF) | 0xD9000000 : 0x1FFFFFFF);
        g.setStroke(px(1), on ? (Theme.accent() & 0x00FFFFFF) | 0xB3000000 : 0x33FFFFFF);
        b.setBackground(g);
    }
}
