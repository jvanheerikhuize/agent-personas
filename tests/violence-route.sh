#!/usr/bin/env bash
# Every persona that asks "Are you safe right now?" needs a violence route.
cd "$(dirname "$0")/.." || exit 1
fail=0
for f in $(grep -l 'Are you safe right now?' personas/*.md); do
  block=$(sed -n '/^\*\*Violence or abuse\.\*\*/,/^\*\*Safe messaging/p' "$f")
  [ -n "$block" ] || { echo "$f: no 'Violence or abuse' paragraph"; fail=1; continue; }
  # Languages come from the persona's own crisis-resource list.
  for lang in $(sed -n '/^\*\*Crisis resources\*\*/,/^## /s/^- \([^:]*\):.*/\1/p' "$f" | tr ' ' '_'); do
    case $lang in
      English) lines=('0808 2000 247' '1-800-799-7233') ;;
      Nederlands) lines=('0800-2000') ;;
      Français) lines=('3919') ;;
      Deutsch) lines=('116 016') ;;
      Español) lines=(': 016') ;;
      Português) lines=('800 202 148') ;;
      Italiano) lines=('1522') ;;
      Anywhere_else) lines=('www.domesticshelters.org/resources') ;;
      *) echo "$f: no domestic-violence line known for $lang"; fail=1; continue ;;
    esac
    # A list item plus its indented continuation lines.
    item=$(awk -v p="- ${lang//_/ }:" 'index($0,p)==1{on=1;print;next} on&&/^  /{print;next} {on=0}' <<<"$block")
    for n in "${lines[@]}"; do
      grep -qF -- "$n" <<<"$item" || { echo "$f: $lang lacks $n"; fail=1; }
    done
  done
done
[ "$fail" = 0 ] && echo "violence route: ok"
exit "$fail"
