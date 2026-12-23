#!/bin/sh
set -eu
before=$(mktemp)
after=$(mktemp)
trap 'rm -f "$before" "$after"' EXIT
while IFS= read -r line; do
  p=${line#*\"path\":\"}; p=${p%%\"*}
  printf '%s\n' "$p" >> "$before"
  [ -f "$p" ] && [ -n "$(find "$p" -mtime +7 2>/dev/null)" ] && rm -f "$p" || printf '%s\n' "$p" >> "$after"
done
diff -u "$before" "$after" || true