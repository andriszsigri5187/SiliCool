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

        java.util.Map<String, Object> all = new java.util.HashMap<String, Object>();
        all.put("drawer", new java.util.HashSet<String>(java.util.Arrays.asList("a.b"))); all.put("tile", 2); all.put("updSilent", true); all.put("proToken", "titok");
        String full = LocalBackup.export(here, all);
        java.util.Map<String, Object> x = LocalBackup.extras(full);
        check(x.size() == 3 && x.get("tile").equals(2) && ((java.util.Set<?>) x.get("drawer")).contains("a.b") && !full.contains("titok"), "mentés: kiegészítő beállítások, titok nélkül");
        check(!LocalBackup.merge(full, here).contains("extra") && LocalBackup.extras(file) == null, "régi mentés is jó");

        String u = "https://github.com/andriszsigri5187/SiliCool-releases/releases/tag/";
        String list = "[{\"tag_name\":\"v3.0\",\"html_url\":\"" + u + "v3.0\"},{\"tag_name\":\"v3.1\",\"prerelease\":true,\"html_url\":\"" + u + "v3.1\"},{\"tag_name\":\"v3.2-dev\",\"prerelease\":true,\"html_url\":\"" + u + "v3.2-dev\"}]";
        check(Updater.newest(list, "2.0", Pass.STABLE).version.equals("3.0"), "STABLE csatorna");
        check(Updater.newest(list, "2.0", Pass.BETA).version.equals("3.1"), "BETA csatorna");
        check(Updater.newest(list, "2.0", Pass.DEV).version.equals("3.2"), "PRE-BETA csatorna");

        long t0 = 1000000L;
        check(new AutoLoad().step(10, false, t0) == Engine.REST, "automata: alapból Hűvös");
        AutoLoad up14 = new AutoLoad();
        up14.step(85, false, t0);
        check(up14.step(85, false, t0 + 14000) == Engine.REST, "automata: 14 mp magas terhelés még nem vált");
        AutoLoad up15 = new AutoLoad();
        up15.step(85, false, t0);
        check(up15.step(85, false, t0 + 15000) == Engine.MEDIUM, "automata: 15 mp magas terhelés Közepesre vált");
        AutoLoad hot = new AutoLoad();
        hot.step(90, true, t0);
        check(hot.step(90, true, t0 + 60000) == Engine.REST, "automata: forró chip mellett nem lép feljebb");
        AutoLoad band = new AutoLoad();
        band.step(85, false, t0);
        check(band.step(85, false, t0 + 15000) == Engine.MEDIUM, "automata: Közepesre váltott");
        check(band.step(55, false, t0 + 200000) == Engine.MEDIUM, "automata: középső sávban marad");
        check(band.step(10, false, t0 + 200000) == Engine.MEDIUM, "automata: alacsony terhelés indul");
        check(band.step(10, false, t0 + 200000 + 59000) == Engine.MEDIUM, "automata: 59 mp alacsony után még Közepes");
        check(band.step(10, false, t0 + 200000 + 60000) == Engine.REST, "automata: 60 mp alacsony után visszaáll Hűvösre");
        check(new AutoLoad().step(-1, false, t0 + 999999) == Engine.REST, "automata: adat nélkül marad");

        Trace t = new Trace();
        t.file = new File(d, "oplog.txt");
        Engine e = new Engine(null, "");
        t.add(e, "Eco", "hiba történt");
        check(t.operations().contains("hiba történt"), "műveleti napló fájlba");
        System.out.println("FeatureTest: " + n + " ok");
    }
}
