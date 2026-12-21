# Tasks

## [ar-pr-review] Alphabet reduction: #19067 (simulator) and the stacked time-space PR

Split after the scope review (`prs/19067-review-3.md`), #19067 = lower layer (Andras,
2026-12-21).

**Left:**
- Andras: post `drafts/19067-reply-3-2026-12-21.md`; replace #19067's title and body with
  `drafts/19067-body-2026-12-21.md`; open the stacked PR from `ott2:alphabet-reduction-bounds`
  with `drafts/pr-alphabet-reduction-bounds-2026-12-21.md`; fill its number for #NNNN in the
  three texts and post `drafts/4711-comment-2026-12-21.md`. Then move the drafts to `prs/`.
- Watch CI on both heads: `alphabet-reduction` `e4f8f7d58e` (the clash with main's
  `Cfg.inputSymbol_map` is fixed), `alphabet-reduction-bounds` `eb64a1c45c`
  (worktree `../cslib-frontier/.worktrees/alphabet-reduction-bounds`). The duplicate scans only
  run in CI.
- When #19067 lands, merge main into `alphabet-reduction-bounds` (stacked layers merge main
  after lower PRs land).
- Registry `multitape-alphabet-reduction` is `review := .recorded`; the source check on
  Reischuk's printed page is still partial.
- `SalamonWehar2026`: follow the central entry once `~/bib` files `inbox/afp-multitape.bib`.
- Conventions and per-source correspondences: `conventions.md`; source texts in `sources/`.

## [hs-binary] Hennie–Stearns over a binary alphabet

Compose `Turing.MultiTapeTM.hennieStearns` (`MultiTape/HennieStearns/Correct.lean`,
`hennieStearns_spec`, alphabet `HSym k Symbol`, input `x.map Sum.inl`) with
`ComputesInTimeAndSpace.alphabetReduce` (`ι := Sum.inl`; needs `Fintype (HSym k Bool)`): a binary
machine with two work tapes in O(T log T).

**Left:**
- New worktree, stacked on `alphabet-reduction` until #19067 lands.
- State the class-level corollary and check it against frontier's `DTIME`.

## [ntr] Nondeterministic tape reduction, k work tapes to two (weak form)

Branch `ntr` (`../cslib-frontier/.worktrees/ntr`, local only). The plan (Andras, 2026-12-20): port
the Isabelle weak-acceptance NTR (guess, then verify), with no doubling scheme, and get strong
`NTIME` from a separate generic weak-to-strong theorem (`[weak-strong]`). Don't post a design
first; `drafts/issue-ntr-2026-12-20.md` and `drafts/issue-4213-reply-2-2026-12-20.md` are on
hold, and the issue draft's doubling scheme is superseded.

**Done on `ntr`** (`e7edfa2f6a`..`11719c1bce`, 6 files, 1227 lines, all with `--wfail`; axioms
pass, `checks/ntr_axioms.lean`):
- `exists_simulator_of_halted`: a halted path of time `T` gives a halted path of the simulator of
  time `≤ (3k+2)T + 2k`, with the output under `Sum.inl`.
- `exists_halted_of_simulator`: every halted path of the simulator comes from a halted path.
- `exists_halted_simulator_iff`: the halted outputs agree.

**Left:**
- `Finite` instances for `Phase k Λ` and `Sym k Γ Λ` (needs `Finite (Action k Γ Λ)`).
- Before a PR, go through `pr-checklist.md`:
  - make the helpers private where they have no outside caller;
  - run the `--dups` scans;
  - add a `references.bib` record for BGW 1970 and a registry entry.
- Class level: binary alphabet via `[ntm-ar]`, then strong `NTIME` via `[weak-strong]`.

## [weak-strong] Weak and strong time-bounded acceptance agree for constructible t

BGW p. 610 and p. 617: equal families when f is constructible. Not claimed without that.
Balcázar–Díaz–Gabarró: Andras to give a locator (the pages on file don't cover it).
Reischuk 1999, p. 46 (Def. 1.4.2): defines both `T`-zeitbeschränkt (every computation, every
input) and schwach `T`-zeitbeschränkt (an accepting computation of length `≤ T(|X|)` for every
accepted `X`); a precise locator for the two notions.

**Left:**
- State weak acceptance for `MultiTapeNTM`: some computation path within `t` halts with output
  `[true]`.
- Theorem: weak `O(t)` with `TimeConstructible t` gives `NTIME`.
  - Reuse `MultiTapeMachine.withClock` (`Machine/Clock.lean`, unary budget tape) and
    `StepCounter`.
  - Missing: building a budget of `c * t n` cells from binary `t n` in `O(t)`.
  - Missing: a clocked-out path halts with its output so far, which may already be `[true]`; it
    must not accept.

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
