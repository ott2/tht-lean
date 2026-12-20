#!/bin/bash
# Axiom audit: run a checks/*.lean file of `#print axioms` lines in a frontier worktree and
# report PASS only if every theorem depends on the standard axioms alone
# (propext, Classical.choice, Quot.sound).
#
# Usage: bin/axioms.sh <worktree> <checks-file>
#   e.g. bin/axioms.sh ../cslib-frontier/.worktrees/alphabet-reduction checks/ar_axioms.lean
# The module the check file imports must already be built in that worktree.

set -u
if [ $# -ne 2 ]; then
  echo "usage: $0 <worktree> <checks-file>" >&2
  exit 2
fi
wt=$1
check=$(cd "$(dirname "$2")" && pwd)/$(basename "$2")

out=$(cd "$wt" && lake env lean "$check" 2>&1)
status=$?
echo "$out"
if [ $status -ne 0 ]; then
  echo "FAIL: lean exited with status $status"
  exit 1
fi

# Join wrapped output, take each bracketed axiom list, and look for anything non-standard.
lists=$(echo "$out" | tr '\n' ' ' | grep -o 'depends on axioms: \[[^]]*\]')
count=$(echo "$out" | grep -c "depends on axioms\|does not depend on any axioms")
expected=$(grep -c '^#print axioms' "$check")
if [ "$count" -ne "$expected" ]; then
  echo "FAIL: $expected #print axioms lines, but $count reports"
  exit 1
fi
other=$(echo "$lists" | sed 's/depends on axioms: \[//; s/\]//' | tr ',' '\n' | tr -d ' ' \
  | grep -v '^$' | grep -vx 'propext\|Classical.choice\|Quot.sound' | sort -u)
if [ -n "$other" ]; then
  echo "FAIL: non-standard axioms: $(echo $other)"
  exit 1
fi
echo "PASS: $expected theorems, standard axioms only"
