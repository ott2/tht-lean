Target: comment on https://github.com/cslib-community/cslib-frontier/pull/19067, replying to the
REQUEST_CHANGES review by schoppmp-rev-19067 at 144d3f599a. Post after pushing `3f058b76f6`, and
replace the PR description with `drafts/19067-description-r2.md` at the same time.

---

Thank you for the careful review. All three required changes are addressed in `3f058b76f6`, as are the optional items except the `[Finite Γ]`/`Nat.card` variant.

**1. Faithful headline.**
- *Space.* We now prove the space bound rather than drop the citation. `ComputesInTimeAndSpace.alphabetReduce` concludes space `(2 * w + 1) * s` from the hypothesis's space `s`, so the headline's space is `(2 * Nat.clog 2 (card Γ) + 1) * s a`, which is Reischuk's `O(S)`. The argument is new in `Simulate.lean`:
  - `round_workTapePos`: during a round from a configuration representing `c`, each work head stays within `w` cells of `w * p`, where `p` is the head position of `c`.
  - `workTapePos_runFrom_mem` lifts this to the first `3 * w * t` steps: each simulator head is within `w` cells of `w * p` for a cell `p` that `tm`'s head visits within `t` steps.
  - The count goes through `RunPath.space_le_sum_card`, with one interval of `2 * w + 1` cells per visited cell of `tm`.

  For your example (time `n ^ 2`, space `log n`), the bound is now `O(log n)`. The proof no longer uses `space_le_mul_time_add_one`.
- *Tape count.* The headline is now `Turing.MultiTapeTM.exists_computesFunInTimeAndSpace_of_finite_alphabet`. It gives a machine `MultiTapeTM k Bool State` with finitely many states and `ComputesFunInTimeAndSpace`, so the `k` is in the statement. `ComputableInTimeAndSpace.of_finite_alphabet` is now its corollary. In the registry, the machine-level statements are now `theorems` and the existential one is the corollary, which also takes up your optional point about the order. The title, scope and docstrings now say "time and space" and give both constants.

**2. Public surface.**
- All the plumbing you listed in `Simulate.lean` is now `private`, and so is `filterMap_partialInv_map`.
- The module docstring names what the file offers, with a reason for each: `represents_init`, `round` and `sim_runFrom` (time and output), and `round_workTapePos` and `workTapePos_runFrom_mem` (space).
- `runFrom_succ'` is replaced by `runFrom_succ_eq_step`.
- `runFrom_zero'` is gone; the one place that used it unfolds `runFrom`.

**3. Imports.** `Mathlib.Data.Fintype.EquivFin` and `TapeLemmas` are no longer imported. `frontier_lint.py dead-code --pure-imports --base a171d484cd` reports no unused imports.

**Optional items.**
- *Coverage table.* Regenerated with `tools/viz/audits.py`. The Lemma row is now 50 / 5 / 54.6%, as you computed.
- *Exercise 1 §5.* Moved from T to C with a dated note, and the Chapter 1 counts changed with it. So the Exercise row is now 124 / 39 / 54.9% and the All row 351 / 67 / 61.5%, one more than your figures.
- *Repeated proof text.* `runFrom_write` and the duplicated `hw`/`hp` computation in `runFrom_afterDecision` are now one lemma, `runFrom_afterWrite`. The space proof uses it too, for the head positions inside the write phase.
- *Declined.*
  - `step_moveCfg`/`step_moveCfg_last` still repeat their position computation: they take different branches of `transition`.
  - `[Fintype Γ]` stays, since `Fintype.card` is what the bound is stated with.

**Checks at `3f058b76f6`:**
- `scripts/build.sh … --wfail --iofail` passes for the two modules and the registry entry.
- `lake exe mk_all --check`, `lint_style.py` and `results_registry.py --from-source` pass.
- `#print axioms` on the four statements gives `propext`, `Classical.choice` and `Quot.sound` only.
- `proof_lengths.py --base a171d484cd` reports no proof over 60 lines.
- A trial merge with `main` at `9fe8928fb2` is clean.

The independent source check is still outstanding, as you note.

*Drafted with Claude Code (Anthropic); checked and posted by András Z. Salamon.*
