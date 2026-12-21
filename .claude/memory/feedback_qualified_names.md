---
name: feedback-qualified-names
description: No unqualified short identifiers in global/broad namespaces in frontier contributions; put new names in a construction- or module-specific namespace
metadata:
  type: feedback
---

Don't contribute short or generic identifiers directly into a broad namespace (`Turing`,
`Turing.Cfg`, `Turing.MultiTapeTM`) of cslib-frontier. Put new declarations in a namespace
specific to the construction or module (`Turing.MultiTapeTM.AlphabetReduction.BlockCode`,
`Turing.InputMap.…`), or make them private when they have one caller.

**Why:** Andras, 2026-12-21: "we should not be contributing unqualified short identifiers in
global scope to such an active project." #19067 broke CI when our new `Turing.Cfg.inputSymbol_map`
collided with main's lemma of the same name (different statement), visible only when a module
imported both.

**How to apply:** before committing, list the new public declarations
(`git diff origin/main...HEAD -- '*.lean' | grep -E '^\+(public )?(noncomputable )?(theorem|lemma|def|structure|inductive|abbrev) '`)
and check each one's full name; `git grep` main for the name too. Related:
[[feedback-frontier-prs]].
