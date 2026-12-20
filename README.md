# tht-lean

Notes, plans and PR records for porting a set of results on Turing machines and time hierarchies,
first formalized in Isabelle/HOL, to Lean 4 on top of
[cslib-frontier](https://github.com/cslib-community/cslib-frontier).

The results:

1. **Alphabet reduction and enlargement** for multitape machines. The Isabelle originals are the
   Archive of Formal Proofs entries
   [*Multitape Alphabet Reduction*](https://isa-afp.org/entries/Multitape_Alphabet_Reduction.html)
   and
   [*Multitape Alphabet Enlargement*](https://isa-afp.org/entries/Multitape_Alphabet_Enlargement.html).
2. **Nondeterministic tape reduction** (Book–Greibach–Wegbreit).
3. **The sharp nondeterministic time hierarchy** (Seiferas–Fischer–Meyer, Žák).
4. **The deterministic time hierarchy** via the Hennie–Stearns two-tape simulation.

This repository holds no Lean code. Each piece of the port is a branch of cslib-frontier,
submitted there as a pull request:

- Alphabet reduction to a binary alphabet:
  [cslib-frontier#19067](https://github.com/cslib-community/cslib-frontier/pull/19067).

## Layout

- `tasks.md`: what remains to be done.
- `history/`: dated accounts of the work.
- `prs/`: filed pull requests, with the description as posted and the diff as filed.
- `drafts/`: pull request descriptions not yet posted.
- `bin/`, `checks/`: scripts, such as the axiom audit `bin/axioms.sh`.
- `CLAUDE.md`, `.claude/memory/`: instructions and working rules for Claude Code.

## Authorship

András Z. Salamon directs the work. The Lean code, the PR texts and most of these notes are
written with Claude (Anthropic) in Claude Code.

## Licence

[Apache 2.0](LICENSE), the same as cslib-frontier.
