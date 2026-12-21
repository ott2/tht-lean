# Checklist for a cslib-frontier PR

What a PR from this project has to pass, learned from #19067 (first review:
`prs/19067-review-1.md`). CI runs all of it on every push, so locally check in proportion:

- **Before opening a PR, or pushing an answer to a review:** the whole local suite,
  `bin/pr-checks.sh <worktree> <merge-base> <Module>...`, and the axiom audit
  `bin/axioms.sh <worktree> checks/<file>.lean`; add `--dups` when the change adds or changes
  public definitions or statements. Then read the reviewer section below against the diff.
- **Any other push** (a fix, a docstring, a follow-up to a CI notice): build the touched modules
  with `--wfail --iofail`, plus `lint_style.py` if text changed; leave the rest to CI.

## Gating: CI fails the PR

`lean-checks` builds the PR merged into current `main`, starting from `main`'s cached outputs:

- `lake build --wfail --iofail` of the whole library, tests and lint targets: every warning is
  fatal (long lines, unused simp args, unused section variables, deprecations). Locally, build
  the touched modules and the registry entry with `scripts/build.sh <Module> --wfail --iofail`.
- `lake lint` of the affected modules, `lake exe mk_all --check` (every file imported from
  `CslibFrontier.lean`), `scripts/lint_style.py` (lines ≤ 100 characters, files ≤ 2000 lines).
- `scripts/results_registry.py --from-source` (the `register_result` entry),
  `scripts/check_bib_sources.py` (new `references.bib` records), `scripts/check_hygiene.py`, `scripts/check_changed_files.py --source-only` (changed-file lints, e.g. an `@[expose]` section with no definition; CI also runs its module-doc name lint, which needs a full build).
- An axiom audit in `CslibFrontierTests.Axioms`: only `propext`, `Classical.choice`,
  `Quot.sound`. No `sorry`, `axiom`, `native_decide`, `opaque`, `import all` or `set_option`.

## Advisory: CI posts notices, reviewers read them

These never fail the job, but a reviewer treats an unanswered notice as a finding.

- Unused private imports and proof-only `public import`s (`frontier_lint.py dead-code
  --pure-imports`): imports used only in proofs are plain `import`.
- Duplicate definitions and statements (`parallel_defs.py`, with and without `--theorems`, about
  5 minutes): a lemma that restates an existing one is replaced by it. Search
  `CslibFrontier/Computability/Machines/Turing/MultiTape/Run/` and the cslib dependency before
  stating a general `runFrom`/`step` fact (#19067 duplicated `runFrom_succ_eq_step`).
- Proof lengths (`proof_lengths.py --warn-over 60`) and hub impact (`check_hub_impact.py`).

## What the reviewer checks (policy/review.md, statements.md, taste.md)

- **Faithful headline.** A theorem cited as a source's result proves all of it: every bound the
  source states (#19067 cited Reischuk's time *and space* theorem but bounded space by time),
  with the stated parameters visible in the statement, not hidden by an existential (`k` tapes:
  state it with `ComputesFunInTimeAndSpace`, not only `ComputableInTimeAndSpace`). Disclosing a
  gap does not close it: either prove it or stop presenting the theorem as the cited one and
  track the gap with an issue.
- **Registry order.** `theorems` are the strongest, machine-level statements; weaker existential
  forms are `corollaries`.
- **Public surface.** Helpers are `private` by default; a public declaration has a caller
  outside its file or is named in the module docstring with a reason. General facts about
  `runFrom`/`step` don't belong in a leaf namespace.
- **Quality pass Q1–Q5** in the description, current at the head under review; after changes, a
  new block in a comment by the author (`policy/review.md` accepts either).
- **Audit tables.** When a `results/` row changes class, add a dated note and regenerate the
  counts with `tools/viz/audits.py` (e.g. `audits.summarize(audits.load(Path('.'))['arora-barak'])`).
- **Sources.** Locators only when checked against a copy; the independent source check by a
  non-author is needed before `review := .recorded` becomes registered.

## After review

- Answer by pushing fixes and posting a reply comment; the description stays as filed.
- A change that adds or strengthens a public statement, or adds a proof over 30 lines, is
  *substantial*: it gets a fresh review of the whole PR by a new reviewer. Say so in a comment;
  coordinators sweep for heads without a verdict, so no GitHub re-request is needed.
- Merge `main` into an open PR only for conflicts or CI fixes.
