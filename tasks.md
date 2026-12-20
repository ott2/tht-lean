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

## [ntr] Nondeterministic tape reduction, k work tapes to two

`MultiTapeNTM k Γ Λ` to `MultiTapeNTM 2 Γ' Λ'`; the design is in `drafts/issue-ntr-2026-12-20.md`.
- **Work tapes.** Tape 1 holds the transcript; tape 2 holds the replay scratch, with an origin mark.
- **Input and output.** Both are simulated live during the guess.
- **Checking.** Each work tape is checked by a forward replay, then undone backwards, which restores
  blank without a clean-up sweep.
- **Doubling checkpoints.** They bound every path, as frontier's `RunsInTime` needs (Isabelle used
  weak acceptance; this part is new).

**Left:**
- Andras posts the issue, then the #4213 reply (`drafts/issue-4213-reply-2-2026-12-20.md`, fill in
  the issue number); record both in `posts/`.
- Milestone 1: the transcript factorisation, with no machine (entries chained by `Tr`, input
  consistent, each tape's projection replays from blank, iff a computation path). New worktree
  `ntr` from `origin/main`.
- Milestone 2: the machine, the correspondence of halted paths, and the `RunsInTime` transfer
  with `c, d` depending only on `k`; a registry entry.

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
- Don't start the sharp endpoint while #4213 ownership is open (`posts/issue-4213-*.md`; Erik's
  reply asks for the NTR issue, see `[ntr]`).
- Frontier's route needs no class-level speedup: `exists_verifier_of_mem_NTIME` gives a linear-time
  verifier, and the diagonal pads certificates to absorb its constant.
