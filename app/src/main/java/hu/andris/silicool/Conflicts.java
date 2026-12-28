package hu.andris.silicool;

import java.util.*;

/** Magisk/KernelSU modulütközés: a bekapcsolt modulok szkriptjeiben olyan írást keres, ami ugyanahhoz nyúl, mint a SiliCool. Csak olvas. */
final class Conflicts {
    static final class Found {
        final String id, name;
        final boolean cpu, gpu, thermal, byName;
        Found(String id, String name, String flags) {
            this.id = id; this.name = name;
            cpu = flags.indexOf('c') >= 0; gpu = flags.indexOf('g') >= 0; thermal = flags.indexOf('t') >= 0;
            byName = SelfCheck.RISKY.matcher(id + " " + name).find();
        }
    }

    static String script(String dir) {
        return "for p in " + dir + "/*; do [ -f $p/module.prop ] && [ ! -e $p/disable ] && [ ! -e $p/remove ] || continue\n"
            + "n=; while IFS='=' read -r k v || [ -n \"$k\" ]; do [ \"$k\" = name ] && n=$v; done < $p/module.prop\n"
            + "f=; s=\"$p/post-fs-data.sh $p/service.sh $p/boot-completed.sh $p/system.prop\"\n"
            + "cat $s 2>/dev/null | grep -qE 'scaling_(max|min)_freq|scaling_governor|cpufreq' && f=${f}c\n"
            + "cat $s 2>/dev/null | grep -qE 'devfreq|gpufreq|kgsl|mali' && f=${f}g\n"
            + "cat $s 2>/dev/null | grep -qE 'thermal' && f=${f}t\n"
            + "echo \"X|${p##*/}|$f|$n\"; done; echo END";
    }

    /** Csak azokat a modulokat adja vissza, ahol van ok a gyanúra. */
    static List<Found> parse(List<String> lines) {
        List<Found> r = new ArrayList<Found>();
        for (String l : lines) {
            String[] p = l.split("\\|", 4);
            if (p.length < 4 || !p[0].equals("X") || !Modules.ID.matcher(p[1]).matches()) continue;
            Found f = new Found(p[1], p[3].replace("\r", "").trim(), p[2]);
            if (f.cpu || f.gpu || f.thermal || f.byName) r.add(f);
        }
        return r;
    }

    static String describe(List<Found> list) {
        if (list.isEmpty()) return L.s3("✓ Nem találtam ütközésre utaló modult.", "✓ No module that looks like it would conflict.", "✓ No encontré módulos en conflicto.");
        StringBuilder b = new StringBuilder();
        for (Found f : list) {
            b.append("! ").append(f.name.isEmpty() ? f.id : f.name).append(": ");
            List<String> why = new ArrayList<String>();
            if (f.cpu) why.add(L.s3("CPU órajelet állít", "changes CPU clocks", "cambia la CPU"));
            if (f.gpu) why.add(L.s3("GPU-hoz nyúl", "touches the GPU", "toca la GPU"));
            if (f.thermal) why.add(L.s3("hővezérléshez nyúl", "touches thermal control", "toca el control térmico"));
            if (why.isEmpty()) why.add(L.s3("a neve alapján gyanús", "suspicious by name", "sospechoso por su nombre"));
            for (int i = 0; i < why.size(); i++) b.append(i > 0 ? ", " : "").append(why.get(i));
            b.append('\n');
        }
        return b.toString().trim();
    }
}
