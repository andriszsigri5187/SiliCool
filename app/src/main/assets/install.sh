# install.sh <file> <system size> <userdata bytes>   — pipes the image into Android's gsi_tool (DSU). Flashes nothing.
F="$1"; SIZE="$2"; UD="$3"
fail() { echo "HIBA $*"; exit 1; }
XZ=""
for x in /data/adb/magisk/busybox /data/adb/ksu/bin/busybox /data/adb/ap/bin/busybox; do [ -x "$x" ] && XZ="$x xz" && break; done
[ -z "$XZ" ] && command -v xz >/dev/null 2>&1 && XZ=xz
[ -f "$F" ] || fail "Nincs meg a fájl."
open_it() {
  case "$F" in
    *.gz) gzip -dc "$F" ;;
    *.xz) $XZ -dc "$F" ;;
    *) cat "$F" ;;
  esac
}
hex() { od -An -tx1 | tr -d ' \n'; }
case "$F" in
  *.zip) open_it() { unzip -p "$F" system.img; } ;;
esac
# a half-finished or earlier loaded system would make the commit fail
timeout 180 gsi_tool wipe </dev/null >/dev/null 2>&1
open_it | gsi_tool install --gsi-size "$SIZE" --userdata-size "$UD" --no-reboot 2>&1
R=$?
if [ $R != 0 ]; then
  echo "Kép mérete: $SIZE bájt, kicsomagolva: $(open_it | wc -c | tr -d ' ') bájt"
  echo "Állapot: $(timeout 60 gsi_tool status </dev/null 2>&1 | tail -n 2)"
  logcat -d -t 15 -s gsid:V 2>/dev/null | cut -c 20-
fi
exit $R
