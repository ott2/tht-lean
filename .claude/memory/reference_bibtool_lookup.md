---
name: reference-bibtool-lookup
description: Look up central bibliography entries with `bibtool -X <key> refs.bib` (case-insensitive key regex), not by grepping contents
metadata:
  type: reference
---

`refs.bib` in the notes repo is an ignored symlink to Andras's central bibliography. To find an
entry, run `bibtool -X <key> refs.bib`: it matches keys case-insensitively (a partial key such as
`reischuk` works) and prints whole entries, `annote` included. Grepping for guessed contents
misses entries. Source statements often live in the `annote`; see [[feedback-store-source-text]].
