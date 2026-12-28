package hu.andris.silicool;

import java.io.*;
import java.util.*;

/** FPS-feldolgozás, modulütközés (valódi sh, ál-modulmappa), APK-lenyomat, fájlmentés és műveleti napló. */
public final class FeatureTest {
    static int n;
    static void check(boolean ok, String what) { n++; if (!ok) throw new AssertionError("hiba: " + what); System.out.println("ok " + what); }
    static void write(File f, String s) throws IOException { f.getParentFile().mkdirs(); try (Writer w = new FileWriter(f)) { w.write(s); } }

    public static void main(String[] args) throws Exception {
        List<Fps.Layer> l = Fps.parse(Arrays.asList("layerName = a", "totalFrames = 10", "averageFPS = 30.0", "layerName = game", "totalFrames = 900", "averageFPS = 59.9", "layerName = bad", "averageFPS = x", "averageFPS = 12"));
        check(l.size() == 2 && l.get(0).name.equals("game") && l.get(0).fps == 59.9, "FPS: a legtöbb képkockás réteg elöl, a hibás kimarad");
        check(Fps.parse(Arrays.asList("Permission Denial")).isEmpty(), "FPS: hibaüzenetből nincs eredmény");

        File d = new File(System.getProperty("java.io.tmpdir"), "sc-mods-" + System.nanoTime());
        write(new File(d, "clock/module.prop"), "id=clock\nname=My Clock Mod\n");
        write(new File(d, "clock/service.sh"), "echo 1 > /sys/devices/system/cpu/cpufreq/policy0/scaling_max_freq\n");
        write(new File(d, "font/module.prop"), "id=font\nname=Nice Font");
        write(new File(d, "off/module.prop"), "id=off\nname=Thermal Killer\n");
        write(new File(d, "off/disable"), "");
        Process p = new ProcessBuilder("sh", "-c", Conflicts.script(d.getPath())).start();
        List<String> out = new ArrayList<String>();
        try (BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream()))) { for (String s; (s = r.readLine()) != null; ) out.add(s); }
        List<Conflicts.Found> c = Conflicts.parse(out);
        check(c.size() == 1 && c.get(0).id.equals("clock") && c.get(0).cpu && !c.get(0).thermal, "ütközés: csak a CPU-t író bekapcsolt modul");

        File apk = new File(d, "x.apk");
        write(apk, "abc");
        String sha = "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad";
        check(ApkCheck.sha256(apk).equals(sha), "APK SHA-256");
        String json = "[{\"assets\":[{\"name\":\"SiliCool-9.9.apk\",\"digest\":\"sha256:" + sha + "\"}]}]";
        check(sha.equals(ApkCheck.published(json, "9.9")) && ApkCheck.published(json, "9.8") == null, "közzétett lenyomat verzió szerint");

        String here = "{\"v\":1,\"coins\":5,\"passHash\":\"aa\",\"threshold\":80}";
        String file = LocalBackup.export(here);
        check(!file.contains("coins") && !file.contains("passHash") && file.contains("threshold"), "mentés: coin és belépőkód nélkül");
        String m = LocalBackup.merge("{\"v\":1,\"coins\":999,\"threshold\":75}", here);
        check(m.contains("\"coins\":5") && m.contains("\"threshold\":75") && m.contains("passHash"), "visszaállítás: a coin az itteni marad");
        boolean threw = false;
        try { LocalBackup.merge("{\"x\":1}", here); } catch (org.json.JSONException e) { threw = true; }
        check(threw, "idegen fájlt elutasít");

        Trace t = new Trace();
        t.file = new File(d, "oplog.txt");
        Engine e = new Engine(null, "");
        t.add(e, "Eco", "hiba történt");
        check(t.operations().contains("hiba történt"), "műveleti napló fájlba");
        System.out.println("FeatureTest: " + n + " ok");
    }
}
