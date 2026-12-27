package hu.andris.silicool;

import java.util.*;

/** A Monitor olvasó logikájának tesztjei. Telefon nélkül futnak. */
public final class MonitorTest {
    static int n;

    static void check(boolean ok, String what) {
        n++;
        if (!ok) throw new AssertionError("hiba: " + what);
        System.out.println("ok " + what);
    }

    static boolean has(Monitor.Section s, String part) {
        for (String r : s.rows) if (r.contains(part)) return true;
        return false;
    }

    static Monitor.Section find(List<Monitor.Section> all, String title) {
        for (Monitor.Section s : all) if (s.title.equals(title)) return s;
        return null;
    }

    public static void main(String[] args) {
        // Üres kimenetnél is mind a 11 kártya megvan, és nem dob hibát.
        List<Monitor.Section> empty = Monitor.parse(new ArrayList<String>(), 2000);
        check(empty.size() == 11, "11 kártya üres kimenetnél is");

        List<String> lines = Arrays.asList(
            "load|0.52 0.48 0.40 1/200 999",
            "cpu0.cur|1800000", "cpu0.max|2400000",
            "cpu7.cur|1100000", "cpu7.max|",
            "gpu.cur|500000000", "gpu.max|800000000",
            "MemTotal|   8000000 kB", "MemAvailable|   4000000 kB",
            "zone0.type|cpu-0-0-usr", "zone0.temp|45000",
            "zone1.type|battery", "zone1.temp|32",
            "zone2.type|empty", "zone2.temp|",
            "bat.capacity|80", "bat.status|Charging", "bat.temp|320",
            "bat.charge_full|4000000", "bat.charge_full_design|5000000",
            "bat.current_now|-1500000", "bat.voltage_now|4000000",
            "bat.cycle_count|123",
            "model|Teszt", "android|16", "patch|2026-12-01", "kernel|5.15.0",
            "vbmeta|locked", "verified|green");

        List<Monitor.Section> all = Monitor.parse(lines, 0);
        check(all.size() == 11, "11 kártya kitöltve");

        Monitor.Section cpu = find(all, "CPU");
        check(cpu != null && has(cpu, "1.80 GHz"), "CPU órajel kHz-ből GHz-be");
        check(cpu != null && has(cpu, "cpu7"), "CPU második mag is listázva");
        check(cpu != null && has(cpu, "2.40 GHz"), "CPU max érték látszik");

        Monitor.Section gpu = find(all, "GPU");
        check(gpu != null && has(gpu, "0.50 GHz"), "GPU órajel Hz-ből átváltva (devfreq)");

        Monitor.Section ram = find(all, "RAM");
        check(ram != null && has(ram, "7.6 GB"), "RAM összes GB-ban");
        check(ram != null && has(ram, "3.8 GB"), "RAM elérhető GB-ban");
        check(ram != null && has(ram, "50 %"), "RAM használat százalékban");

        Monitor.Section heat = find(all, "Hőmérséklet");
        check(heat != null && has(heat, "cpu-0-0-usr: 45 °C"), "hőzóna milli-fokból fokba");
        check(heat != null && has(heat, "battery: 32 °C"), "hőzóna fokban is jó");
        check(heat != null && !has(heat, "empty"), "üres hőzóna kimarad");

        Monitor.Section bat = find(all, "Akkumulátor");
        check(bat != null && has(bat, "Töltöttség: 80 %"), "akku töltöttség");
        check(bat != null && has(bat, "32.0 °C"), "akku tized fokból átváltva");
        check(bat != null && has(bat, "80 %"), "akku kapacitás a gyárihoz képest");

        Monitor.Section chg = find(all, "Töltési sebesség");
        check(chg != null && has(chg, "1500 mA"), "töltési áram mA-ben, abszolútban");
        check(chg != null && has(chg, "4.00 V"), "töltési feszültség V-ban");
        check(chg != null && has(chg, "6.0 W"), "töltési teljesítmény W-ban");

        Monitor.Section cyc = find(all, "Akkumulátorciklus");
        check(cyc != null && has(cyc, "123"), "ciklusszám látszik");

        Monitor.Section rootS = find(all, "Root");
        check(rootS != null && has(rootS, "teljes"), "root uid 0 esetén teljes hozzáférés");
        Monitor.Section rootNo = find(Monitor.parse(lines, 2000), "Root");
        check(rootNo != null && !has(rootNo, "teljes"), "Shizuku esetén nincs teljes hozzáférés");

        Monitor.Section boot = find(all, "Bootloader");
        check(boot != null && has(boot, "Zárt"), "zárt bootloader felismerve");

        Monitor.Section upd = find(all, "Rendszerfrissítés");
        check(upd != null && has(upd, "2026-12-01"), "biztonsági szint látszik");

        // Hiányzó bemenet: nincs kivétel, a szakaszok megvannak.
        List<Monitor.Section> broken = Monitor.parse(Arrays.asList("garbage", "cpu0.cur|nem-szam", "bat.temp|"), 2000);
        check(broken.size() == 11, "hibás sorokkal sem dob kivételt");

        // Root nélkül (sysfs zárva): az akkut a dumpsys battery adja.
        List<Monitor.Section> onlyDumpsys = Monitor.parse(Arrays.asList(
            "dsb.level|80", "dsb.status|2", "dsb.temp|325", "dsb.volt|4100"), 2000);
        Monitor.Section bat2 = find(onlyDumpsys, "Akkumulátor");
        check(bat2 != null && has(bat2, "Töltöttség: 80 %"), "dumpsys: töltöttség root nélkül");
        check(bat2 != null && has(bat2, "32.5 °C"), "dumpsys: hőmérséklet tizedfokból");
        check(bat2 != null && has(bat2, "töltődik"), "dumpsys: töltődik állapot");
        Monitor.Section chg2 = find(onlyDumpsys, "Töltési sebesség");
        check(chg2 != null && has(chg2, "4.10 V"), "dumpsys: feszültség mV-ból V");
        Monitor.Section heat2 = find(onlyDumpsys, "Hőmérséklet");
        check(heat2 != null && has(heat2, "32.5 °C"), "dumpsys: akku hőmérséklet, ha nincs hőzóna");

        // A szkript nem tartalmaz írást.
        String sc = Monitor.script().replace("2>/dev/null", ""); // a hibák eldobása nem írás
        check(!sc.contains(">") && !sc.contains(" rm ") && !sc.contains("mv ") && !sc.contains("tee ") && !sc.contains("chmod"), "a szkript csak olvas");

        System.out.println("MonitorTest " + n + "/" + n + " ok");
    }
}
