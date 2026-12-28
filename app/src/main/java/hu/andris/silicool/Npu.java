package hu.andris.silicool;

import java.util.List;

/** NPU / AI-hardver: csak olvas, és csak azt írja ki, amit a készüléken ténylegesen talál. Nem talál ki értékeket. */
final class Npu {
    /** Ismert MediaTek APU-útvonalak. Ami nincs meg a telefonon, az nem jelenik meg. */
    private static final String[] DIRS = {"/sys/kernel/debug/apusys", "/sys/class/apusys", "/proc/apusys"};

    static String report(RootShell sh) throws RootShell.ShellException {
        StringBuilder b = new StringBuilder();
        for (String d : DIRS) {
            List<String> files = sh.run("[ -d " + d + " ] && ls " + d + " 2>/dev/null | head -20", 5000);
            if (files.isEmpty()) continue;
            b.append(d).append("\n");
            for (String f : files) {
                String name = f.trim();
                if (name.isEmpty()) continue;
                List<String> v = sh.run("[ -f " + d + "/" + name + " ] && head -c 160 " + d + "/" + name + " 2>/dev/null | tr '\\n' ' '", 4000);
                String val = v.isEmpty() ? "" : v.get(0).trim();
                b.append("  ").append(name).append(": ").append(val.isEmpty() ? L.s("nem olvasható", "not readable") : val).append("\n");
            }
            b.append("\n");
        }
        if (b.length() == 0) return L.s3("Nem találtam olvasható NPU-adatot ezen a készüléken. Ez nem hiba: nem minden chip ad ki nyilvános adatot.", "No readable NPU data on this device. This is not an error: not every chip exposes public data.", "No hay datos de NPU legibles en este dispositivo. No es un error: no todos los chips publican datos.");
        return b.toString().trim();
    }
}
