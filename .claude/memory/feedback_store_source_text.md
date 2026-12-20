---
name: feedback-store-source-text
description: "Source passages Andras types in (German etc.) are stored verbatim in sources/<BibKey>.md at once, not paraphrased into tasks.md"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 6d22fb9d-7010-4bd5-8a40-f9bf59d15d4a
  modified: 2026-12-20T22:47:04.550Z
---

When Andras transcribes passages from a source (theorem statements, proofs, definitions), store
the original text verbatim in `sources/<BibKey>.md` in the notes repo straight away, with page
locators; tasks.md holds only findings and a pointer. Correct only obvious typing slips, and list
them.

**Why:** he types them so they are kept ("We should be storing the German, I typed it for that
reason"); paraphrases in tasks.md get pruned and lose the wording reviewers check against.

**How to apply:** on receiving a transcription, append it to the source file in the same turn and
commit. Related: [[project-lean-port]].
