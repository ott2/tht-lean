---
name: feedback-working-rules
description: Shell, commit and proof-cadence rules for the Lean port, carried over from Andras's Isabelle project and adapted to Lean/frontier
metadata:
  type: feedback
---

**Shell.**
- No `/tmp`: temporary files go in this repo's `scratch/` (git-ignored). `/dev/null` for pure
  discards. Out-of-project paths trip the approval gate.
- No bash `for`/`while` loops in the Bash tool (they trip the gate): issue parallel Bash calls,
  or write a script to `bin/` and run it by path (`bin/x.sh`, never `./bin/x.sh` or `python3 bin/x.py`).
  Scripts are committed executable. Lean check files they run (e.g. `#print axioms` lists) live
  in `checks/`; anything worth keeping is tracked, never left in `scratch/`.
- No bare `cd`. Frontier's `scripts/` must run from the worktree, so `cd WORKTREE && cmd` within
  one call is the exception. Don't add gratuitous `git -C`/`git -c` when the CWD is already right.
- The login shell is tcsh, which doubles backslashes in quoted literals: write files with the
  Write/Edit tools, not `printf`/`echo`/heredocs, whenever the text has backslashes or backticks.

**Commits.**
- Commit proactively at each checkpoint (a finished, building unit), here and on frontier feature
  branches. Pushes, PRs and anything public only on Andras's request ([[feedback-frontier-prs]]).
- Message written with the Write tool to `.gitcommit.txt` (git-ignored), then `git commit -F`;
  substantive bodies (what, why, what was tricky); end with the `Co-Authored-By: Claude …` trailer.
- Stage files by name; never `git add -A`/`.`.
- **Never rewrite history** — no `--amend`, rebase or reword, and never propose it. A bad message
  is corrected in the next commit's message. (Andras may himself choose to reset an unpushed
  branch, as he did when this repo split off from ndtht on 2026-12-20, and when he squashed its
  history into one commit to publish it as `ott2/tht-lean`, remote `origin`, the same day. Once
  pushed, history is public and stays.)
- This repo is public: no home-directory paths, other projects' names or private addresses in
  tracked files or commit messages; paths are relative to the repo root (`../cslib-frontier`).
- Commit validated WIP even when broken, loudly flagged in the message.

**Proof cadence (Lean).**
- One lemma, or a tight few, per build; fix before writing more.
- On failure, one single-hypothesis change per build, at one site.
- Build only the modules touched (`scripts/build.sh <Module> --wfail --iofail`), not the library;
  computation on the shared machine isn't free.
- Scaffolding `sorry`s are fine while building; never a licence to add axioms ([[feedback-temp-sorries-ok]]).

**Subagents.** Tell them these rules explicitly (no `/tmp`, no loops, scripts by path, no pipes
on builds, never push), and the frontier rules in AGENTS.md.

**Check scripts** print `PASS:`/`FAIL:` explicitly; never rely on `$?` alone.

**GitHub posts.** The gh token can read anywhere but write only to Andras's own repos, so Andras
posts to frontier himself, by hand: never try `gh pr create`, `gh issue comment` or similar
there. Draft every PR description and comment to `drafts/` and sign it as drafted with Claude
Code. Once he posts, fetch the posted text (`gh pr view` / `gh issue view --json comments`), diff
it against the draft, and `git mv` the draft into the record with a header (URL, date, head
commit for a PR):
- a PR to `prs/<number>-<slug>.md`, with the diff as filed beside it
  (`gh pr diff <number> > prs/<number>-<slug>.diff`);
- an issue comment to `posts/issue-<number>-<date>.md`.

GNU sed is available as `gsed` (Andras, 2026-12-21): use it for in-place edits that need GNU features such as `\b` or `-i` without a suffix argument; BSD `sed` silently lacks `\b`.
