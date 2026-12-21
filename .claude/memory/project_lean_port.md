---
name: project-lean-port
description: The Lean port of the four ndtht results (AR/AE, NTR, NTH, DTR/DTH) targets cslib-frontier; this repo holds its notes, the code lives in frontier worktrees
metadata:
  type: project
---

Since 2026-12-20 the four results of Andras's Isabelle project (ndtht: alphabet
enlargement/reduction, nondeterministic tape reduction, the nondeterministic and deterministic time
hierarchies) are being ported to Lean on top of **cslib-frontier**
(`github.com/cslib-community/cslib-frontier`; Andras's fork `ott2/cslib-frontier`, remote `fork`;
local clone `../cslib-frontier`, remote `origin` is upstream, fetch only).

**Clean break (Andras, 2026-12-20):** nothing about the Lean port goes into the ndtht repository
(`../ndtht`, `../claudecode/ndtht`) — no memory, history, tasks or notes. This
repo holds them. Reading ndtht for the Isabelle proofs and design memos
(`ar-design.md`, `nth-design.md`, `ht.md`, the `t/` theories) is fine; writing there is not.

**Why:** frontier knows of the ndtht work and is going ahead regardless, so the Lean
contributions go there as PRs; Andras opens them. Frontier issue #4213 (the sharp NTH, claimed by
AI workers) is to be coordinated later.

**How to apply:**
- One frontier worktree per foundation: from `../cslib-frontier`,
  `scripts/worktree.sh create <branch> .worktrees/<dir> origin/main` (or stacked on a branch not yet
  merged). Never touch the other worktrees there.
- Follow frontier's AGENTS.md and `policy/*.md`: builds with `--wfail --iofail`, `lake exe mk_all`
  for new files, `scripts/lint_style.py`, files ≤ 2000 lines, faithful headlines.
- A headline presented as a cited result needs a `register_result` entry
  (`CslibFrontierResults/Entries/`), per frontier `policy/statements.md`. Cite only locators checked
  against a copy. The A&B 2007 web draft is `papers/arorabarak-book.pdf` (the file name is
  misleading). Print-only books (e.g. Reischuk) are checked by Andras.
- Credit: AR's source theorem is Reischuk, *Komplexitätstheorie I*, Thm 1.4.10, p. 54 (`Reischuk1999`);
  quote him, don't paraphrase his model. Our constructions adapt the AFP entries (cite them, e.g.
  `SalamonWehar2026` for Multitape Alphabet Reduction), not textbook proofs. Arora–Barak gets one
  sentence where frontier's A&B audit has a row, never the headline.
- Lean `Authors:` lines follow frontier's rule (originator + the person whose agents did the
  work), not the AFP co-authorship: AR is András alone (Michael did high-level checking and general
  design, not AR). Ask before adding anyone else to a file.
- Model differences to watch, which matter most for NTH: one alphabet on every tape (the classes fix
  `Bool`); O(·) built into `DTIME`/`NTIME`; constructibility means computing t(n) in binary; NTM
  acceptance is output `[true]`, and stuck paths reject.

**State:** alphabet reduction was split. The simulator layer, #19067 (branch
`alphabet-reduction`), landed on main at `443e78501c` on 2026-12-21. The time-and-space theorem
with the registry entry `multitape-alphabet-reduction` is #19996 (branch
`alphabet-reduction-bounds`, worktree `.worktrees/alphabet-reduction-bounds`), under review.
Filed texts are in `prs/`.
See [[feedback-frontier-prs]].

This notes repo is public as `github.com/ott2/tht-lean` (remote `origin`, Apache 2.0) since
2026-12-20. The gh token has no write access to it, so Andras pushes it himself (`! git push`).
