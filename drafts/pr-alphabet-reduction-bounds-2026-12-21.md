Draft description for the new PR stacked on #19067, for András to open from
`ott2:alphabet-reduction-bounds` (head `eb64a1c45c`, on #19067's head `e4f8f7d58e`). Replace
#NNNN in the #19067 texts with this PR's number once it is open.

Title: feat(Machines/Turing/MultiTape): alphabet reduction within time and space

---

Depends-on: #19067

This PR proves Reischuk's *Alphabet-Reduktion* with explicit constants for the native multitape model: a function computed by a machine over a finite alphabet `Γ` is computed by a machine with the same number of work tapes whose work tapes hold only two values, within a constant factor of its time and space. It uses the simulator `Turing.MultiTapeTM.alphabetReduce` of #19067. Its diff is one new module, `MultiTape/AlphabetReduction/TimeSpace.lean`, the registry entry `multitape-alphabet-reduction` and the Arora–Barak audit rows for #4711.

**Results** (`MultiTape/AlphabetReduction/TimeSpace.lean`):
- `Turing.MultiTapeTM.ComputesInTimeAndSpace.alphabetReduce`: a computation of `tm` from `x.map ι` to `y.map ι` within time `t` and space `s` is a computation of the simulator from `x` to `y` within time `3 * w * t` and space `(2 * w + 1) * s`. The space bound comes from #19067's `workTapePos_runFrom_mem`, with one interval of `2 * w + 1` cells per cell visited by `tm`;
- `Turing.MultiTapeTM.exists_computesFunInTimeAndSpace_of_finite_alphabet` (headline): a function computed within time `t` and space `s` by a machine with `k` work tapes and finitely many states over a finite `Γ`, on binary inputs and outputs embedded by `ι`, is computed by a machine with `k` work tapes over `Bool` and finitely many states. That machine's work tapes hold only the blank and `true`, and its bounds are time `3 ⌈log₂ (|Γ| + 1)⌉ t` and space `(2 ⌈log₂ (|Γ| + 1)⌉ + 1) s`. The machine is `alphabetReduce` with Reischuk's code `AlphabetReduction.BlockCode.blankZero`;
- `Turing.MultiTapeTM.ComputableInTimeAndSpace.of_finite_alphabet`: the same, as computability.

**Source.** Reischuk, *Komplexitätstheorie (Band I: Grundlagen)* (Teubner, 1999), Theorem 1.4.10, *Alphabet-Reduktion*, p. 54:

> Jede Sprache in $`DTimeSpace_k(T,S)`$ kann von einer $`O(T)`$-zeitbeschränkten und $`O(S)`$-platzbeschränkten $`k`$-Band DTM akzeptiert werden, die in ihrem Speicher nur ein zwei-elementiges Alphabet wie etwa $`\{\beta,1\}`$ verwendet.

(Every language in $`DTimeSpace_k(T,S)`$ can be accepted by an $`O(T)`$-time-bounded and $`O(S)`$-space-bounded $`k`$-tape DTM that uses only a two-element alphabet, such as $`\{\beta, 1\}`$, in its storage.) His proof codes each symbol of `Σ`, the blank included, as `log |Σ|` bits, with "anstelle der 0 das Blanksymbol β", that is, the blank `β` written in place of `0`. `BlockCode.blankZero` is that code.

The module docstring compares our model with his definitions:
- **Tape count.** His input over `Σ_E` is separate from a storage `G` (p. 49), so his `k` storage tapes are our `k` work tapes.
- **Time.** His time bounds hold on every input (Definition 1.4.2), as here.
- **Space.** His space counts the storage cells a head enters (Definition 1.1.2), as here, except that he does not count a cell entered and never left with its blank unchanged. There is at most one such cell per tape, so our bound is `O(S)` in his measure for `S ≥ 1`. At `S = 0`, no block simulation, his included, leaves the storage unused.
- **Deviations.** His input alphabet `Σ_E` is arbitrary, while ours is binary because one alphabet serves all tapes in this library. He states languages, while we compute functions.

**Arora and Barak** (web draft 2007-01-08, Claim 1.8, §1.2.2, printed p. 19, PDF p. 35) state the reduction for `f : {0,1}* → {0,1}` and time-constructible `T`, over `{0, 1, □, ▷}` within `4⌈log |Γ|⌉T`. Their model differs:
- their `k` tapes include the input tape and a read-write output tape;
- their tapes are one-way, with `▷` in the first cell;
- their `Γ` contains `□` and `▷`.

So the result covers their claim in the native model only, and no conversion between tape models is claimed. For a native machine over `Γ`, their alphabet is `Γ ∪ {□, ▷}`, so our bound is within theirs, and neither the Boolean range nor constructibility is assumed.

**Registry and coverage.**
- **Registry.** The entry `multitape-alphabet-reduction` (`CslibFrontierResults/Entries/AlphabetReduction.lean`) records both sources, with `review := .recorded`. It lists the declarations of `TimeSpace.lean`, and its scope gives the model correspondence above.
- **Source checks.** The independent source check on #19067 was partial: it covered Arora–Barak, not Reischuk's printed page. András Z. Salamon checked Reischuk's statement, proof and definitions against the printed book.
- **Audit.** In `results/`, row 1.8 and exercise 1 §5 are "covered in the native model". The coverage table was regenerated with `tools/viz/audits.py`: Lemma 50 / 5 / 54.6%, Exercise 124 / 39 / 54.9%, All 351 / 67 / 61.5%.

**Provenance.** This module was first proposed inside #19067 and was split out at the reviewer's request ([scope review](https://github.com/cslib-community/cslib-frontier/pull/19067#pullrequestreview-6433294547)), so that the simulator and this theorem are reviewed separately. The discussion of the source correspondence is on #19067.

Authors of new files: András Z. Salamon (originator and the person whose agents did the work).

## Manual impact

- Operator's Manual: no change.
- Agent Operator's Manual: no change; the PR changes no workflow, tool or policy.

Quality pass:
- **Q1 Reuse: checked.** The PR reuses `ComputesInTimeAndSpace.runFrom_of_le`, `computesInTimeAndSpace_iff_exists_runPath`, `RunPath.space_le_sum_card`, and #19067's `alphabetReduce_runFrom`, `alphabetReduce_workTapes_ne` and `workTapePos_runFrom_mem`.
- **Q2 Shipped tactics & combinators: checked.** The proofs use `calc`, `simp` and `omega`.
- **Q3 Hypotheses, generality & boundary values: checked.**
  - The headline derives `0 < ⌈log₂ (|Γ| + 1)⌉` from `ι` rather than assuming it.
  - Neither constructibility nor a Boolean range is assumed.
  - The bounds are per input.
- **Q4 Proof structure, length & imports: checked.** No added proof is over 60 lines. Tactic and big-operator imports are private.
- **Q5 Public surface, callers & faithfulness: checked.** The headline is registered, the module docstring states the model against each source, and one helper (`filterMap_partialInv_map`) is private.

## Validation

- `bin/pr-checks.sh` equivalents at `eb64a1c45c`, against #19067's head `e4f8f7d58e`:
  - `scripts/build.sh … --wfail --iofail` of `CslibFrontierResults.Entries.AlphabetReduction`, which builds `TimeSpace`: pass;
  - `lake exe mk_all --check`, `python3 scripts/lint_style.py`, `python3 scripts/results_registry.py --from-source`, `python3 scripts/check_bib_sources.py` and `python3 scripts/check_hygiene.py`: pass.
- Advisory scans: no newly unused imports; no added proof over 60 lines; no modified module with more than 500 transitive importers.
- `#print axioms` on the headline, its computability form, `ComputesInTimeAndSpace.alphabetReduce` and the #19067 results: `propext`, `Classical.choice` and `Quot.sound` only.
- Not run locally: the duplicate scans (incompatible local `.olean` header), the whole-library build, `lake test` and `lake lint`. These are left to CI.

## AI assistance

Claude (Anthropic's Claude Opus, in Claude Code) wrote the Lean code, docstrings, registry entry and this description under András Z. Salamon's direction. Claude checked the Arora–Barak passages against a PDF of the 2007-01-08 web draft. András Z. Salamon checked Reischuk's statement, proof and definitions against the printed book, and has read the PR.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
