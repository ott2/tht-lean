---
name: feedback-gate-not-decline
description: A permission-gate denial (esp. on destructive git like checkout/reset) is usually the auto-gate, NOT a considered user decision — don't infer intent or build strategy on it
metadata:
  type: feedback
---

A denied Bash call — especially a **destructive git op** that discards tracked work
(`git checkout -- FILE`, `git reset --hard`, `git stash drop`) — is usually the **automatic
permission gate**, not the user making a deliberate choice. Do not narrate it as "the user
declined X" and do not build a strategy on top of that inferred intent.

**Why:** 2026-06-11, in the Isabelle project, I ran `git checkout --` on a broken WIP theory to
discard it; it came back "Permission ... has been denied." I read that as the user deliberately
declining the revert and constructed a whole rationale around it. Andras corrected me: "What was
the revert I declined, are you sure that wasn't just an agent hitting the permission gate?" It was
the gate.

**How to apply:** when a destructive/irreversible call is denied, (a) don't attribute intent to
the user, (b) reconsider whether the destructive op was even the right move (there, discarding
validated WIP was wrong — committing it, loudly flagged, was right; see
[[feedback-working-rules]]), (c) if you genuinely need the user's call, ask plainly rather than
inferring it from the denial.
