# tht-lean

Notes, plans and PR records for porting a set of results on Turing machines and time hierarchies,
first formalized in Isabelle/HOL, to Lean 4 on top of
[cslib-frontier](https://github.com/cslib-community/cslib-frontier).

The results:

1. **Alphabet reduction and enlargement** for multitape machines; enlargement is the
   Hartmanis–Stearns linear-speedup construction.
2. **Nondeterministic tape reduction** (Book–Greibach–Wegbreit).
3. **The sharp nondeterministic time hierarchy** (Seiferas–Fischer–Meyer, Žák).
4. **The deterministic time hierarchy** via the Hennie–Stearns two-tape simulation.

Four parts of the Isabelle formalization are entries in the Archive of Formal Proofs:
[*Multitape Turing Machine Substrate*](https://isa-afp.org/entries/Multitape_TM_Substrate.html)
(the machine model),
[*Multitape Alphabet Reduction*](https://isa-afp.org/entries/Multitape_Alphabet_Reduction.html),
[*Multitape Alphabet Enlargement*](https://isa-afp.org/entries/Multitape_Alphabet_Enlargement.html)
and
[*Multitape Alphabet Roundtrip*](https://isa-afp.org/entries/Multitape_Alphabet_Roundtrip.html)
(the two composed). The rest is not public yet. The Lean work is not a translation: it builds on
what was learned in making the Isabelle formalization, on cslib-frontier's own machine model.

This repository holds no Lean code. Each piece of the port is a branch of cslib-frontier,
submitted there as a pull request:

- Alphabet reduction to a binary alphabet:
  [cslib-frontier#19067](https://github.com/cslib-community/cslib-frontier/pull/19067).

## Layout

- `tasks.md`: what remains to be done.
- `history/`: dated accounts of the work.
- `prs/`: filed pull requests, with the description as posted and the diff as filed.
- `posts/`: comments posted on frontier issues, as posted.
- `drafts/`: pull request descriptions and comments not yet posted.
- `bin/`, `checks/`: scripts, such as the axiom audit `bin/axioms.sh` and the local PR checks
  `bin/pr-checks.sh`.
- `pr-checklist.md`: what a cslib-frontier PR must pass, and what its reviewers look for.
- `CLAUDE.md`, `.claude/memory/`: instructions and working rules for Claude Code.

## Authorship

András Z. Salamon directs the work. The Lean code, the PR texts and most of these notes are
written with Claude (Anthropic) in Claude Code.

## Licence

[Apache 2.0](LICENSE), the same as cslib-frontier.
