---
name: feedback-prompt-forward-looking
description: prompt.md is an untracked forward-looking session resume — pending work and lean current state only; durable narrative goes in history/, not in prompt.md
metadata:
  type: feedback
---

`prompt.md` is the session resume / handoff doc. Two rules govern it.

**It is untracked.** `prompt.md` is gitignored and local to this checkout. Do not track it: in the
Isabelle project a tracked resume was the one file that conflicted on every sync between
checkouts, and a resume needs no history of its own.

**Keep it forward-looking.** The still-to-do dispositions, the workflow needed to resume, and a
lean current-state pointer. Do **not** grow a running "Done" ledger in it (per-item merge SHAs,
verification notes, what-was-incorporated prose).

**Why:** the same discipline as [[feedback-tasks-todos-only]] (tasks.md = todos, remove when done),
and design notes describe the present state rather than preserving superseded text. A resume doc
that accumulates completion detail becomes a second, drifting history that has to be re-read and
maintained — and the chronology already has a home.

**No line numbers unless they are the point.** Do not decorate a resume, task or note with
`File.lean:655`-style loci just to look precise. Every edit above the locus invalidates it, and
the declaration name finds it anyway. Name the *declaration* (`alphabetReduce_runFrom`,
`BlockCode.binary`); give a line number only when no name exists, such as a CI error being
triaged.

**How to apply:** when a PR or work item lands, put its narrative (what, why, verification) in a
`history/` file-per-entry; in `prompt.md` leave at most a one-line pointer. Keep the State section
to the live in-flight item plus the resume workflow, not a per-SHA ledger — for a pushed branch
`git ls-remote fork` is the authoritative tip. When you retire or clear `prompt.md`, snapshot
anything worth keeping into `history/` first, since `prompt.md` itself is not in git.
