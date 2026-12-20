# ndtht-lean — Project Instructions

Notes, plans and PR drafts for the Lean port of the results of the Isabelle project ndtht to
[cslib-frontier](https://github.com/cslib-community/cslib-frontier). This repo holds no Lean code:
each piece of work (a "foundation") is a branch in its own worktree of the frontier clone, pushed to
Andras's fork and submitted to frontier as a PR.

## The results being ported

1. **Alphabet reduction / enlargement** (AR/AE; AE is the linear-speedup construction). Four
   Isabelle parts are AFP entries: Multitape TM Substrate, Multitape Alphabet Reduction /
   Enlargement / Roundtrip. NTR and the hierarchies are not public yet.
2. **Nondeterministic tape reduction** (Book–Greibach–Wegbreit).
3. **Nondeterministic time hierarchy** (sharp, Seiferas–Fischer–Meyer / Žák form).
4. **Deterministic time hierarchy** via Hennie–Stearns two-tape simulation.

The Isabelle sources and design memos are read-only references in `../ndtht` (`t/`,
`ar-design.md`, `nth-design.md`, `ht.md`, …). **Never write to the ndtht repo from here**: the Lean
port is a clean break from it.

## Where things are

- `../cslib-frontier`: frontier clone. `origin` is upstream (fetch only), `fork` is
  `ott2/cslib-frontier` (push feature branches there). Keep the main checkout on `main`,
  fast-forwarded to `origin/main` often (`git merge --ff-only`, only when clean); don't work in
  it, and don't touch other projects' worktrees. Keep our branches on `fork` up to date with the
  local ones (fast-forward pushes only).
- `../cslib-frontier/.worktrees/<foundation>`: one worktree per foundation.
- `tasks.md`: the todo list (forward-facing). `history/`: dated narrative entries.
  `drafts/`: PR descriptions and comments for Andras to post; `prs/`: filed PRs (description as
  posted and diff as filed); `posts/`: posted issue comments, as posted. `pr-checklist.md`: what a frontier PR must pass (full `bin/pr-checks.sh` before a PR or a review answer; otherwise build what changed). `bin/`: scripts (e.g. `bin/axioms.sh <worktree> checks/<file>.lean`, the axiom
  audit); `checks/`: Lean check files. `scratch/`: throwaway files (ignored).
  `conventions.md`: the model conventions the port uses and how each cited source matches or
  differs. `sources/<BibKey>.md`: verbatim source passages (transcribed by Andras) behind cited
  headlines. `refs.bib` (ignored symlink) is the central bibliography, canonical for entries and
  their `annote`s; look entries up with `bibtool -X <key> refs.bib` (case-insensitive key match). `papers/` links to its papers directory (the Arora and Barak 2007 web draft is
  `arorabarak-book.pdf`); `papers/references.bib` there is a stale stray, not the database.
- `prompt.md` (untracked): the forward-looking resume for the next session.

## Frontier rules (read AGENTS.md and policy/*.md in the worktree)

- `scripts/build.sh <Module> --wfail --iofail` (all warnings fatal); `lake exe mk_all` after adding
  files; `python3 -B scripts/lint_style.py`; files ≤ 2000 lines.
- Faithful headlines: a theorem presented as a cited result gets a `register_result` entry and
  states its deviations; locators only when checked against a copy.
- PR titles `type(scope): description`; AI assistance disclosed in the PR description.
- Before a PR is opened, merge `origin/main` freely (never rebase); once open, only for conflicts
  or CI fixes.

## Standing rules

In `.claude/memory/` (start with `MEMORY.md`): shell and commit discipline, never rewrite history,
commit proactively, push and post only on Andras's request, frugal builds.
