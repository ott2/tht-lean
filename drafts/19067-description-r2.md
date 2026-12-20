Target: replacement body for https://github.com/cslib-community/cslib-frontier/pull/19067 after
pushing `3f058b76f6` (the title is unchanged). Changes from the body as filed
(`prs/19067-alphabet-reduction.md`):
- the space bound and the new headline;
- the private plumbing;
- the refreshed coverage table;
- Q1, Q4 and Q5;
- Validation.

---

The complexity classes in this library are defined over the binary alphabet, but constructions such as `Turing.MultiTapeTM.hennieStearns` produce machines over larger alphabets (`HSym k Symbol`). This PR adds the bridge. A machine with `k` work tapes over a finite alphabet `Γ` is simulated by a machine with `k` work tapes over `Bool`, with exactly `3 * w` steps for each step and at most `2 * w + 1` cells for each cell, where `w = ⌈log₂ |Γ|⌉`. This is Reischuk's *Alphabet-Reduktion* with explicit constants. It is also part of #4711 (Arora–Barak coverage): it covers the audit row for Claim 1.8 of Arora and Barak's 2007 web draft, which was "Endpoint not located".

**Construction** (`MultiTape/AlphabetReduction/Defs.lean`). A `Turing.BlockCode Γ w` encodes each symbol as a block of `w` binary cells. The code preserves blanks: the blank is `w` blanks, so the simulator's blank tapes already encode `tm`'s blank tapes and no initialization pass is needed. The input tape is not encoded. The input is binary and embedded in `Γ` by `ι : Bool ↪ Γ`, so the simulator reads it directly. All `k` work heads move together through three phases, each about `w` steps long:
- **read:** collect the `k` blocks under the heads into the state;
- **write:** move back over the blocks, writing the encoded symbols that `tm` writes;
- **move:** move each head by one block in `tm`'s direction.

`tm`'s transition is applied at the end of the read phase, and its input-head move and output happen there. Because the heads move in lockstep, the cost per simulated step does not depend on `k`.

**Proof** (`MultiTape/AlphabetReduction/Simulate.lean`). `Represents` relates a configuration of `tm` to one of the simulator at the start of a read phase. It requires:
- the state matches;
- the input positions agree;
- each work tape is the block encoding of `tm`'s tape;
- the heads are at block boundaries;
- the outputs correspond under `ι⁻¹`.

Each phase has an explicit configuration, and each step lemma proves that two whole configurations are equal via `Cfg.ext`. These configurations and lemmas are private.
- `round` composes the phases into one step of `tm` in `3 * w` steps.
- `sim_runFrom` iterates `round`: `runFrom c t` corresponds to `runFrom c' (3 * w * t)`.
- For space, `round_workTapePos` shows that during a round each work head stays within `w` cells of `w * p`, where `p` is the head position of `tm`.
- `workTapePos_runFrom_mem` lifts this to whole runs.

**Results** (`MultiTape/AlphabetReduction.lean`):
- `Turing.BlockCode.binary`: a binary block code of width `w` for any alphabet of at most `2 ^ w` symbols;
- `Turing.MultiTapeTM.alphabetReduce_runFrom`: if `tm` halts within `t` steps on `x.map ι`, the simulator halts within `3 * w * t` steps on `x`, and its output is `tm`'s output mapped back by `ι`;
- `Turing.MultiTapeTM.ComputesInTimeAndSpace.alphabetReduce`: a computation of `tm` within time `t` and space `s` gives one of the simulator within time `3 * w * t` and space `(2 * w + 1) * s`;
- `Turing.MultiTapeTM.exists_computesFunInTimeAndSpace_of_finite_alphabet` (headline): suppose a function is computed within time `t` and space `s` by a machine with `k` work tapes and finitely many states over a finite `Γ`, on inputs and outputs embedded by `ι`. Then it is computed by a machine with `k` work tapes over `Bool` and finitely many states, within time `3 * Nat.clog 2 (card Γ) * t` and space `(2 * Nat.clog 2 (card Γ) + 1) * s`;
- `Turing.MultiTapeTM.ComputableInTimeAndSpace.of_finite_alphabet`: the headline as `ComputableInTimeAndSpace`, which hides the number of work tapes.

**Source.** Reischuk, *Komplexitätstheorie, Band I: Grundlagen* (Teubner, 1999), Theorem 1.4.10, *Alphabet-Reduktion*, p. 54:

> Jede Sprache in $`DTimeSpace_k(T,S)`$ kann von einer $`O(T)`$-zeitbeschränkten und $`O(S)`$-platzbeschränkten $`k`$-Band DTM akzeptiert werden, die in ihrem Speicher nur ein zwei-elementiges Alphabet wie etwa $`\{\beta,1\}`$ verwendet.

(Every language in $`DTimeSpace_k(T,S)`$ can be accepted by an $`O(T)`$-time-bounded and $`O(S)`$-space-bounded $`k`$-tape DTM that uses only a two-element alphabet, such as $`\{\beta, 1\}`$, in its storage.) His proof calls $`\beta`$ the blank symbol.

The headline is a function version with explicit constants. A function with binary input and output encodings, computed within time `T` and space `S` by a machine with `k` work tapes over `Γ`, is computed by a machine with `k` work tapes over `Bool` within time `3⌈log₂ |Γ|⌉T` and space `(2⌈log₂ |Γ|⌉ + 1)S`. Space counts visited work cells, as everywhere in this library.

There are two differences from Reischuk's model:
- Frontier's work tapes have a blank besides their symbols, so the simulator's work alphabet is `{□, 0, 1}`, one symbol more than Reischuk's `{β, 1}`.
- Reischuk introduces `k`-tape machines on p. 26 with `k` tapes and no separate input tape; we have not checked that Theorem 1.4.10 uses this model. Here the input tape is separate from the `k` work tapes, so the two `k`s may differ by one.

Arora and Barak (web draft 2007-01-08, Claim 1.8, Section 1.2.2, printed p. 19, PDF p. 35) state the same reduction for `f : {0,1}* → {0,1}` and time-constructible `T`, over `{0, 1, □, ▷}` within `4⌈log |Γ|⌉T`. The headline assumes neither the Boolean range nor constructibility. It needs no start symbol `▷`, because native tapes are infinite in both directions.

**Prior formalization.** The block code, which maps the blank to an all-blank block, is that of the Archive of Formal Proofs entry *Multitape Alphabet Reduction* (2026). The construction differs, partly because the machine models differ and partly by design. That entry:
- covers nondeterministic machines, on tapes that are infinite in one direction with a left-end marker;
- puts its input on a tape over `Γ`, so the input is encoded;
- processes one tape at a time, so a step takes `k(5w + 2) + 2` steps for `w = ⌈log₂ |Γ|⌉` and `k` tapes, the input tape included, within `(6k + 1)w`.

Here the tapes are infinite in both directions and the binary input is read unencoded; this library's model provides both. All heads move together, which the AFP model would also have allowed, so a step takes `3w` steps for any number of tapes.

The registry entry `multitape-alphabet-reduction` (`CslibFrontierResults/Entries/AlphabetReduction.lean`) records both sources with `review := .recorded`. **The independent source check is requested on this PR.** The Arora–Barak locator was checked against a PDF of the 2007-01-08 web draft. The Reischuk theorem number, statement and page (p. 54) were checked by András Z. Salamon against the printed book.

The rows for Claim 1.8 in `results/arora-barak-2007.md` and `results/arora-barak-2007-exercises.md` now point to the headline. Exercise 1 §5 moves from T to C, with a dated note. The coverage count table was regenerated with `tools/viz/audits.py`.

**Not covered.**
- The reduction is for deterministic machines only (the AFP entry covers nondeterministic ones); a nondeterministic version is planned as a follow-up.
- The simulator's states are `tm`'s states together with buffers for `k` partial blocks. The proof shows that there are finitely many, but does not bound their number.

Authors of new files: András Z. Salamon (originator and the person whose agents did the work).

## Manual impact

- Operator's Manual: no change. No manual page lists the machine-level simulations (Hennie–Stearns is not listed either).
- Agent Operator's Manual: no change; the PR changes no workflow, tool or policy.

Quality pass:
- Q1 Reuse: checked. The PR builds on:
  - `MultiTapeTM.ofTr`/`tr_ofTr`, `runFrom_succ_eq_step`, `runFrom_eq_of_halt`, `runsInTime_iff_halted`, `runsInTime_of_halted` and `computesInTimeAndSpace_iff_exists_runPath`;
  - for space, `MultiTapeNTM.RunPath.space_le_sum_card` and `RunPath.mem_visitedByTapeHead`;
  - from Mathlib, `Function.Embedding.nonempty_of_card_le` (for the binary code), `Function.partialInv` (for the output) and `Finset.card_biUnion_le`.

  No block code or alphabet compiler existed.
- Q2 Shipped tactics & combinators: checked. Nothing in `CslibFrontier/Tactic/` applies to step-by-step machine simulation; the proofs use `simp`, `Cfg.ext` and `omega`.
- Q3 Hypotheses, generality & boundary values: checked.
  - `[NeZero w]` is needed, because a width-0 code cannot encode a symbol. It is omitted wherever it is unused.
  - The headline derives `0 < Nat.clog 2 (card Γ)` from `ι : Bool ↪ Γ` rather than assuming it.
  - Neither constructibility nor a Boolean range is assumed.
- Q4 Proof structure, length & imports: checked.
  - `proof_lengths.py --base a171d484cd` reports no added proof over 60 lines; `Simulate.lean` adds 288 proof-body lines.
  - The files are 157, 583 and 194 lines long, and the registry entry 47.
  - Tactic imports (`Ring`, `Linarith`) and proof-only imports are private.
  - `frontier_lint.py dead-code --pure-imports` reports no unused imports.
- Q5 Public surface, callers & faithfulness: checked.
  - The headline states the tape count and a space bound in terms of the original space. It and the machine-level statements are registered.
  - The configurations and lemmas inside a round are private. `Simulate.lean`'s module docstring names what it offers.
  - `BlockCode.dec` decodes a block by classical choice, and `BlockCode.binary` chooses an embedding. So `transition`, `alphabetReduce` and `binary` are `noncomputable`; running machines is not a goal here.

## Validation

At `3f058b76f6`, which addresses the review of `144d3f599a` (merge base with `main`: `a171d484cd`; a trial merge with `main` at `9fe8928fb2` is clean):
- `scripts/build.sh … --wfail --iofail` passes for `…MultiTape.AlphabetReduction.Simulate`, `…MultiTape.AlphabetReduction` and `CslibFrontierResults.Entries.AlphabetReduction`.
- `lake exe mk_all --check`, `python3 scripts/lint_style.py` and `python3 scripts/results_registry.py --from-source` pass.
- `python3 scripts/frontier_lint.py dead-code --pure-imports --base a171d484cd` reports no unused imports.
- `#print axioms` on `exists_computesFunInTimeAndSpace_of_finite_alphabet`, `ComputableInTimeAndSpace.of_finite_alphabet`, `ComputesInTimeAndSpace.alphabetReduce` and `alphabetReduce_runFrom` gives `propext`, `Classical.choice` and `Quot.sound` only.
- Earlier, at `144d3f599a` and before: `check_bib_sources.py`, `check_hygiene.py` and `check_operator_manual.py` passed. `references.bib` has not changed since.
- Not run locally: the whole-library build, `lake test`, `lake lint` and `scripts/check.sh`. These and the duplication notices are left to CI.

## AI assistance

Claude (Anthropic's Claude Opus, in Claude Code) wrote the Lean code, docstrings, registry entry and this description under András Z. Salamon's direction. The construction adapts the block code of the AFP entry *Multitape Alphabet Reduction* to this library's machine model. Claude checked the Arora–Barak locator against a PDF of the 2007-01-08 web draft. An automated review agent (schoppmp-rev-19067) reviewed the PR. No non-author has yet compared the statements with the sources. András Z. Salamon has read the PR.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
