# ndtht-lean memory

The Lean port of Andras's ndtht results to cslib-frontier. Notes live here; Lean code lives in
`../cslib-frontier/.worktrees/<foundation>`. Nothing Lean goes into the ndtht repo.

## Project
- [project-lean-port](project_lean_port.md) — cslib-frontier target, clean break from ndtht, worktree per foundation, credit and authorship rules, PR #19067 state
- [feedback-frontier-prs](feedback_frontier_prs.md) — merge origin/main into frontier branches early; Andras opens PRs from a drafted description; full bin/pr-checks.sh + pr-checklist.md before a PR or review answer, otherwise build what changed

## Working rules
- [feedback-working-rules](feedback_working_rules.md) — shell (no /tmp, no loops, scripts in bin/), commits (.gitcommit.txt + -F, never rewrite history), one lemma per build, frugal builds
- [feedback-autonomous](feedback_autonomous.md) — continue autonomously; don't ask "shall I continue?"
- [feedback-gate-not-decline](feedback_gate_not_decline.md) — a permission-gate denial is usually the auto-gate, not the user's decision
- [feedback-no-estimates](feedback_no_estimates.md) — no effort or line-count estimates for proofs
- [feedback-temp-sorries-ok](feedback_temp_sorries_ok.md) — scaffolding sorries are welcome; not a licence to axiomatise
- [feedback-no-fallback](feedback_no_fallback.md) — never frame work as having an axiomatisation fallback
- [feedback-weakest-hypotheses](feedback_weakest_hypotheses.md) — weakest hypotheses; a justified generalisation stands without a consumer
- [feedback-no-sunk-cost](feedback_no_sunk_cost.md) — "already proved" doesn't justify non-uniformity
- [feedback-trust-the-tree](feedback_trust_the_tree.md) — don't re-verify frozen state; verify what changed

## Records
- [feedback-tasks-todos-only](feedback_tasks_todos_only.md) — `tasks.md` is forward-facing: action + **Left:** steps; remove done items
- [feedback-prompt-forward-looking](feedback_prompt_forward_looking.md) — `prompt.md` is an untracked forward-looking resume; narrative goes in `history/`
- [feedback-store-source-text](feedback_store_source_text.md) — transcribed source passages go verbatim into sources/<BibKey>.md at once
- [reference-bibtool-lookup](reference_bibtool_lookup.md) — find central bib entries with bibtool -X <key> refs.bib
- [feedback-qualified-names](feedback_qualified_names.md) — no short unqualified names in broad frontier namespaces; module-specific namespace or private
- [feedback-source-quotes](feedback_source_quotes.md) — short source quotations on PRs are fine; no copyright hedging
- [feedback-replies-name](feedback_replies_name.md) — every drafted reply ends with an AI-assistance line naming Andras
- [feedback-draft-format](feedback_draft_format.md) — drafts are paste-ready, no header; descriptions end with a Revisions section
- [feedback-settle-gaps](feedback_settle_gaps.md) — a choice the source leaves open is settled by the formalisation, not a deviation
