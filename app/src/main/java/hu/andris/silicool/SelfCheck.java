package hu.andris.silicool;

import java.util.*;
import java.util.regex.Pattern;

/** Önellenőrzés: végignézi, mi érhető el a telefonon. Csak olvas, semmit nem állít át. */
final class SelfCheck {
    static final Pattern RISKY = Pattern.compile("chip.?boost|thermal|charge|perf|boost|tweak|cooling|throttl|overclock", Pattern.CASE_INSENSITIVE);

    /** Soronként: jel (✓ ? ✗ !), szóköz, cím, tabulátor, magyarázat. */
    static List<String> run(Engine e, Turbo t, Charge c, String ownPackage) throws RootShell.ShellException {
        List<String> r = new ArrayList<String>();
        e.read();
        try { Thread.sleep(700); } catch (InterruptedException x) { Thread.currentThread().interrupt(); }
        e.read(); // a terheléshez két mérés kell
        c.read();
        boolean w = e.canWrite();
        List<String> id = e.sh.run("a=$(getprop ro.product.marketname </dev/null); [ -z \"$a\" ] && a=$(getprop ro.product.model </dev/null); echo \"$a\"; getprop ro.soc.model </dev/null");
        String name = id.isEmpty() || id.get(0).trim().isEmpty() ? L.s("Ismeretlen telefon", "Unknown phone") : id.get(0).trim();
        r.add("✓ " + name + "\t" + (id.size() > 1 && !id.get(1).trim().isEmpty() ? id.get(1).trim() + ", " : "") + e.tierName() + L.s(" chip, a profilok ehhez igazodnak", " chip, the profiles adapt to it"));
        r.add(w ? L.s("✓ Hozzáférés\tRoot, minden funkció elérhető", "✓ Access\tRoot, all features available") : L.s("✓ Hozzáférés\tShizuku, korlátozott mód", "✓ Access\tShizuku, limited mode"));
        int cpu = 0, ctl = 0;
        Engine.Domain gpu = null;
        for (Engine.Domain d : e.domains) if (d.gpu) gpu = d; else { cpu++; if (d.controllable() && d.cur > 0) ctl++; }
        if (!w) {
            r.add(L.s("! CPU és GPU állítása\tRoot szükséges", "! CPU and GPU control\tRoot required"));
            r.add(L.s("! Automata és profilok\tRoot szükséges", "! Auto mode and profiles\tRoot required"));
            r.add((ctl > 0 ? "✓" : "?") + L.s(" CPU olvasása\t", " CPU reading\t") + (ctl > 0 ? L.s("Az órajelek látszanak", "Clocks are visible") : L.s("Root szükséges", "Root required")));
        } else r.add(cpu == 0 ? L.s("✗ CPU\tNem találtam vezérlőt", "✗ CPU\tNo control found") : (ctl == cpu ? "✓" : ctl > 0 ? "?" : "✗") + " CPU\t" + ctl + " / " + cpu + L.s(" magcsoport olvasható és van hozzá vezérlő", " core groups readable, with a control"));
        if (!w) r.add((gpu != null && gpu.cur > 0 ? L.s("✓ GPU olvasása\tAz órajel látszik", "✓ GPU reading\tThe clock is visible") : L.s("! GPU olvasása\tRoot szükséges", "! GPU reading\tRoot required")));
        else if (gpu == null) r.add(L.s("✗ GPU\tNem találtam vezérlőt", "✗ GPU\tNo control found"));
        else {
            r.add((gpu.controllable() ? "✓" : "✗") + " GPU\t" + (gpu.controllable() ? gpu.freqs.length + L.s(" választható órajel", " selectable clocks") : L.s("Nincs hozzá frekvencialista", "No frequency list available")));
            r.add((gpu.source.equals("MediaTek GED") ? "✓" : "?") + L.s(" GPU órajel forrása\t", " GPU clock source\t") + (gpu.cur <= 0 ? L.s("Nem olvasható", "Not readable") : gpu.source.equals("MediaTek GED") ? L.s("A MediaTek saját adata", "MediaTek's own data") : L.s("Általános kernelérték, a terhelésteszt mutatja meg, élő-e", "Generic kernel value, the stress test shows whether it is live")));
        }
        r.add(Float.isNaN(e.cpuTemp) ? L.s("✗ Chip hőfoka\tNem olvasható, ezért ", "✗ Chip temperature\tNot readable, so no ") + (w ? L.s("Játék profil és ", "Game profile or ") : "") + L.s("teszt nem indul", "stress test") : L.s("✓ Chip hőfoka\t", "✓ Chip temperature\t") + String.format(Locale.ROOT, "%.1f °C", e.hottest()));
        r.add(Float.isNaN(c.temp) ? L.s("? Akku\tA hőfoka nem olvasható", "? Battery\tTemperature not readable") : L.s("✓ Akku\t", "✓ Battery\t") + String.format(Locale.ROOT, "%.1f °C", c.temp) + (c.percent >= 0 ? ", " + c.percent + "%" : ""));
        if (!w) {
            r.add(L.s("! Játék-elsőbbség\tRoot szükséges", "! Game priority\tRoot required"));
            r.add(L.s("✓ Háttértakarítás\tShizukuval is megy", "✓ Background cleanup\tWorks with Shizuku"));
            r.add(L.s("? Kijelző és energia\tShizukuval is próbálható, a telefon dönti el, engedi-e", "? Display and power\tYou can try it with Shizuku, the phone decides whether to allow it"));
        } else r.add(t.supported() ? L.s("✓ Játék-elsőbbség\tA kernel támogatja", "✓ Game priority\tSupported by the kernel") : L.s("? Játék-elsőbbség\tA kernel nem támogatja, a Turbó enélkül is megy", "? Game priority\tNot supported by the kernel, Turbo works without it"));
        String fg = t.foreground();
        r.add(fg.equals(ownPackage) ? L.s("✓ Játékfelismerés\tLátja, melyik app van elöl", "✓ Game detection\tCan see which app is in front") : L.s("? Játékfelismerés\t", "? Game detection\t") + (fg.isEmpty() ? L.s("Nem látja, melyik app van elöl, a játékfigyelés nem veszi észre a játékot", "Cannot see which app is in front, so games will not be noticed") : L.s("Bizonytalan, most ezt látja: ", "Uncertain, it currently sees: ") + fg));
        if (!w) return r; // a modulok listája root nélkül nem látszik
        String m = e.root + "/data/adb/modules";
        StringBuilder bad = new StringBuilder();
        for (String l : e.sh.run("for p in " + m + "/*; do [ -f $p/module.prop ] && [ ! -e $p/disable ] && [ ! -e $p/remove ] || continue\n"
                + "while IFS='=' read -r k v; do [ \"$k\" = name ] && echo \"${p##*/}|$v\"; done < $p/module.prop; done")) {
            if (!RISKY.matcher(l).find()) continue;
            String n = l.substring(l.indexOf('|') + 1).trim();
            bad.append(bad.length() == 0 ? "" : ", ").append(n.isEmpty() ? l.substring(0, l.indexOf('|')) : n);
        }
        r.add(bad.length() == 0 ? L.s3("✓ Root-modulok (Magisk, KernelSU)\tNem látok ütközésre utaló nevűt", "✓ Root modules (Magisk, KernelSU)\tNo names that suggest a conflict", "✓ Módulos de root (Magisk, KernelSU)\tNo veo nombres que indiquen conflicto") : L.s3("! Root-modulok (Magisk, KernelSU)\tEzek a nevük alapján ütközhetnek az appal: ", "! Root modules (Magisk, KernelSU)\tJudging by their names, these may conflict with the app: ", "! Módulos de root (Magisk, KernelSU)\tPor su nombre, podrían chocar con la app: ") + bad);
        return r;
    }
}
