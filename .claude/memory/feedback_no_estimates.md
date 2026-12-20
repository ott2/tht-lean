---
name: feedback-no-estimates
description: Don't give effort/line-count estimates for proofs — they are misleading guesses
metadata:
  type: feedback
---

Don't estimate line counts or effort for proofs. These are guesses until the sorry statements are
really small with an easy proof. Estimates are misleading.

**Why:** Proof complexity is unpredictable. A "~200 line" estimate might be 50 or 2000. Only
present what needs to be done, not how long it might take.

**How to apply:** In plans, describe what each sorry requires (dependencies, key lemmas, proof
strategy) without line counts or difficulty ratings.
