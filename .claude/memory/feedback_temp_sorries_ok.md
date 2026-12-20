---
name: feedback-temp-sorries-ok
description: Temporary scaffolding sorries are welcome for making progress — state the composition first, sorry the sub-obligations, fill them in; distinct from axiomatisation-as-endpoint
metadata:
  type: feedback
---

Introducing **new temporary sorries** is explicitly fine when it helps make progress (Andras,
2026-09-13). Work top-down: state the composition, `sorry` the sub-obligations it needs, check the
composition actually goes through, then fill the leaves in.

**Why:** The risky part of a large assembly is the *statements*, not the bodies. A sorried leaf
whose statement is right is cheap and safe; the failure mode is a leaf nobody ever tries to
consume. Writing the consumer first is what checks the statement. Rule: reach for `sorry` freely
for a body whose statement is already right, and never for one whose statement is wrong.

**How to apply:** Don't hoard progress behind a fully-proved chain, and don't treat the open-goal
count as a number that may only go down — a temporary rise that buys a checked composition is
progress. Do keep each new sorry's statement honest, and name in `tasks.md` (or the commit) which
ones are scaffolding and which are real obligations, so the ledger stays readable. `--wfail` makes
a `sorry` warning fatal, so a sorried branch is WIP: commit it loudly flagged, and never hand it
over as a PR.

**Not a licence to axiomatise.** This is about intermediate scaffolding inside work in progress;
[[feedback-no-fallback]] still holds — sorries are never presented as an acceptable *endpoint* or a
fallback plan. Pairs with the commit and proof-cadence rules in [[feedback-working-rules]]
(validated WIP gets committed even when red; build between proofs, don't batch).
