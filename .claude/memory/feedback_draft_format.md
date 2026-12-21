---
name: feedback-draft-format
description: drafts/ files for frontier posts are paste-ready (no header to trim); PR descriptions end with a dated Revisions section linking each explaining comment
metadata:
  type: feedback
---

A file in `drafts/` that Andras will post contains only the text to paste: no preamble, no `---`
separator. Put the title, the target and any instructions in the chat message and in `tasks.md`.
When archiving to `prs/` or `posts/`, add the provenance header there.

Every PR description, when revised, keeps the current state in the body and ends (before the AI
assistance section) with a `## Revisions` section: one dated line per revision with the head SHA, a
one-line summary and links to the review and to the comment that explains it.

**Why:** Andras pastes whole bodies and had to trim the header each time; and replacing a
description silently leaves humans out of the loop, since GitHub hides old versions behind the
"edited" menu (2026-12-21).

**How to apply:** for every description draft, update the Revisions list; never link a "previous
description" (GitHub has no stable link to one). Related: [[feedback-replies-name]].
