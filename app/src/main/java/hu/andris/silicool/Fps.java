package hu.andris.silicool;

import java.util.*;

/** A SurfaceFlinger „timestats” kimenetének feldolgozása: rétegenként átlagos FPS. Nincs Android-függősége. */
final class Fps {
    static final String START = "dumpsys SurfaceFlinger --timestats -clear -enable </dev/null 2>&1";
    static final String STOP = "dumpsys SurfaceFlinger --timestats -dump </dev/null 2>&1; dumpsys SurfaceFlinger --timestats -disable </dev/null >/dev/null 2>&1";

    static final class Layer {
        final String name;
        final long frames;
        final double fps;
        Layer(String name, long frames, double fps) { this.name = name; this.frames = frames; this.fps = fps; }
    }

    /** A legtöbb képkockát rajzoló rétegek elöl. */
    static List<Layer> parse(List<String> lines) {
        List<Layer> r = new ArrayList<Layer>();
        String name = null;
        long frames = 0;
        for (String l : lines) {
            int eq = l.indexOf('=');
            if (eq < 0) continue;
            String k = l.substring(0, eq).trim(), v = l.substring(eq + 1).trim();
            if (k.equals("layerName")) { name = v; frames = 0; }
            else if (name != null && k.equals("totalFrames")) frames = Math.max(0, Engine.num(v));
            else if (name != null && k.equals("averageFPS")) {
                try {
                    double f = Double.parseDouble(v);
                    if (f > 0 && f < 1000) r.add(new Layer(name, frames, f));
                } catch (NumberFormatException ignored) { }
                name = null;
            }
        }
        Collections.sort(r, new Comparator<Layer>() { @Override public int compare(Layer a, Layer b) { return a.frames == b.frames ? 0 : a.frames > b.frames ? -1 : 1; } });
        return r;
    }
}
