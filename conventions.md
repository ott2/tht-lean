# Model conventions and source correspondences

What the Lean port assumes about machines, where each choice comes from, and how it matches or
differs from each source we cite. Sources are quoted in `sources/<BibKey>.md`. Expect to revise
this during the NTH work; each choice below says whether it is CSLib's (changing it means
changing upstream) or ours (local to a construction).

## 1. The native model (CSLib, pinned; not ours to change)

| Aspect | Convention | Lean |
|---|---|---|
| Input tape | Read-only, holds the input between blank end cells at positions `0` and `n + 1`; head starts at `1`, moves both ways, clamped to `0 … n + 1` | `Cfg.inputPos : Fin (n + 2)`, `Cfg.init`, `moveInputPos` |
| Work tapes | `k` tapes, indexed by `ℤ` (infinite both ways), initially blank, one head each, starting at `0` | `Cfg.workTapes`, `Cfg.workTapePos` |
| Output tape | Write-only list; a step appends at most one symbol | `Cfg.output`, `Action.output : Option Symbol` |
| Tape count | `k` counts work tapes only; input and output tapes are extra | `MultiTapeTM k …` |
| Alphabet | One type `Symbol` for all three tapes; a work cell is `Option Symbol`, blank `none ∉ Symbol`; no start symbol | |
| Transitions | Deterministic: a function (`MultiTapeTM.tr`, `ofTr`); nondeterministic: a relation (`MultiTapeNTM.Tr`), possibly empty (stuck) | |
| Action | Input move; per work tape an optional write and a move; optional output symbol; next state, `none` = halt | `Action` |
| Halting | Next state `none`; a halted configuration steps to itself | `step_of_halt` |
| Time | `RunsInTime x t`: every computation path of at least `t` steps ends halted (strong: all paths, every input) | `MultiTapeNTM.RunsInTime` |
| Space | `RunsInSpace x s`: every computation path visits at most `s` cells: for each work tape, the distinct positions its head occupies (start cell included), summed over tapes; input and output tapes not counted | `RunPath.space`, `MultiTapeNTM.RunsInSpace` |
| Computation | `ComputesInTimeAndSpace x y t s`: halts with output `y`, within `t` and `s`; bounds per input | `MultiTapeTM.ComputesInTimeAndSpace` |
| Functions | `ComputesFunInTimeAndSpace encIn encOut f t s`: per input `a`, through binary encodings; `ComputableInTimeAndSpace`: some `k`, `Bool` alphabet, finite states | |
| NTIME | `DecidesInTime`: every path halts within the bound, accept = output `[true]`, stuck paths reject | frontier `NTIME` |

## 2. Our choices (local to a construction)

- **Alphabet reduction** (#19067):
  - The input is binary, embedded by `ι : Bool ↪ Γ`. This is forced: one alphabet serves all
    tapes, so a machine over `Bool` reads `Bool`.
  - The generic simulator takes any blank-preserving block code. The headline uses
    `BlockCode.blankZero` (Reischuk's code: the blank cell is all zeros, and 0 is written as the
    blank), with width `⌈log₂ (|Γ| + 1)⌉`.
  - All heads move together. A continuing round takes `3w` steps. A halting round stops at its
    decision step, which still moves each work head one cell left.
  - Output symbols outside the image of `ι` are dropped.
  - Bounds are per input, inherited from CSLib.
- **Tape reduction, NTR** (branch `ntr`, local):
  - Weak form: halted paths correspond, with time `(3k + 2)T + 2k` for *some* halting path.
    Strong `NTIME` waits for the generic weak-to-strong theorem (`[weak-strong]`).
  - The simulator's alphabet is `Γ ⊕ Entry`, and the input is embedded by `Sum.inl`.
- **Hennie–Stearns** (frontier main): the alphabet is `HSym k Γ`, the input is embedded by
  `Sum.inl`, and the simulator has two work tapes.

## 3. Sources

### Reischuk 1999, Theorem 1.4.10 (`sources/Reischuk1999.md`)

| Aspect | Reischuk | Native | Effect on the citation |
|---|---|---|---|
| Machines | TM-Akzeptoren with storage `G` (p. 49); a `k`-Band TM has `k` linear bands, one head each (p. 11); with several linear bands, as a rule no separate input or output tape: the first work band holds the input, another the output (§1.1.2) | Separate read-only input and write-only output, plus `k` work tapes | Open, and the text does not settle it: nothing in §1.4 up to p. 54 (Thm. 1.4.8, Cor. 1.4.9, Thm. 1.4.10) fixes input placement or alphabets (Andras, 2026-12-21). Under the §1.1.2 default his `k` includes the input band, unlike ours; conversion (copy the input to a work tape) not formalised |
| Storage alphabet | Two elements, `{β, 1}`; proof: `log \|Σ\|` bits, `β` for 0 | Cells `Option Bool` | Matched by `blankZero` + `alphabetReduce_workTapes_ne` |
| Input alphabet | Arbitrary `Σ_E` | Binary (single alphabet) | Deviation, stated |
| Time | `time_M(X)` = length of the computation; `T`-bounded: `≤ T(\|X\|)` for all `X` (Def. 1.4.2); weak form named separately | Strong, per input | Match |
| Space | Cells a head enters (Def. 1.1.2), not counting a cell entered, never left, blank unchanged; worst case per length (p. 46) | Visited cells, start cells included, per input | Measures differ by at most `k`; our bound is `O(S)` in his for `S ≥ 1`; at `S = 0` no block simulation keeps storage unused |
| Object | Languages, `L(M)` | Functions | A language is its characteristic function |
| Constants | `O(T)`, `O(S)` | `3w·T`, `(2w + 1)·S`, `w = ⌈log₂ (\|Γ\| + 1)⌉` | Explicit; his `\|Σ\|` = our `\|Γ\| + 1` |
| Storage tapes | Def. 1.1.1: one-way infinite; Def. 1.1.3 (TM-Speicher): node set `ℕ` or `ℤ`; "linear" (p. 11) only distinguishes a band from trees and multidimensional storage (Andras, 2026-12-21), so a `k`-Band TM may have two-way bands | Two-way, `ℤ`-indexed; the simulator's heads reach cells `−1` and `−2` | Match with the `ℤ` instance; head start on a `ℤ` band unchecked |
| Not checked | Left-end behaviour and head start (Def. 1.1.1), `L(M)`'s acceptance condition, input-head conventions | | |

### Arora and Barak 2007 web draft, Claim 1.8 (`sources/AroraBarak07.md`)

| Aspect | Arora–Barak | Native | Effect |
|---|---|---|---|
| Tapes | `k` tapes, one-way infinite, `▷` in the first cell; head stays when moving left from it | Two-way work tapes, no start symbol | No conversion claimed (their Claim 1.11 is the conversion) |
| Tape count | `k` includes the input tape; the output tape is the last of the `k − 1` read-write tapes | `k` work tapes; separate write-only output | Different `k` |
| Alphabet | `Γ ∋ □, ▷, 0, 1`; reduced to `{0, 1, □, ▷}` | `Γ` excludes the blank; reduced to two values | Their alphabet for our machine is `Γ ∪ {□, ▷}`; our bound is within theirs |
| Time | Def. 1.4: at most `T(\|x\|)` steps on every `x` | Strong, per input | Match |
| Hypotheses | `f : {0,1}* → {0,1}`, `T` time-constructible (`T(n) ≥ n`) | Neither needed | Ours is more general |
| Constant | `4 ⌈log₂ \|Γ\|⌉ T` (footnote 3: log base 2, rounded up) | `3 ⌈log₂ (\|Γ\| + 1)⌉ T` | Within theirs |
| Space | Not in Claim 1.8; Def. 4.1 counts ever-nonblank cells (audit: source issue) | Visited cells | — |
| Status | | | Audit: "Covered in the native model" (row 1.8, exercise 1 §5) |

### Salamon and Wehar, AFP *Multitape Alphabet Reduction* (Isabelle)

From the AFP abstracts, which Andras proofread, and our module docs; not checked against the
Isabelle proofs (in `../ndtht`, read-only). Where the NTH work needs a detail, check the proofs;
if they differ from the abstract, record what the proofs say.

| Aspect | AFP entry | Native |
|---|---|---|
| Machines | Nondeterministic, `k` tapes including the input, one-way with a left-end marker | Deterministic here; two-way work tapes; separate input |
| Alphabet | `sym4 = {BLANK4, LE4, BIT0, BIT1}`, `b = ⌈log₂ \|Γ_M\|⌉`, `\|Γ_M\| ≥ 4` | Two values, `w = ⌈log₂ (\|Γ\| + 1)⌉` |
| Input | Encoded | Binary, read unencoded |
| Time | Accepts within `(6k + 1) b T(\|w\|)` when `M` accepts within `T` | `3w` per step, any `k` |

### Book, Greibach and Wegbreit 1970 (NTR; not yet in `sources/`)

- Definition 1.4 uses strong acceptance. Weak and strong acceptance define the same families when
  `f` is constructible or real-time countable (pp. 610, 617).
- Their theorem reduces to one stack and one pushdown store, through AFLs. Li 1985, Lemma 1,
  sketches three tapes; in the native model, with the input on its own tape, Li's layout uses
  two work tapes.
- Our NTR is the weak form (§2). For `NTIME` it needs the weak-to-strong theorem, for which
  Reischuk's Definition 1.4.2 gives a locator naming both notions.

## 4. Where revisions are likely (NTH)

- **Weak vs strong time for NTMs.** CSLib's `NTIME` is strong, our NTR is weak, and Reischuk
  and BGW name both. Bridging them needs constructible `T`.
- **One alphabet for all tapes.** It forces binary input for binary machines, and the
  embeddings `Sum.inl` and `ι` everywhere. A hierarchy over a fixed input alphabet may want a
  separate input alphabet.
- **Tape counts.** CSLib's `k` excludes the input and output tapes; Arora–Barak's includes both, Reischuk's by default includes them (§1.1.2),
  and the AFP entries include the input. Every cited tape count needs the translation.
- **Space at zero.** CSLib counts start cells, while Reischuk discounts an untouched final cell.
  The two differ by at most `k`, which matters only for constant space.
- **Space measure.** Visited cells (CSLib, Reischuk) differ from ever-nonblank cells
  (Arora–Barak Def. 4.1, a source issue in the audit).
- **One-way vs two-way tapes.** The Isabelle entries, Arora–Barak and Reischuk (Def. 1.1.1) use one-way tapes; CSLib
  uses two-way tapes. No conversion is formalised (Arora–Barak Claim 1.11 is "not located").
