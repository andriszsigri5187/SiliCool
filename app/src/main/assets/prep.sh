# prep.sh <file>   — checks a system image and measures it. Changes nothing.
F="$1"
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
command -v gsi_tool >/dev/null 2>&1 || fail "Ezen a rendszeren nincs gsi_tool."
case "$F" in
  *.zip)
    # system.img at the root or in a subfolder (e.g. rom/system.img); ZP is the full entry name
    unzip -l "$F" >/dev/null 2>&1 || fail "A ZIP sérült vagy nem olvasható."
    ZP=$(unzip -l "$F" 2>/dev/null | awk 'NR>3 && $NF ~ /(^|\/)system\.img$/ {print $NF; exit}')
    [ -n "$ZP" ] || fail "Ebben a zipben nincs system.img. Teljes ROM-zipet nem lehet így betölteni."
    SIZE=$(unzip -l "$F" 2>/dev/null | awk -v n="$ZP" 'NR>3 && $NF==n {print $1; exit}')
    [ -n "$SIZE" ] || fail "A system.img mérete nem olvasható."
    open_it() { unzip -p "$F" "$ZP"; } ;;
  *.xz) [ -n "$XZ" ] || fail "Az xz kicsomagoló nem található. Csomagold ki a fájlt előbb." ;;
  *.img|*.gz) ;;
  *) fail "Csak .img, .img.gz, .img.xz vagy .zip jó." ;;
esac
M=$(open_it 2>/dev/null | head -c 4 | hex)
[ "$M" = "3aff26ed" ] && fail "Ez 'sparse' kép. Előbb raw képpé kell alakítani (simg2img)."
E4=$(open_it 2>/dev/null | head -c 1082 | tail -c 2 | hex)
ER=$(open_it 2>/dev/null | head -c 1028 | tail -c 4 | hex)
if [ "$E4" != "53ef" ] && [ "$ER" != "e2e1f5e0" ]; then
  INFO="Fájl: ${F##*/} | első bájtok: $(open_it 2>/dev/null | head -c 8 | hex) | 1024. bájttól: ${ER:-semmi} | 1080.: ${E4:-semmi}"
  case "$F" in *.zip) INFO="$INFO | zip tartalma: $(unzip -l "$F" 2>&1 | awk 'NR>3 && NF>=4 {printf "%s=%s; ", $NF, $1}' | head -c 600)" ;; esac
  fail "Ez nem rendszerkép (se ext4, se erofs). $INFO"
fi
# Size without decompressing: every format keeps it in a header or trailer, so it is read directly.
le_word() {   # $1 = offset, $2 = byte count: little-endian value at that offset of the decompressed image
  open_it 2>/dev/null | head -c $(($1 + $2)) | tail -c $2 | od -An -v -tu1 | awk '{for(i=1;i<=NF;i++) b[n++]=$i} END{v=0; for(k=n-1;k>=0;k--) v=v*256+b[k]; printf "%.0f\n", v}'
}
fs_size() {   # size of the ext4 or erofs filesystem inside the image (the image is never smaller); empty if neither
  if [ "$(open_it 2>/dev/null | head -c 1082 | tail -c 2 | hex)" = "53ef" ]; then
    echo $(( $(le_word 1028 4) * (1024 << $(le_word 1048 4)) ))
  elif [ "$(open_it 2>/dev/null | head -c 1028 | tail -c 4 | hex)" = "e2e1f5e0" ]; then
    echo $(( $(le_word 1060 4) << $(le_word 1036 1) ))
  fi
}
xz_size() {   # uncompressed size from the .xz index at the end of the file: the sum of its block sizes
  set -- $(tail -c 12 "$F" | od -An -v -tu1)
  [ "$#" -eq 12 ] && [ "${11}" = 89 ] && [ "${12}" = 90 ] || return 1
  bs=$(( $5 + $6 * 256 + $7 * 65536 + $8 * 16777216 ))
  is=$(( (bs + 1) * 4 ))
  tail -c $((12 + is)) "$F" | head -c "$is" | od -An -v -tu1 | awk '
    function vli(   v, sh, c) { v = 0; sh = 0; do { c = b[p++]; v += (c % 128) * 2 ^ sh; sh += 7 } while (c >= 128); return v }
    { for (i = 1; i <= NF; i++) b[n++] = $i }
    END { if (b[0] != 0) exit 1; p = 1; cnt = vli(); tot = 0; for (r = 0; r < cnt; r++) { vli(); tot += vli() } printf "%.0f\n", tot }'
}
gz_size() {   # the gzip trailer keeps the size mod 2^32; add 2^32 steps until it fits the filesystem inside
  isz=$(tail -c 4 "$F" | od -An -v -tu1 | awk '{for(i=1;i<=NF;i++) b[n++]=$i} END{v=0; for(k=n-1;k>=0;k--) v=v*256+b[k]; printf "%.0f\n", v}')
  [ -n "$isz" ] || return 1
  fs=$(fs_size)
  [ -n "$fs" ] || return 1
  while [ "$isz" -lt "$fs" ]; do isz=$((isz + 4294967296)); done
  echo "$isz"
}
case "$F" in
  *.zip) ;;
  *) echo "LEPES Méret kiszámolása..."
     case "$F" in
       *.img) SIZE=$(stat -c %s "$F" 2>/dev/null || wc -c < "$F") ;;
       *.xz) SIZE=$(xz_size 2>/dev/null) ;;
       *.gz) SIZE=$(gz_size 2>/dev/null) ;;
     esac
     if [ -z "$SIZE" ]; then   # no header to read it from: measure by decompressing (slow)
       case "$F" in *.gz) gzip -t "$F" 2>/dev/null || fail "A fájl sérült." ;; *.xz) $XZ -t "$F" 2>/dev/null || fail "A fájl sérült." ;; esac
       SIZE=$(open_it | wc -c | tr -d ' ')
     fi ;;
esac
echo "KESZ $SIZE $F"
