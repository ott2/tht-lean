---
name: feedback-tasks-todos-only
description: tasks.md is forward-facing — each item opens with the action and a "Left:" list of concrete steps; no progress narrative, no [x]; remove items when done
metadata:
  type: feedback
---

`tasks.md` holds pending work only. Two rules:

1. **Remove a done item** in the commit that finishes it; never flip `[ ]` → `[x]`. A commit line
   `Closes [tag] in tasks.md.` means the item was removed.
2. **Every item is readable as a todo at a glance:** a heading saying what to do, then a **Left:**
   list of concrete remaining steps (who decides, if it is Andras's call), then only the context a
   step needs. No dated progress paragraphs ("2026-10-29: X fixed. 2026-10-31: Y retitled …"), no
   measurement logs. When work advances, edit the *Left:* list; the narrative goes in the commit
   message and `history/`.

**Why:** Andras, 2026-11-12 (Isabelle project): items were "drifting toward changelogs again (this
is a forward-facing document) … The tasks we still need to do should be clearly articulated, not
require reading a long paragraph to deduce that something is still missing." The rewrite then
found stale facts hidden in that narrative (a size off by 10k lines, a deadline already passed),
because progress prose isn't checked the way a step list is.

**How to apply:** when touching an item, rewrite its *Left:* list rather than appending a dated
sentence. Keep a "tried and not kept" line only when it stops someone repeating a failed attempt.
Before a tidy, verify claimed facts (PR states, branch tips, declaration names) against the
frontier worktree and GitHub.
