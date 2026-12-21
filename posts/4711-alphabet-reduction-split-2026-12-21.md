Posted on #4711 by András Z. Salamon (`ott2`), 2026-12-21.

---

Alphabet reduction (Claim 1.8, exercise 1 §5) is now split into two PRs:
- **#19067** is the simulator `Turing.MultiTapeTM.alphabetReduce`, with its step-by-step simulation and two-valued storage.
- **#19996**, stacked on #19067, is the finite-machine theorem `Turing.MultiTapeTM.exists_computesFunInTimeAndSpace_of_finite_alphabet`. It also carries the registry entry `multitape-alphabet-reduction` and the audit rows 1.8 and exercise 1 §5.

The theorem says: a function computed within time `T` and space `S` by a machine with `k` work tapes over a finite `Γ` is computed by a machine with `k` work tapes over `Bool` whose work tapes hold only the blank and `true`, within `3 ⌈log₂ (|Γ| + 1)⌉ T` and `(2 ⌈log₂ (|Γ| + 1)⌉ + 1) S`.

**Correspondence with the draft.** Claim 1.8 is covered in the native model only, with no conversion between tape models claimed. The models differ in three ways:
- the draft's `k` tapes include the input tape and a read-write output tape;
- its tapes are one-way, with `▷` in the first cell;
- its `Γ` contains `□` and `▷`.

For a native machine over `Γ`, the draft's alphabet is `Γ ∪ {□, ▷}`, so the native bound is within `4 ⌈log |Γ|⌉ T`. The native result needs neither time-constructibility nor a Boolean range.

**Reischuk's Theorem 1.4.10**, the primary source, is matched separately: two-valued storage `{β, 1}` via his code, `k` storage tapes beside a separate input, strong time bounds, and visited-cell space up to his uncounted final blank cell. The details are in the module docstring of `MultiTape/AlphabetReduction/TimeSpace.lean`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
