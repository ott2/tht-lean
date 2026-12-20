# Tasks

## [ar-pr-review] Respond to review on frontier PR #19067 (alphabet reduction)

**Left:**
- The review at `144d3f599a` (`prs/19067-review-1.md`) is answered by `3f058b76f6` (pushed) and
  the reply `prs/19067-reply-1-2026-12-20.md`; a fresh review is requested
  (`prs/19067-review-request-2026-12-20.md`). Wait for the coordinators to assign a reviewer.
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
- Settle #4213 before any NTH work. Our question: `posts/issue-4213-2026-12-20.md`. Erik Demaine
  replied (issuecomment-7880239920): ownership unresolved, no published branch; he asks us to open
  a separate issue for machine-level `MultiTapeNTM` tape reduction (interface, overlap with the
  landed transcript checker), says nondeterministic AR should reuse #19067's block code, and
  exact-count speedup can be tracked independently. Draft that issue and a reply for Andras.
- Frontier's route needs no class-level speedup: `exists_verifier_of_mem_NTIME` gives a linear-time
  verifier, and the diagonal pads certificates to absorb its constant.
