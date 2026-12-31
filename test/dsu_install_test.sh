#!/bin/sh
# DSU telepítő tesztjei: gsi_tool-stub, valódi shell-szkript. Nulla = minden teszt ment.
set -u
HERE=$(cd "$(dirname "$0")" && pwd); SCRIPT="$HERE/../app/src/main/assets/install.sh"
T=$(mktemp -d); BIN="$T/bin"; mkdir -p "$BIN"; LOG="$T/calls.log"; export TMPDIR="$T"
cat > "$BIN/gsi_tool" <<'STUB'
#!/bin/sh
echo "$1" >> "$GSI_LOG"
case "$1" in
  wipe) [ "${WIPE_RC:-0}" = 0 ] && exit 0 || exit 1 ;;
  install) cat >/dev/null; exit "${INSTALL_RC:-0}" ;;
  status) echo "stub állapot"; exit 0 ;;
esac
exit 0
STUB
chmod +x "$BIN/gsi_tool"
export GSI_LOG="$LOG"; export PATH="$BIN:$PATH"
# 1100 bájtos hamis kép: az ext4-magic a 1080. bájton (0x53 0xef)
IMG="$T/system.img"; { head -c 1080 /dev/zero; printf '\123\357'; head -c 18 /dev/zero; } > "$IMG"
GOOD=$(sha256sum "$IMG" | cut -d' ' -f1); BAD=$(printf '%064d' 0)
ok=0; bad=0
run() { # $1 név, $2 várt kilépési kód, $3 várt hívások (szóközzel), $4.. szkript-argumentumok
  name=$1; want=$2; calls=$3; shift 3
  : > "$LOG"
  out=$(sh "$SCRIPT" "$@" 2>&1); rc=$?
  got=$(tr '\n' ' ' < "$LOG" | sed 's/ *$//')
  if [ "$rc" = "$want" ] && [ "$got" = "$calls" ]; then ok=$((ok+1)); echo "ok   $name"
  else bad=$((bad+1)); echo "FAIL $name (rc=$rc, várt=$want; hívások='$got', várt='$calls')"; echo "$out" | sed 's/^/     /'; fi
}
# 1. sikeres telepítés: törlés, telepítés, nincs visszaállítás
WIPE_RC=0 INSTALL_RC=0 run "sikeres telepítés" 0 "wipe install" "$IMG" 4096 1024 "$GOOD" 1
# 2. felhasználói megerősítés nélkül semmi nem fut
WIPE_RC=0 INSTALL_RC=0 run "megerősítés nélkül nem indul" 1 "" "$IMG" 4096 1024 "$GOOD" 0
# 3. hiányzó megerősítés (üres) is elutasítva
WIPE_RC=0 INSTALL_RC=0 run "üres megerősítés elutasítva" 1 "" "$IMG" 4096 1024 "$GOOD" ""
# 4. hibás hash: a kép nem egyezik, semmi nem fut
WIPE_RC=0 INSTALL_RC=0 run "rossz hash: nem indul" 1 "" "$IMG" 4096 1024 "$BAD" 1
# 5. hiányzó hash: nem indul
WIPE_RC=0 INSTALL_RC=0 run "hiányzó hash: nem indul" 1 "" "$IMG" 4096 1024 "" 1
# 6. rövid (nem 64 karakteres) hash: nem indul
WIPE_RC=0 INSTALL_RC=0 run "rövid hash: nem indul" 1 "" "$IMG" 4096 1024 "abc" 1
# 7. törlés sikertelen: leáll, a telepítés nem fut el
WIPE_RC=1 INSTALL_RC=0 run "sikertelen törlés: leáll" 1 "wipe status" "$IMG" 4096 1024 "$GOOD" 1
# 8. telepítés hibázik vagy megszakad: visszaállítás (második törlés) és hibakód
WIPE_RC=0 INSTALL_RC=1 run "megszakított telepítés: visszaáll" 1 "wipe install status wipe" "$IMG" 4096 1024 "$GOOD" 1
# 9. hibás fájl (nem rendszerkép): hash előtt elbukik, nincs törlés
printf 'nem kep' > "$T/bad.img"; BADH=$(sha256sum "$T/bad.img" | cut -d' ' -f1)
WIPE_RC=0 INSTALL_RC=0 run "nem rendszerkép: nem indul" 1 "" "$T/bad.img" 4096 1024 "$BADH" 1
# 10. hiányzó fájl
WIPE_RC=0 INSTALL_RC=0 run "hiányzó fájl: nem indul" 1 "" "$T/nincs.img" 4096 1024 "$GOOD" 1

rm -rf "$T"
echo "dsu_install_test $ok/$((ok+bad)) ok"
[ "$bad" = 0 ]
