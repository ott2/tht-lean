# Tasks

## [ar-pr-review] Respond to review on frontier PR #19067 (alphabet reduction)

**Left:**
- The review at `144d3f599a` (`prs/19067-review-1.md`, REQUEST_CHANGES) is answered in
  `3f058b76f6` (local, unpushed): Andras pushes it, replaces the PR body with
  `drafts/19067-description-r2.md` and posts `drafts/19067-review-reply.md`; then record both
  (description edit into `prs/19067-alphabet-reduction.md`, reply into `prs/`).
- Watch #19067 for further review and CI; fix on branch `alphabet-reduction`
  (`../cslib-frontier/.worktrees/alphabet-reduction`), push only on Andras's request.
- The registry entry `multitape-alphabet-reduction` is `review := .recorded`; the independent
  source check is requested on the PR.
- Open question from the PR text: whether Reischuk's Theorem 1.4.10 uses the p. 26 machine model
  (k tapes, no separate input tape).

## [hs-binary] Hennie–Stearns over a binary alphabet

Compose `Turing.MultiTapeTM.hennieStearns` (`MultiTape/HennieStearns/Correct.lean`,
`hennieStearns_spec`, alphabet `HSym k Symbol`, input `x.map Sum.inl`) with
`ComputesInTimeAndSpace.alphabetReduce` (`ι := Sum.inl`; needs `Fintype (HSym k Bool)`): a binary
machine with two work tapes in O(T log T).

**Left:**
- New worktree, stacked on `alphabet-reduction` until #19067 lands.
- State the class-level corollary and check it against frontier's `DTIME`.

## [ntm-ar] Nondeterministic alphabet reduction

The same construction over `MultiTapeNTM`; only the decision step chooses.

**Left:**
- The converse path correspondence: every simulator path maps to a path of `tm`.
- Check against frontier's `NTIME`: every path must halt, stuck paths reject.

## [speedup] Exact-time linear speedup at machine level

**Left:**
- State with an input embedding (one alphabet serves every tape); the class level cannot carry it.

## [nth-model] NTH model check

**Left:**
- Does the Isabelle unary exact-run `time_constructible` imply frontier's `TimeConstructible`
  (t(n) in binary within O(t))? Answer before stating any NTH result.
- Settle #4213 before any NTH work: watch for replies to our question
  (`posts/issue-4213-2026-12-20.md`, mentioning Samuel Schlesinger) and decide from the answer what
  we build (the sharp theorem, or NTR / nondeterministic AR / machine-level speedup as its pieces).
- Frontier's route needs no class-level speedup: `exists_verifier_of_mem_NTIME` gives a linear-time
  verifier, and the diagonal pads certificates to absorb its constant.
