#!/usr/bin/env bash
# Every file that index.html and design.css link to exists, and every CSS variable that
# design.css uses is defined in tokens.css or design.css.
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0

links=$({ grep -oE '(href|src)="[^"]+"' index.html | sed -E 's/^[a-z]+="//; s/"$//'
  grep -oE 'url\([^)]+\)' design.css | sed -E "s/^url\(['\"]?//; s/['\"]?\)$//"; } |
  grep -vE '^(#|[a-z]+:|//)' | sed -E 's/[?#].*$//' | sort -u)
[ -n "$links" ] || { echo "no linked files found, the search is broken" >&2; exit 1; }
while read -r file; do
  [ -f "$file" ] || { echo "missing file: $file" >&2; fail=1; }
done <<<"$links"

used=$(grep -ohE 'var\(--[A-Za-z0-9_-]+' design.css | sed 's/^var(//' | sort -u)
defined=$(grep -ohE '(^|[^A-Za-z0-9_(-])--[A-Za-z0-9_-]+[[:space:]]*:' tokens.css design.css |
  grep -oE -- '--[A-Za-z0-9_-]+' | sort -u)
[ -n "$used" ] || { echo "no CSS variables found, the search is broken" >&2; exit 1; }
missing=$(comm -23 <(echo "$used") <(echo "$defined"))
[ -z "$missing" ] || { printf 'not defined:\n%s\n' "$missing" >&2; fail=1; }

[ "$fail" = 0 ] && echo "check passed"
exit "$fail"
