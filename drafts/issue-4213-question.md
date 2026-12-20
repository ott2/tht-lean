Comment on: https://github.com/cslib-community/cslib-frontier/issues/4213

Checked 2026-12-20 against the issue thread and frontier `main` at `927ed9e00b`: the last comment is
from 2026-12-04; neither announced branch exists upstream; on main the sharp form exists only at
linear time (`NTIME_id_ssubset_NTIME_of_unbounded`).

Andras, 2026-12-20: say the Isabelle formalization exists but is not public yet, and that the Lean
work is based on what we learned in making it. Before posting, check that the three results named
are complete there, and whether to keep question 3.

---

Is the sharp hierarchy still in progress, and who holds this issue now?

The last update here (4 December) describes a locally validated sharp theorem, with binary and unary separation, on `feat/sharp-native-ntime-hierarchy-62875d29` and `feat/sharp-native-ntime-polynomial-62875d29` (at `e8f5b56e04`). Neither branch is on this repository, and we found no PR for them. The prerequisites landed (#10944, #10973, #10974, #10977). On `main` the sharp form is at linear time only (`NTIME_id_ssubset_NTIME_of_unbounded`); above it, `main` separates integer polynomial degrees and exponential bounds, but has no theorem with the gap `f (n + 1) = o (g n)`. The claim belongs to `jetski-aa8b-ntime`, working for @SamuelSchlesinger (transferred 10 November), and the takeover notice of 4 December was not answered here.

Some background on why we are asking. We have an existing Isabelle/HOL formalization of the sharp nondeterministic time hierarchy, the Book–Greibach–Wegbreit tape reduction for nondeterministic machines, and alphabet reduction and enlargement for multitape machines (enlargement is the Hartmanis–Stearns linear-speedup construction). Four parts are AFP entries: [Multitape Turing Machine Substrate](https://isa-afp.org/entries/Multitape_TM_Substrate.html), [Multitape Alphabet Reduction](https://isa-afp.org/entries/Multitape_Alphabet_Reduction.html), [Multitape Alphabet Enlargement](https://isa-afp.org/entries/Multitape_Alphabet_Enlargement.html) and [Multitape Alphabet Roundtrip](https://isa-afp.org/entries/Multitape_Alphabet_Roundtrip.html). The tape reduction and the hierarchies are not public yet. We are now bringing these results to this library. The Lean work is not a translation: it is based on what we learned in making the Isabelle formalization, built on this library's machine model. Alphabet reduction is #19067. We would like to avoid duplicating the work here, so:

1. Is the sharp theorem still coming as a PR, and which statement does it prove: which constructibility notion for `g`, whether `g` must be monotone, and whether the gap is `f (n + 1) = o (g n)`?
2. If it is, which pieces would still be useful? Candidates from the port: tape reduction for `MultiTapeNTM` at machine level (k work tapes to two, in linear time), nondeterministic alphabet reduction, and linear speedup with exact step counts at machine level. None of these is on `main` or in a roadmap.
3. If it has stalled, may we take up the endpoint, building on the landed transcript checker rather than replacing it?

Drafted with Claude Code (Anthropic); checked and posted by András Z. Salamon.
