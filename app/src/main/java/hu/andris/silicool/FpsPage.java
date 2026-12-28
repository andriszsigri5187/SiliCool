package hu.andris.silicool;

import android.widget.*;
import java.util.*;

/** FPS-mérés a rendszer SurfaceFlinger statisztikájából: indítás, játék, majd vissza és leállítás. */
public final class FpsPage extends ToolPage {
    private TextView result;

    @Override String title() { return L.s3("FPS-monitor", "FPS monitor", "Monitor de FPS"); }
    @Override String subtitle() { return L.s3("Kísérleti, root vagy Shizuku kell", "Experimental, needs root or Shizuku", "Experimental, requiere root o Shizuku"); }
    @Override int icon() { return R.drawable.tool_monitor; }

    @Override void fill() {
        card(root).addView(text(L.s3("1. Nyomd meg az Indítást.\n2. Menj a játékba, és játssz legalább fél percet.\n3. Gyere vissza, és nyomd meg a Leállítást.",
                "1. Press Start.\n2. Switch to your game and play for at least half a minute.\n3. Come back and press Stop.",
                "1. Pulsa Iniciar.\n2. Ve al juego y juega al menos medio minuto.\n3. Vuelve y pulsa Detener."), 14, WHITE, false));
        add(root, L.s3("Indítás", "Start", "Iniciar"), true, new Runnable() { @Override public void run() { start(); } });
        add(root, L.s3("Leállítás és eredmény", "Stop and show", "Detener y ver"), false, new Runnable() { @Override public void run() { stop(); } });
        card(root).addView(result = text("", 14, WHITE, false));
    }

    private void start() {
        busy = true;
        go(new Work<List<String>>() { @Override public List<String> run(RootShell sh) throws Exception { return sh.run(Fps.START); } },
            new Done<List<String>>() { @Override public void got(List<String> l) { busy = false; result.setText(L.s3("Mérés fut…", "Measuring…", "Midiendo…")); } },
            failed());
    }

    private void stop() {
        busy = true;
        go(new Work<List<String>>() { @Override public List<String> run(RootShell sh) throws Exception { return sh.run(Fps.STOP, 20000); } },
            new Done<List<String>>() { @Override public void got(List<String> l) {
                busy = false;
                List<Fps.Layer> layers = Fps.parse(l);
                StringBuilder b = new StringBuilder();
                for (int i = 0; i < Math.min(5, layers.size()); i++) {
                    Fps.Layer x = layers.get(i);
                    b.append(String.format(L.loc(), "%.1f FPS", x.fps)).append("  (").append(x.frames).append(")\n").append(x.name).append("\n\n");
                }
                result.setText(b.length() > 0 ? b.toString().trim() : L.s3("Nem jött FPS-adat. Vagy nem indult el a mérés, vagy ez a rendszer nem adja ki.",
                        "No FPS data. Either measuring was not started, or this system does not provide it.", "Sin datos de FPS. No se inició la medición o el sistema no los ofrece."));
            } }, failed());
    }

    private Done<String> failed() { return new Done<String>() { @Override public void got(String e) { busy = false; result.setText(e); } }; }
}
