---
name: feedback-no-sunk-cost
description: Don't let existing investment dictate design choices; every non-uniformity should be explicitly justified on merits, not defended by "we already did it this way."
metadata:
  type: feedback
---

When evaluating whether to include a piece of existing design in a refactor or a new unifying
model, do not use "this is already proved / working" as a sufficient reason to leave it alone. The
correct posture is: we made decisions, some turned out to be bad, better insight lets us replace
them.

**Why:** in the Isabelle project Andras corrected me for recommending that one tape stay outside a
unified tape model on the grounds that "homogenising would ripple into already-proved code." His
framing: sunk cost is not a design argument. Every non-uniformity in the final artefact should be
justifiable on its own merits (cost too high, benefit too small, specific constraint), not merely
tolerated because a prior commit established it.

**How to apply:** when asked whether to include some subsystem in a migration or architectural
change,

1. State the costs of the *current* regime, not just the costs of the migration. "This subsystem
   currently forces a second mental model / a parameter through every caller / a vocabulary
   exception" — these are real costs that inertia hides.
2. State the costs of the migration honestly, without dismissing them.
3. State the benefits of unification, including readability and reviewability for frontier
   reviewers.
4. Make a recommendation, but present the decision as pending — don't pre-foreclose by declaring
   something "out of scope" before weighing it.
5. If a specific non-uniformity is staying, justify it affirmatively ("the cost exceeds the benefit
   because X"), not by reference to what's already been done.

This applies equally to the Isabelle originals: a Lean construction need not copy an AFP design
choice just because it was proved there.

**Signal that you're slipping:** language like "already proved," "retains its own convention,"
"would ripple into," or "intentionally outside scope" — these often wave away the merits analysis
rather than performing it.
