package hu.andris.silicool;

import android.content.*;
import android.graphics.drawable.GradientDrawable;
import android.text.InputFilter;
import android.text.InputType;
import android.view.*;
import android.widget.*;

/** Hiba vagy ötlet: önálló oldal, az oldalsávból és a hőmérséklet-oldal „Hiba jelentése” gombjából nyílik. */
public final class FeedbackPage extends ToolPage {
    private boolean fbBug = true, fbInfo = true;
    private Button[] fbKind;
    private String device = "";

    @Override String title() { return L.s3("Visszajelzés", "Feedback", "Comentarios"); }
    @Override String subtitle() { return L.s3("Hiba vagy ötlet", "Bug or idea", "Error o idea"); }
    @Override int icon() { return R.drawable.icon; }

    @Override void fill() {
        // A telefon adatait a megnyitó hívja át, így az oldal nem kérdez le semmit magától.
        device = getIntent().getStringExtra("device");
        if (device == null) device = "";

        LinearLayout k = card(root);
        k.addView(text(L.s("Hibát találtál, vagy van egy ötleted? Írd meg!", "Found a bug or have an idea? Tell me!"), 15, WHITE, false));
        fbKind = segmented(k, new String[]{L.s("Hiba", "Bug"), L.s("Ötlet", "Idea")}, 0, new Pick() { @Override public void pick(int i) {
            fbBug = i == 0;
            for (int j = 0; j < 2; j++) paintNav(fbKind[j], j == i);
        } });
        final EditText e = new EditText(this);
        e.setId(0x5C001); // rögzített azonosító, hogy színváltáskor se vesszen el a szöveg
        e.setHint(L.s("Mi történt, és mit csináltál előtte?", "What happened, and what were you doing?"));
        e.setHintTextColor(0xFF8A8F9B);
        e.setTextColor(WHITE);
        e.setTextSize(15);
        e.setMinLines(4);
        e.setMaxLines(8);
        e.setGravity(Gravity.TOP);
        e.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE | InputType.TYPE_TEXT_FLAG_CAP_SENTENCES);
        e.setFilters(new InputFilter[]{new InputFilter.LengthFilter(Feedback.MAX)});
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(px(18));
        g.setColor(0x33000000);
        g.setStroke(px(1), 0x40FFFFFF);
        e.setBackground(g);
        e.setPadding(px(14), px(12), px(14), px(12));
        k.addView(e, wide());
        final Button info = button("");
        final TextView shown = text("", 12, GRAY, false);
        final Runnable upd = new Runnable() { @Override public void run() {
            info.setText(fbInfo ? L.s("Telefon adatai mellékelve: BE", "Include phone details: ON") : L.s("Telefon adatai mellékelve: KI", "Include phone details: OFF"));
            paint(info, fbInfo);
            shown.setText(fbInfo ? device : "");
        } };
        info.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { fbInfo = !fbInfo; upd.run(); } });
        k.addView(info, wide());
        k.addView(shown);
        upd.run();
        Button tg = button(L.s("Küldés Telegramon", "Send on Telegram")), hub = button(L.s("Beküldés GitHubon", "Submit on GitHub")), share = button(L.s("Küldés máshogy", "Send another way"));
        paint(tg, true);
        k.addView(tg, wide());
        tg.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            if (!hasText(e)) return;
            String m = e.getText().toString(), d = fbInfo ? device : "";
            ((ClipboardManager) getSystemService(CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("SiliCool", Feedback.plain(fbBug, m, d)));
            toast(L.s("Ki is másoltam. Ha üres a chat, illeszd be", "Also copied. If the chat is empty, paste it"));
            link(Feedback.telegram(fbBug, m, d));
        } });
        k.addView(hub, wide());
        k.addView(share, wide());
        hub.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) { if (hasText(e)) link(Feedback.url(fbBug, e.getText().toString(), fbInfo ? device : "")); } });
        share.setOnClickListener(new View.OnClickListener() { @Override public void onClick(View v) {
            if (!hasText(e)) return;
            String m = e.getText().toString();
            Intent i = new Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, Feedback.plain(fbBug, m, fbInfo ? device : ""));
            startActivity(Intent.createChooser(i, L.s("Visszajelzés küldése", "Send feedback")));
        } });
        k.addView(text(L.s("Telegramon a készítőnek írsz, privátban. A GitHubhoz ingyenes fiók kell, és amit ott beküldesz, nyilvános. Elküldés előtt mindkettőt átnézheted.", "On Telegram you message the developer privately. GitHub needs a free account, and what you submit there is public. You can review both before sending."), 13, GRAY, false), wide());
    }

    private boolean hasText(EditText e) {
        if (e.getText().toString().trim().length() >= 5) return true;
        toast(L.s("Előbb írj pár szót", "Write a few words first"));
        return false;
    }

    private void link(String url) {
        try { startActivity(new Intent(Intent.ACTION_VIEW, android.net.Uri.parse(url))); }
        catch (ActivityNotFoundException e) { toast(L.s("Nem tudtam megnyitni", "Could not open it")); }
    }
}
