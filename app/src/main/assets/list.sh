# list.sh <dir>   — prints only the files that are an operating system image
XZ=""
for x in /data/adb/magisk/busybox /data/adb/ksu/bin/busybox /data/adb/ap/bin/busybox; do [ -x "$x" ] && XZ="$x xz" && break; done
[ -z "$XZ" ] && command -v xz >/dev/null 2>&1 && XZ=xz
MIN=${MIN:-314572800}
hex() { od -An -tx1 | tr -d ' \n'; }
open_it() {
  case "$1" in
    *.gz) gzip -dc "$1" 2>/dev/null ;;
    *.xz) $XZ -dc "$1" 2>/dev/null ;;
    *) cat "$1" ;;
  esac
}
for F in "$1"/*; do
  [ -f "$F" ] || continue
  N=${F##*/}
  L=$(echo "$N" | tr 'A-Z' 'a-z')
  case "$L" in
    vendor*|product*|odm*|system_ext*|*_dlkm*|*boot*.img*) continue ;;
    *.zip) unzip -l "$F" 2>/dev/null | grep -Ei '\.img(\.gz|\.xz)?$' | grep -qviE '[ /](vendor|product|system_ext|odm|userdata|vbmeta|boot|init_boot|vendor_boot|recovery|cache|metadata|dtbo|persist|super)([_.][^/]*)?$' && echo "$N" ;;
    *.7z) [ "$(wc -c < "$F")" -ge "$MIN" ] && echo "$N" ;;
    *.img|*.img.gz|*.raw.gz|*.img.xz)
      case "$L" in *.img) [ "$(wc -c < "$F")" -ge "$MIN" ] || continue ;; esac
      E4=$(open_it "$F" | head -c 1082 | tail -c 2 | hex)
      ER=$(open_it "$F" | head -c 1028 | tail -c 4 | hex)
      { [ "$E4" = "53ef" ] || [ "$ER" = "e2e1f5e0" ]; } && echo "$N" ;;
  esac
done
exit 0
