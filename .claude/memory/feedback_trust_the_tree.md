---
name: feedback-trust-the-tree
description: don't spend effort re-verifying that files/declarations still exist or that validated branches are still green; verify what this session changed, and if something has disappeared or moved, stop and complain rather than working around it
metadata:
  type: feedback
---

Cut the defensive consistency-checking. At handoff and in general: **do not re-verify that cited
files exist, that named declarations still resolve, or that a validated branch is still what it
was.** Our worktrees have a single writer, and nobody else edits them.

**Why:** a whole verification pass over every name and path a document mentions costs a large
fraction of a session's remaining context and finds nothing, because nothing was going to be
wrong. In the Isabelle project, the one handoff that did the full sweep confirmed 43 lemma names
and 20 file paths and changed exactly one line of prose as a result.

**How to apply:** verify the things *this session touched* — the build is green, the sorry count
moved the way you expected, the commit landed. Take the rest on trust. The exception is what moves
under us by design: frontier's `origin/main` and the review state of open PRs; check those when the
work depends on them ([[feedback-frontier-prs]]). If something genuinely has vanished or changed
underneath — a declaration that should exist and does not, an unexpected diff on our branch —
**stop and say so**; do not quietly route around it or fold it into a report as a caveat. An
anomaly is a signal worth interrupting for, which is exactly why blanket pre-checking is not: it
trains the anomaly into background noise.

Pairs with [[feedback-no-estimates]]: report on the foundation being worked on, and don't
manufacture work product nobody asked for.
