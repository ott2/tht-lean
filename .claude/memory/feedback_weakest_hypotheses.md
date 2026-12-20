---
name: feedback-weakest-hypotheses
description: prefer weakest possible hypotheses; a proof-justified generalization stands even with no current consumer
metadata:
  type: feedback
---

Use the weakest possible hypotheses / most general lemma statements. When a proof demonstrably uses
less than its stated hypothesis, weaken it and **keep** the weaker form — "we don't need it right
now / no current consumer" is **not** a reason to revert a proof-justified generalization.

**Why:** minimal, clean hypotheses are a quality goal in themselves (frontier's PR checklist asks
for it as Q3, "Hypotheses, generality & boundary values"), and a needlessly strong hypothesis is a
latent coupling that blocks future reuse. A lemma can silently accumulate a stronger-than-needed
hypothesis by analogy with its siblings — the tell is that it demands *more than the lemmas it
composes* require.

**How to apply:** align a lemma's hypotheses with the contracts of the lemmas it calls. In the
Isabelle project (2026-07-10) I weakened a lemma's well-formedness hypothesis to the two facts its
proof used, then reverted it because nothing consumed the weaker form; Andras corrected that. In
Lean, the same rule covers instance arguments: e.g. `[NeZero w]` is omitted wherever it is unused
(`omit … in`). The no-dead-code reflex applies to *code with no callers*, not to a public lemma's
hypothesis strength.
