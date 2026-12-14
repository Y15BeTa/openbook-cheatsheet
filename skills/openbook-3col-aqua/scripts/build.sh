#!/bin/sh
# sh build.sh --init NEW_DIR [example] | PROJECT [color|mono ...]
set -eu
fail() { printf '%s\n' "$*" >&2; exit 1; }
scripts=$(CDPATH='' cd -P "$(dirname "$0")" && pwd -P)
assets=$(CDPATH='' cd "$scripts/../assets" && pwd -P)
if [ "${1:-}" = --init ]; then
  [ -n "${2:-}" ] && [ "$#" -le 3 ] || fail 'Usage: --init NEW_DIR [example]'
  case ${3:-} in ''|example) ;; *) fail 'Expected example or no mode' ;; esac
  mkdir -- "$2" || fail 'Use a new directory. Existing projects are never overwritten.'
  cp "$assets/sheet.typ" "$2/sheet.typ"
  if [ "${3:-}" = example ]; then
    cp "$assets/example/main.typ" "$2/main.typ"
    cp -R "$assets/example/figures" "$2/figures"
  else
    cp "$assets/starter.typ" "$2/main.typ"
  fi
  exit 0
fi
[ "$#" -gt 0 ] || fail 'Usage: sh build.sh PROJECT [color|mono ...]'
project=$1
shift
if [ "$#" -eq 0 ]; then set -- color mono; fi
themes=''
for name do
  case "$name" in color|mono) ;; *) fail "Unknown theme: ${name}" ;; esac
  case " $themes " in *" $name "*) fail "Repeated theme: ${name}" ;; esac
  themes="${themes:+$themes }$name"
done
case ${OPENBOOK_PNG:-1} in 1|0) ;; *) fail 'OPENBOOK_PNG must be 0 or 1' ;; esac
bin=${OPENBOOK_TYPST:-typst}
bin=$(command -v "$bin") || fail 'Typst not found. Set OPENBOOK_TYPST or see references/setup.md.'
case $bin in /*) ;; *) bin="$PWD/$bin" ;; esac
[ -x "$bin" ] || fail 'Typst is not executable.'
CDPATH='' cd -P "$project"
[ -f main.typ ] && [ -f sheet.typ ] || fail 'Missing main.typ or sheet.typ'
root=.
if [ "$PWD" = "$assets/example" ]; then root=..; fi
[ ! -L output ] || fail 'Refusing a symlinked output directory'
mkdir -p output
mkdir .openbook-lock || fail 'Build in progress. Check .openbook-lock.'
stage=.openbook-lock
cleanup() {
  result=$?
  trap - EXIT HUP INT TERM
  if [ ! -f "$stage/done" ]; then
    for th in $themes; do
      if [ -f "$stage/publish-$th" ] && [ ! -d "$stage/$th" ]; then
        mv "output/$th" "$stage/$th" || exit 1
      fi
      if [ -d "$stage/old-$th" ]; then mv "$stage/old-$th" "output/$th" || exit 1; fi
    done
  fi
  rm -rf "$stage"
  exit "$result"
}
trap cleanup EXIT
trap 'exit 1' HUP INT TERM
"$bin" --version
"$bin" fonts > "$stage/fonts"
cjk=${OPENBOOK_CJK:-Songti SC}
hei=${OPENBOOK_HEI:-Heiti SC}
latin=${OPENBOOK_LATIN:-Times New Roman}
for font in "$cjk" "$hei" "$latin"; do
  grep -Fxiq -- "$font" "$stage/fonts" || fail "Missing font: ${font}. See references/setup.md."
done
printf 'Fonts: %s / %s / %s\n' "$latin" "$cjk" "$hei"
report=$(cat "$scripts/metrics.typ")
run_typst() {
  "$bin" "$@" --root "$root" --input "theme=$th" --input "cjk=$cjk" --input "hei=$hei" --input "latin=$latin"
}
for th in $themes; do
  out=$stage/$th
  mkdir "$out"
  if [ -e "output/$th" ] || [ -L "output/$th" ]; then
    [ -d "output/$th" ] && [ ! -L "output/$th" ] || fail "Invalid output/$th"
    for file in "output/$th"/* "output/$th"/.[!.]* "output/$th"/..?*; do
      [ -e "$file" ] || [ -L "$file" ] || continue
      case ${file##*/} in
        sheet.pdf|metrics.json|layout.json) continue ;;
        page-*.png) if printf '%s\n' "${file##*/}" | grep -Eq '^page-[0-9]+\.png$'; then continue; fi ;;
      esac
      cp -RP "$file" "$out/"
    done
  fi
  run_typst eval "$report" --in main.typ > "$out/metrics.json"
  run_typst eval "$report" --in main.typ --input layout-only=1 > "$out/layout.json"
  run_typst compile --pdf-standard a-2u main.typ "$out/sheet.pdf" 2> "$stage/log" || { cat "$stage/log" >&2; exit 1; }
  if [ -s "$stage/log" ]; then cat "$stage/log" >&2; fail 'Resolve compiler diagnostics before publishing.'; fi
  if [ "${OPENBOOK_PNG:-1}" = 1 ]; then
    run_typst compile main.typ "$out/page-{p}.png" --ppi 180
  fi
done
if [ -f "$stage/color/layout.json" ] && [ -f "$stage/mono/layout.json" ]; then
  cmp -s "$stage/color/layout.json" "$stage/mono/layout.json" || fail 'Theme layouts or index targets differ.'
fi
for th in $themes; do
  if [ -d "output/$th" ]; then mv "output/$th" "$stage/old-$th"; fi
  touch "$stage/publish-$th"
  mv "$stage/$th" "output/$th"
done
touch "$stage/done"
for th in $themes; do printf '%s\n' "$PWD/output/$th/sheet.pdf"; done
