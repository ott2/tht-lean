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
- Watch #19067 for further review and CI; fix on branch `alphabet-reduction`
  (`../cslib-frontier/.worktrees/alphabet-reduction`), push only on Andras's request.
- The registry entry `multitape-alphabet-reduction` is `review := .recorded`; the independent
  source check is requested on the PR.
- Reischuk, as transcribed by Andras (2026-12-20):
  - Proof of 1.4.10: binary strings of fixed length `log |Σ|`, "anstelle der 0 das Blanksymbol
    β". So storage really is `{β, 1}` and the code is over `Σ` with the blank included. Plan:
    a `BlockCode` with blank = all-zero, 0 written as `□`, width `⌈log₂ (|Γ| + 1)⌉`, plus "never
    writes `some false`"; the generic simulator is unchanged.
  - p. 49: `DTimeSpace_G(T,S) = {L ⊆ Σ* | ∃ T-time- and S-space-bounded DTM M ∈ 𝓜_G with
    L(M) = L}`. Languages over a general `Σ`; frontier ties input and work alphabets, so a
    `Bool` machine reads binary input: state this as a deviation.
  - Just before (p. 49): "`Σ = Σ_E` sei ein festes endliches Alphabet, `G` ein Speicher. `𝓜_G`
    bezeichne die Menge aller TM-Akzeptoren mit Speicher `G`." So the input alphabet is separate
    from the storage `G`; `k`-Band storage is `k` tapes besides the input, matching our `k` work
    tapes. The two-value claim is about storage only; `Σ_E` is arbitrary.
  - p. 26 is Beispiel 1.2.12 (2-head TM), whose hypothesis is "Akzeptoren mit k Bändern (ohne
    separates Eingabeband)": a property of that example, not the general model; the parenthesis
    implies the default has a separate input tape. Remove the PR's p. 26 caveat (module
    docstring line 33, registry scope, PR body): the input-tape question is settled.
- Faithful option: generalize the simulator's alphabet from `Bool` to any `Δ` with an input
  embedding and one storage symbol (`BlockCode` into `Option Δ`), storage `{□, s}` as a run
  invariant, so `Σ_E` needn't be binary. Otherwise state binary `Σ_E` as a deviation.
  (Andras to decide.)
  - p. 46: `space_M(X)` counts the storage cells "in denen die Maschine während der Berechnung
    auf X Information abspeichert (vergleiche Definition 1.1.2)"; `S_M(n) = max over X ∈ Σ_E^n`;
    `S`-bounded iff `S_M ≤ S`. Storage only (input excluded), worst case per length (ours is
    per input, more general). Definition 1.1.2: the cells where `M` stores information are
    "genau den Zellen, die während einer Berechnung von einem Kopf betreten werden", i.e.
    visited cells, as `RunPath.space`. Then a convention: a cell entered but never left, whose
    initial blank is not changed, is not counted, so a machine can use no storage at all. Such a
    cell is the final head cell, so at most one per tape: his ≤ CSLib's ≤ his + `k`. In his
    measure our bound reads `(2w + 1)(S + k)`, i.e. `O(S)` for `S ≥ 1`. At `S = 0` the block
    simulation (his sketch too) still sweeps each block, so `O(S)` there needs `O(max S 1)`:
    a remark in the scope text, not a Lean change.
  - p. 46 (Def. 1.4.2): `time_M(X)` is the length of the computation; `T`-zeitbeschränkt means
    `time_M(X) ≤ T(|X|)` for all `X` (strong; for an NTM, the maximum over computations). This
    matches `ComputesInTimeAndSpace`. "Schwach `T`-zeitbeschränkt" is defined separately.
- Still to transcribe: the time definition (all inputs, or accepted only?), `L(M)`, the
  TM-Akzeptor model (input head, storage tape geometry), the exact statement of 1.4.10.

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
