package hu.andris.silicool;

import java.io.*;
import java.util.*;
import java.util.regex.Pattern;
import java.util.zip.*;

/** Magisk/KernelSU modulok: lista, kapcsolás, és telepítés előtti átnézés. Nincs Android-függősége. */
final class Modules {
    static String DIR = "/data/adb/modules";
    static final Pattern ID = Pattern.compile("[A-Za-z][A-Za-z0-9._-]{1,99}");

    static final class Module {
        String id = "", name = "", version = "", author = "", about = "";
        boolean off, removing, pending, boot, system, installer, zygisk, props, sepolicy;
        String title() { return name.isEmpty() ? id : name; }
        private void prop(String k, String v) {
            v = v.replace("\r", "").trim();
            if (v.length() > 400) v = v.substring(0, 400) + "…";
            if (k.equals("id")) id = v; else if (k.equals("name")) name = v; else if (k.equals("version")) version = v; else if (k.equals("author")) author = v; else if (k.equals("description")) about = v;
        }
        /** Mit csinál a telefonon: a felhasználó ezt látja, mielőtt dönt. */
        String effects() {
            StringBuilder s = new StringBuilder();
            if (installer) s.append(L.s("•  telepítéskor saját szkriptet futtat rootként\n", "•  runs its own script as root while installing\n"));
            if (boot) s.append(L.s("•  minden indításkor szkriptet futtat rootként\n", "•  runs a script as root at every boot\n"));
            if (system) s.append(L.s("•  rendszerfájlokat cserél vagy ad hozzá\n", "•  replaces or adds system files\n"));
            if (props) s.append(L.s("•  rendszerbeállításokat ír át (system.prop)\n", "•  changes system properties (system.prop)\n"));
            if (sepolicy) s.append(L.s("•  lazít a rendszer biztonsági szabályain (sepolicy)\n", "•  changes the system's security rules (sepolicy)\n"));
            if (zygisk) s.append(L.s("•  más appokba is bekerül (Zygisk)\n", "•  loads into other apps (Zygisk)\n"));
            return s.length() == 0 ? L.s("•  nem találtam benne szkriptet vagy rendszerfájlt\n", "•  no scripts or system files found\n") : s.toString();
        }
    }

    static String list() {
        return "for p in " + DIR + "/*; do [ -f $p/module.prop ] || continue; f=; [ -e $p/disable ] && f=${f}d; [ -e $p/remove ] && f=${f}r; [ -e $p/update ] && f=${f}u; "
            + "{ [ -e $p/post-fs-data.sh ] || [ -e $p/service.sh ] || [ -e $p/boot-completed.sh ]; } && f=${f}b; [ -d $p/system ] && f=${f}s; echo \"M|${p##*/}|$f\"\n"
            + "while IFS='=' read -r k v || [ -n \"$k\" ]; do case $k in name|version|author|description) echo \"P|$k|$v\";; esac; done < $p/module.prop; done; echo END";
    }
    static List<Module> parse(List<String> lines) {
        List<Module> r = new ArrayList<Module>();
        Module m = null;
        for (String l : lines) {
            String[] p = l.split("\\|", 3);
            if (p.length < 3) continue;
            if (p[0].equals("M")) {
                m = null;
                if (!ID.matcher(p[1]).matches()) continue;
                m = new Module();
                m.id = p[1];
                m.off = p[2].contains("d"); m.removing = p[2].contains("r"); m.pending = p[2].contains("u"); m.boot = p[2].contains("b"); m.system = p[2].contains("s");
                r.add(m);
            } else if (p[0].equals("P") && m != null) m.prop(p[1], p[2]);
        }
        Collections.sort(r, new Comparator<Module>() { @Override public int compare(Module a, Module b) { return a.title().compareToIgnoreCase(b.title()); } });
        return r;
    }

    /** flag: disable vagy remove; csak ellenőrzött azonosítóval. */
    static String flag(String id, boolean remove, boolean on) {
        if (!ID.matcher(id).matches()) throw new IllegalArgumentException(id);
        String d = DIR + "/" + id, f = d + "/" + (remove ? "remove" : "disable");
        return "[ -d " + d + " ] && " + (on ? "touch " : "rm -f ") + f + "; [ " + (on ? "" : "! ") + "-e " + f + " ] && echo OK";
    }
    static String install(String zip) {
        return "if command -v magisk >/dev/null; then magisk --install-module '" + zip + "' 2>&1; elif command -v ksud >/dev/null; then ksud module install '" + zip
            + "' 2>&1; elif command -v apd >/dev/null; then apd module install '" + zip + "' 2>&1; else echo 'Magisk/KernelSU?'; false; fi; echo \"RC=$?\"";
    }

    /** A ZIP átnézése telepítés előtt. Hibaüzenetet dob, ha ez nem modul. */
    static Module inspect(File f) throws IOException {
        ZipFile z;
        try { z = new ZipFile(f); } catch (ZipException e) { throw new IOException(L.s("Ez a fájl sérült vagy nem ZIP.", "This file is damaged or not a ZIP.")); }
        try {
            ZipEntry p = z.getEntry("module.prop");
            if (p == null) throw new IOException(L.s("Ez nem Magisk modul: nincs benne module.prop. (Ha egy másik ZIP van benne, előbb csomagold ki.)", "This is not a Magisk module: it has no module.prop. (If there is another ZIP inside, unpack it first.)"));
            Module m = new Module();
            BufferedReader r = new BufferedReader(new InputStreamReader(z.getInputStream(p), "UTF-8"));
            int n = 0;
            for (String l; n++ < 200 && (l = r.readLine()) != null; ) { int i = l.indexOf('='); if (i > 0) m.prop(l.substring(0, i).trim(), l.substring(i + 1)); }
            if (!ID.matcher(m.id).matches()) throw new IOException(L.s("A modul azonosítója hibás, a Magisk sem fogadná el.", "The module ID is invalid, Magisk would reject it too."));
            for (Enumeration<? extends ZipEntry> e = z.entries(); e.hasMoreElements(); ) {
                String s = e.nextElement().getName();
                m.boot |= s.matches("post-fs-data\\.sh|service\\.sh|boot-completed\\.sh|post-mount\\.sh|action\\.sh|common/(service|post-fs-data)\\.sh");
                m.installer |= s.matches("customize\\.sh|install\\.sh|common/install\\.sh");
                m.system |= s.startsWith("system/");
                m.zygisk |= s.startsWith("zygisk/");
                m.props |= s.matches("system\\.prop|common/system\\.prop");
                m.sepolicy |= s.equals("sepolicy.rule");
            }
            return m;
        } finally { z.close(); }
    }
    static boolean conflicts(Module m) { return SelfCheck.RISKY.matcher(m.id + " " + m.name).find(); }
}
