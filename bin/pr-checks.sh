#!/bin/bash
# Run the local equivalents of cslib-frontier's PR checks on a worktree, before asking Andras to
# push or open a PR. See pr-checklist.md for what each check is for and what CI adds.
#
# Usage: bin/pr-checks.sh [--dups] <worktree> <base> <Module>...
#   <worktree>  e.g. ../cslib-frontier/.worktrees/alphabet-reduction
#   <base>      merge base with main (git merge-base HEAD origin/main in the worktree)
#   <Module>    modules to build with --wfail --iofail, e.g. the registry entry module
#   --dups      also run the duplicate-definition and duplicate-statement scans (slow, ~5 min)
#
# Gating checks print PASS/FAIL; advisory checks print their report for reading.
# Logs go to scratch/pr-checks/ in this repo.

dups=0
if [ "$1" = "--dups" ]; then dups=1; shift; fi
if [ $# -lt 3 ]; then
  echo "usage: bin/pr-checks.sh [--dups] <worktree> <base> <Module>..." >&2
  exit 2
fi
wt=$1; base=$2; shift 2
here=$(cd "$(dirname "$0")/.." && pwd)
logs="$here/scratch/pr-checks"
mkdir -p "$logs"
cd "$wt" || { echo "FAIL: no worktree $wt"; exit 2; }

failed=()
gate() { # name, command...
  local name=$1; shift
  local log="$logs/$(echo "$name" | tr ' /' '__').log"
  if "$@" > "$log" 2>&1; then
    echo "PASS: $name"
  else
    echo "FAIL: $name (log: $log)"
    tail -20 "$log"
    failed+=("$name")
  fi
}
advise() { # name, command...
  local name=$1; shift
  echo "== advisory: $name"
  "$@" 2>&1 | tail -25
}

for m in "$@"; do
  gate "build $m" scripts/build.sh "$m" --wfail --iofail
done
gate "mk_all --check" lake exe mk_all --check
gate "lint_style" python3 -B scripts/lint_style.py
gate "results_registry --from-source" python3 -B scripts/results_registry.py --from-source
gate "check_bib_sources" python3 -B scripts/check_bib_sources.py
gate "changed-file lints" python3 -B scripts/check_changed_files.py --base "$base" --source-only
gate "check_hygiene" python3 -B scripts/check_hygiene.py
advise "unused and proof-only imports" \
  python3 -B scripts/frontier_lint.py dead-code --pure-imports --base "$base"
advise "proof lengths (reviewers ask about any proof over 60 lines)" \
  python3 -B scripts/proof_lengths.py --base "$base" --warn-over 60
advise "hub impact" python3 -B scripts/check_hub_impact.py --base "$base"
if [ $dups -eq 1 ]; then
  # As CI, after the build: the gates above build every changed module, and the unchanged ones
  # come from the cache, so the whole-library staleness check would only report the latter.
  advise "parallel definitions" python3 -B scripts/parallel_defs.py --no-build-check --base "$base"
  advise "duplicate statements" python3 -B scripts/parallel_defs.py --no-build-check --theorems \
    --base "$base"
fi

if [ ${#failed[@]} -eq 0 ]; then
  echo "PASS: all gating checks (read the advisory reports above)"
else
  echo "FAIL: ${failed[*]}"
  exit 1
fi
