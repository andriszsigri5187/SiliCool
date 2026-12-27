# install.sh <file> <system size> <userdata bytes>   — pipes the image into Android's gsi_tool (DSU).
# Order: check everything first, wipe only after that, and go back to stock if the install fails.
F="$1"; SIZE="$2"; UD="$3"
ST="${TMPDIR:-/data/local/tmp}/silicool-dsu-status.$$"
fail() { echo "HIBA $*"; rm -f "$ST"; exit 1; }
XZ=""
for x in /data/adb/magisk/busybox /data/adb/ksu/bin/busybox /data/adb/ap/bin/busybox; do [ -x "$x" ] && XZ="$x xz" && break; done
[ -z "$XZ" ] && command -v xz >/dev/null 2>&1 && XZ=xz
hex() { od -An -tx1 | tr -d ' \n'; }
# The system.img path inside a zip: at the root or in a subfolder (e.g. rom/system.img). Prints the full entry name.
zip_entry() { unzip -l "$1" 2>/dev/null | awk 'NR>3 && $NF ~ /(^|\/)system\.img$/ {print $NF; exit}'; }

# 1. Everything that can fail is checked here, before the device is touched.
[ -f "$F" ] || fail "Nincs meg a fájl."
command -v gsi_tool >/dev/null 2>&1 || fail "Ezen a rendszeren nincs gsi_tool."
case "$SIZE" in ''|*[!0-9]*) fail "Hibás rendszerméret." ;; esac
case "$UD" in ''|*[!0-9]*) fail "Hibás felhasználói adatméret." ;; esac
case "$F" in
  *.img) ;;
  *.gz) command -v gzip >/dev/null 2>&1 || fail "Nincs gzip a rendszeren." ;;
  *.xz) [ -n "$XZ" ] || fail "Nincs xz kicsomagoló a rendszeren." ;;
  *.zip) command -v unzip >/dev/null 2>&1 || fail "Nincs unzip a rendszeren."
         unzip -l "$F" >/dev/null 2>&1 || fail "A ZIP sérült vagy nem olvasható."
         ZP=$(zip_entry "$F"); [ -n "$ZP" ] || fail "Ebben a zipben nincs system.img." ;;
  *) fail "Csak .img, .img.gz, .img.xz vagy .zip jó." ;;
esac
open_it() {
  case "$F" in
    *.gz) gzip -dc "$F" ;;
    *.xz) $XZ -dc "$F" ;;
    *.zip) unzip -p "$F" "$ZP" ;;
    *) cat "$F" ;;
  esac
}
# The image must be a raw ext4 or erofs filesystem (same magic bytes as prep.sh).
M=$(open_it 2>/dev/null | head -c 4 | hex)
[ "$M" = "3aff26ed" ] && fail "Ez 'sparse' kép. Előbb raw képpé kell alakítani (simg2img)."
E4=$(open_it 2>/dev/null | head -c 1082 | tail -c 2 | hex)
ER=$(open_it 2>/dev/null | head -c 1028 | tail -c 4 | hex)
[ "$E4" = "53ef" ] || [ "$ER" = "e2e1f5e0" ] || fail "Ez nem rendszerkép (se ext4, se erofs)."

# 2. Only now the old DSU state is removed: a half-finished or earlier loaded system would make the commit fail.
timeout 180 gsi_tool wipe </dev/null >/dev/null 2>&1 || echo "Figyelem: a korábbi DSU törlése nem sikerült, folytatom."

# 3. Install. A pipeline only reports its last command, so the decompressor's own exit code is written to a file.
{ open_it; echo $? > "$ST"; } | gsi_tool install --gsi-size "$SIZE" --userdata-size "$UD" --no-reboot 2>&1
R=$?
D=$(cat "$ST" 2>/dev/null); D=${D:-1}
rm -f "$ST"
if [ "$R" = 0 ] && [ "$D" = 0 ]; then exit 0; fi

echo "HIBA: a telepítés nem sikerült (gsi_tool: $R, kicsomagolás: $D)."
echo "Kép mérete: $SIZE bájt"
echo "Állapot: $(timeout 60 gsi_tool status </dev/null 2>&1 | tail -n 2)"
logcat -d -t 15 -s gsid:V 2>/dev/null | cut -c 20-

# 4. Go back to stock: remove whatever part of the DSU image got in.
if timeout 180 gsi_tool wipe </dev/null >/dev/null 2>&1; then
  echo "Visszaállítottam: a telefon az eredeti rendszeren van."
else
  echo "FIGYELEM: a visszaállítás nem sikerült. A DSU Váltó appban a „Betöltött rendszer törlése” lehetőséggel távolítsd el."
fi
exit 1
