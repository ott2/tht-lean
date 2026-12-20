Title: feat(Machines/Turing/MultiTape): alphabet reduction to a binary alphabet
PR: https://github.com/cslib-community/cslib-frontier/pull/19067
Opened: 2026-12-20, from `ott2:alphabet-reduction` at `144d3f599a`
Diff as filed: `19067-alphabet-reduction.diff` (`gh pr diff 19067` at opening)

The body below is the description as posted. Later edits on GitHub are recorded here as they
happen.

---

The complexity classes in this library are defined over the binary alphabet, but constructions such as `Turing.MultiTapeTM.hennieStearns` produce machines over larger alphabets (`HSym k Symbol`). This PR adds the bridge: a machine with `k` work tapes over a finite alphabet `Γ` is simulated by a machine with `k` work tapes over `Bool`, with exactly `3 * w` steps for each step, where `w = ⌈log₂ |Γ|⌉`. This is Reischuk's *Alphabet-Reduktion* with an explicit constant. It is also part of #4711 (Arora–Barak coverage): it covers the audit row for Claim 1.8 of Arora and Barak's 2007 web draft, which was "Endpoint not located".

**Construction** (`MultiTape/AlphabetReduction/Defs.lean`). A `Turing.BlockCode Γ w` encodes each symbol as a block of `w` binary cells. The code preserves blanks: the blank is `w` blanks, so the simulator's blank tapes already encode `tm`'s blank tapes and no initialization pass is needed. The input tape is not encoded. The input is binary and embedded in `Γ` by `ι : Bool ↪ Γ`, so the simulator reads it directly. All `k` work heads move together through three phases, each `w` steps long:
- **read:** collect the `k` blocks under the heads into the state;
- **write:** move back over the blocks, writing the encoded symbols that `tm` writes;
- **move:** move each head by one block in `tm`'s direction.

`tm`'s transition is applied at the end of the read phase, and its input-head move and output happen there. Because the heads move in lockstep, the cost per simulated step does not depend on `k`.

**Proof** (`MultiTape/AlphabetReduction/Simulate.lean`). `Represents` relates a configuration of `tm` to one of the simulator at the start of a read phase: the state matches, the input positions agree, each work tape is the block encoding of `tm`'s tape, the heads are at block boundaries, and the outputs correspond under `ι⁻¹`. Each phase has an explicit configuration (`readCfg`, `postCfg`, `moveCfg`), and each step lemma proves that two whole configurations are equal via `Cfg.ext`. `round` composes the phases into one step of `tm` in `3 * w` steps. `sim_runFrom` iterates `round`: `runFrom c t` corresponds to `runFrom c' (3 * w * t)`.

**Results** (`MultiTape/AlphabetReduction.lean`):
- `Turing.BlockCode.binary`: a binary block code of width `w` for any alphabet of at most `2 ^ w` symbols;
- `Turing.MultiTapeTM.alphabetReduce_runFrom`: if `tm` halts within `t` steps on `x.map ι`, the simulator halts within `3 * w * t` steps on `x`, and its output is `tm`'s output mapped back by `ι`;
- `Turing.MultiTapeTM.ComputesInTimeAndSpace.alphabetReduce`: the same for `ComputesInTimeAndSpace`, with space `k * (3 * w * t + 1)`;
- `Turing.MultiTapeTM.ComputableInTimeAndSpace.of_finite_alphabet` (headline): a function computed within time `t` by a machine with finitely many states over a finite `Γ`, on inputs and outputs embedded by `ι`, is computable by a binary machine with the same number of work tapes within time `3 * Nat.clog 2 (card Γ) * t`.

**Source.** Reischuk, *Komplexitätstheorie, Band I: Grundlagen* (Teubner, 1999), Theorem 1.4.10, *Alphabet-Reduktion*, p. 54:

> Jede Sprache in $`DTimeSpace_k(T,S)`$ kann von einer $`O(T)`$-zeitbeschränkten und $`O(S)`$-platzbeschränkten $`k`$-Band DTM akzeptiert werden, die in ihrem Speicher nur ein zwei-elementiges Alphabet wie etwa $`\{\beta,1\}`$ verwendet.

(Every language in $`DTimeSpace_k(T,S)`$ can be accepted by an $`O(T)`$-time-bounded and $`O(S)`$-space-bounded $`k`$-tape DTM that uses only a two-element alphabet, such as $`\{\beta, 1\}`$, in its storage.) His proof calls $`\beta`$ the blank symbol.

The headline is a function version with an explicit constant. A function with binary input and output encodings, computed within time `T` by a machine with `k` work tapes over `Γ`, is computed by a machine with `k` work tapes over `Bool` within time `3⌈log₂ |Γ|⌉T` and space `k(3⌈log₂ |Γ|⌉T + 1)`. The space bound is derived from the time bound, not from a space bound of the original machine. Frontier's work tapes have a blank besides their symbols, so the simulator's work alphabet is `{□, 0, 1}`, one symbol more than Reischuk's `{β, 1}`. Reischuk introduces `k`-tape machines on p. 26 with `k` tapes and no separate input tape; we have not checked that Theorem 1.4.10 uses this model. Here the input tape is separate from the `k` work tapes, so the two `k`s may differ by one.

Arora and Barak (web draft 2007-01-08, Claim 1.8, Section 1.2.2, printed p. 19, PDF p. 35) state the same reduction for `f : {0,1}* → {0,1}` and time-constructible `T`, over `{0, 1, □, ▷}` within `4⌈log |Γ|⌉T`. The headline assumes neither the Boolean range nor constructibility, and needs no start symbol `▷` because native tapes are infinite in both directions.

**Prior formalization.** The block code, which maps the blank to an all-blank block, is that of the Archive of Formal Proofs entry *Multitape Alphabet Reduction* (2026). The construction differs, partly because the machine models differ and partly by design. That entry covers nondeterministic machines on tapes that are infinite in one direction with a left-end marker; its input is on a tape over `Γ`, so it is encoded; and it processes one tape at a time, so a step takes `k(5w + 2) + 2` steps for `w = ⌈log₂ |Γ|⌉` and `k` tapes, the input tape included, within `(6k + 1)w`. Here the tapes are infinite in both directions and the binary input is read unencoded, both of which this library's model provides. All heads move together, which the AFP model would also have allowed, so a step takes `3w` steps for any number of tapes.

The registry entry `multitape-alphabet-reduction` (`CslibFrontierResults/Entries/AlphabetReduction.lean`) records both sources with `review := .recorded`. **The independent source check is requested on this PR.** The Arora–Barak locator was checked against a PDF of the 2007-01-08 web draft. The Reischuk theorem number, statement and page (p. 54) were checked by András Z. Salamon against the printed book.

The rows for Claim 1.8 in `results/arora-barak-2007.md` and `results/arora-barak-2007-exercises.md` (exercise 1 §5) now point to the headline. The coverage count table in `results/` was not regenerated, because the tool that produces it has no command-line interface I could run. A maintainer may need to refresh it.

**Not covered.** The reduction is for deterministic machines only (the AFP entry covers nondeterministic ones); a nondeterministic version is planned as a follow-up. The simulator's states are `tm`'s states together with buffers for `k` partial blocks; the proof shows that there are finitely many, but does not bound their number.

Authors of new files: András Z. Salamon (originator and the person whose agents did the work).

## Manual impact

- Operator's Manual: no change. No manual page lists the machine-level simulations (Hennie–Stearns is not listed either).
- Agent Operator's Manual: no change; the PR changes no workflow, tool or policy.

Quality pass:
- Q1 Reuse: checked. The PR builds on `MultiTapeTM.ofTr`/`tr_ofTr`, `runFrom_eq_of_halt`, `runsInTime_iff_halted`, `runsInTime_of_halted`, `runsInSpace_of_halted` and `MultiTapeNTM.RunPath.space_le_mul_time_add_one`. Mathlib provides `Function.Embedding.nonempty_of_card_le` (for the binary code) and `Function.partialInv` (for the output). No block code or alphabet compiler existed.
- Q2 Shipped tactics & combinators: checked. Nothing in `CslibFrontier/Tactic/` applies to step-by-step machine simulation; the proofs use `simp`, `Cfg.ext` and `omega`.
- Q3 Hypotheses, generality & boundary values: checked. `[NeZero w]` is needed (a width-0 code cannot encode a symbol), and it is omitted wherever it is unused. The headline derives `0 < Nat.clog 2 (card Γ)` from `ι : Bool ↪ Γ` rather than assuming it. Neither constructibility nor a Boolean range is assumed.
- Q4 Proof structure, length & imports: checked. `proof_lengths.py --base origin/main` reports no added proof over 60 lines; `Simulate.lean` adds 241 proof-body lines. The files are 157, 504 and 156 lines long, and the registry entry 40. Tactic imports (`Ring`, `Linarith`) are private.
- Q5 Public surface, callers & faithfulness: checked. The headline is registered, and the docstrings state the deviations. `BlockCode.dec` decodes a block by classical choice, and `BlockCode.binary` chooses an embedding; so `transition`, `alphabetReduce` and `binary` are `noncomputable`. Running machines is not a goal here.

## Validation

At `144d3f599a`, the branch merged with `main` at `a171d484cd`; that merge changes `scripts/check_bib_sources.py`, which passes again. Before it, at `17b0350130` (merged with `main` at `c566985d36`): the last four commits change module docstrings, the registry entry's scope and the Reischuk locator; at `17b0350130` the registry entry builds with `--wfail --iofail`, `python3 scripts/results_registry.py --from-source` and `python3 scripts/lint_style.py` pass, and the other checks below ran before them.
- At `e0d9940844`:
  - `scripts/build.sh … --wfail --iofail` of `CslibFrontierResults.Entries.AlphabetReduction`, which rebuilds `CslibFrontier.Computability.Machines.Turing.MultiTape.AlphabetReduction`: pass;
  - `python3 scripts/lint_style.py`, `python3 scripts/results_registry.py --from-source` and `python3 scripts/check_bib_sources.py`: pass.
- At `da3f981d55` (merged with `main` at `f4dcf4feb2`), before the documentation and bibliography commit:
  - the same build, plus `lake exe mk_all --check`, `python3 scripts/check_hygiene.py` and `python3 scripts/check_operator_manual.py`: pass;
  - `#print axioms` on the headline gives `propext`, `Classical.choice` and `Quot.sound` only.
- Not run locally: the whole-library build, `lake test`, `lake lint` and `scripts/check.sh`. These and the duplication notices are left to CI.

## AI assistance

Claude (Anthropic's Claude Opus, in Claude Code) wrote the Lean code, docstrings, registry entry and this description under András Z. Salamon's direction. The construction adapts the block code of the AFP entry *Multitape Alphabet Reduction* to this library's machine model. Claude checked the Arora–Barak locator against a PDF of the 2007-01-08 web draft. No separate agent or human has yet reviewed the statements against the source. András Z. Salamon has read the PR.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
