# Tasks

## [ar-pr-review] Respond to review on frontier PR #19067 (alphabet reduction)

**Left:**
- Second review (edemaine, CHANGES_REQUESTED at `3f058b76f6`, plus a PARTIAL source check):
  `prs/19067-review-2.md`. To answer:
  1. Reischuk alphabet: either keep Reischuk as historical credit only (registry, module,
     theorem) or build a simulator whose work cells use two values `{□, 1}` (Andras to decide).
     Arora–Barak Claim 1.8: scope the registry/coverage to a native-model milestone unless the
     start-marker/one-sided-tape/I/O correspondence is checked.
  2. Document the halting round vs a continuing `3 * w` round (width one: write phase skipped),
     and that `alphabetReduce_runFrom` drops output outside `range ι`; add a checked width-one
     witness (leftward move across the origin, then a halt emitting output); bring the PR body in
     line with the space bound and coverage totals.
  3. Reuse: `ComputesInTimeAndSpace.runFrom_of_le` at `le_rfl`; `filterMap_toList` via
     `Option.toList_bind` and `List.filterMap_eq_flatMap_toList`; a shared mapped-input lookup
     law via `inputAt`/`Cfg.inputSymbol_eq_inputAt` (also serves `inputSymbol_hcfg`) and
     `val_moveInputPos_eq_moveInputPosNat`; `blockTape` via the interval write of
     `CopyBlock.writeBlock`; make `State.toSum` and `State.toSum_injective` private.
- Local, unpushed on `alphabet-reduction`: `3e892abd4d` (the `Reischuk1999` entry we added
  follows the canonical `Reischuk1999:Grundlagen`). `SalamonWehar2026` has no central entry.
- Watch #19067 for further review and CI; fix on branch `alphabet-reduction`
  (`../cslib-frontier/.worktrees/alphabet-reduction`), push only on Andras's request.
- The registry entry `multitape-alphabet-reduction` is `review := .recorded`; the independent
  source check is requested on the PR.
- Reischuk's statement, proof and definitions, verbatim: `sources/Reischuk1999.md`. Findings:
  - Storage really is `{β, 1}` (proof: "anstelle der 0 das Blanksymbol β"). Plan: a
    `BlockCode` with blank = all-zero, 0 written as `□`, width `⌈log₂ (|Γ| + 1)⌉`, plus "never
    writes `some false`"; the generic simulator is unchanged.
  - Input `Σ_E` is separate from the storage `G` (p. 49); p. 26 is only Beispiel 1.2.12's
    hypothesis. Reischuk's `k` counts storage tapes, as ours counts work tapes: remove the p. 26
    caveat (module docstring line 33, registry scope, PR body).
  - Time is strong (Def. 1.4.2), matching `ComputesInTimeAndSpace`. Space counts visited
    storage cells (Def. 1.1.2), as `RunPath.space`, except that an untouched final blank cell is
    not counted: his ≤ CSLib's ≤ his + `k`, so our bound is `O(S)` in his measure for `S ≥ 1`;
    at `S = 0` no block simulation (his included) keeps zero storage.
  - Frontier ties input and work alphabets, so a `Bool` machine reads binary input; `Σ_E` is
    arbitrary in Reischuk.
- Approach proposed (2026-12-20, awaiting Andras): cite for content (tape count, constant
  factors, two-value storage), one conventions paragraph in place of per-convention hedges
  (tape geometry, final-cell discount, per input vs per length, acceptors vs functions, the
  shared alphabet, `O(S + 1)` at `S = 0`), Arora–Barak as a native-model milestone, no `Δ`
  generalization.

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
