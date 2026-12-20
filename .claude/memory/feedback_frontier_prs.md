---
name: feedback-frontier-prs
description: Keep cslib-frontier branches merged with origin/main as far as possible; Andras opens frontier PRs himself from a drafted description, with an AI-assistance paragraph and Claude Code footer
metadata:
  type: feedback
---

Keep every cslib-frontier feature branch current with `origin/main`: fetch and merge main
(merge, never rebase) at the start of work on a branch, before validation, and before handing
over a PR draft. After a merge, re-validate **only if main touched what the branch depends on**
(`git diff --stat` of the merge over the machine model, results tables, registry, toolchain,
scripts/policy); a merge that brings in only unrelated files needs no rebuild. Andras
(2026-12-20): re-validating known-validated work is not free on a shared machine.

Andras opens the PRs **manually** and checks the text first. Draft the description into a file
for him (frontier's `.github/pull_request_template.md` sections, as in frontier PR #5916: Authors
of new files, Manual impact, Validation stating the main merge it was run at, AI assistance
paragraph + the Claude Code footer); never `gh pr create`.

Once a PR is open, frontier's policy (`policy/review.md`, "Restacks") allows merging main only
for a conflict, a CI fix from main, or a landed lower stack; check with
`git merge-tree --write-tree HEAD origin/main` first and say which applies (2026-12-20: #19067
was 434 behind and conflicted on the deleted `CslibFrontier.lean`, so the merge was warranted).

Keep our branches on `fork` up to date with the local ones (fast-forward pushes, never force),
and keep the clone's main checkout on `main`, fast-forwarded to `origin/main` often when clean
(Andras, 2026-12-20: lbcc has moved its work to a worktree; "please also keep our remote branch
up to date"). Posting comments and opening PRs stay with Andras.

**Why:** frontier's main moves many times a day (fleet of agents), so stale branches conflict or
break at merge; Andras wants to read every public text before it is posted.

Before opening a PR or pushing a review answer, run `bin/pr-checks.sh <worktree>
<merge-base> <Module>...` and `bin/axioms.sh`, and go through `pr-checklist.md` (tracked,
repo root): what CI gates, what it only advises, what reviewers demand. For other pushes,
build only the touched modules; CI runs the rest on every push anyway (Andras, 2026-12-20:
the whole check before every push is excessive). The first review of #19067
(2026-12-20) requested changes we could have caught: a cited theorem must prove every bound
the source states, helpers private by default, no restated library lemmas.

**How to apply:** see [[project-lean-port]]. The rule in frontier's AGENTS.md "merge main into a
PR only for conflicts, CI fixes or landed lower layers" applies to *open* PRs; before a PR is
opened, merge freely.
