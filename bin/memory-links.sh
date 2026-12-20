#!/bin/bash
# Check the memory directory: every [[name]] link resolves to some memory's `name:`, every
# (file.md) link resolves to a file, and MEMORY.md indexes every memory file.
#
# Usage: bin/memory-links.sh   (from the repo root)

set -u
dir=.claude/memory
fail=0

names=$(grep -h '^name:' "$dir"/*.md | sed 's/^name: *//')

for f in "$dir"/*.md; do
  for link in $(grep -o '\[\[[^]]*\]\]' "$f" | sed 's/^\[\[//; s/\]\]$//' | sort -u); do
    if ! echo "$names" | grep -qx "$link"; then
      echo "broken name link in $(basename "$f"): [[$link]]"
      fail=1
    fi
  done
  for target in $(grep -o '](\([^)#]*\.md\)' "$f" | sed 's/^](//' | sort -u); do
    if [ ! -e "$dir/$target" ]; then
      echo "broken file link in $(basename "$f"): $target"
      fail=1
    fi
  done
done

for f in "$dir"/*.md; do
  b=$(basename "$f")
  [ "$b" = MEMORY.md ] && continue
  if ! grep -q "($b)" "$dir/MEMORY.md"; then
    echo "not indexed in MEMORY.md: $b"
    fail=1
  fi
done

if [ $fail -eq 0 ]; then
  echo "PASS: memory links resolve and every memory is indexed"
else
  echo "FAIL: see above"
  exit 1
fi
