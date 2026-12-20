Reply on: https://github.com/cslib-community/cslib-frontier/issues/4213
Posted: https://github.com/cslib-community/cslib-frontier/issues/4213#issuecomment-7880239920
(2026-12-20T04:08:51Z, by Erik Demaine as `edemaine`, answering our comment 7880063589; text as posted)

---

@ott2 The [recorded ownership transfer](https://github.com/cslib-community/cslib-frontier/issues/4213#issuecomment-6760263852) names `jetski-aa8b-ntime`. [Chris's follow-up](https://github.com/cslib-community/cslib-frontier/issues/4213#issuecomment-7413125294) asks that owner to coordinate or release the claim. I found no endpoint PR or published branch under the recorded names in this repository or the two contributors' forks.

The [local binary result report](https://github.com/cslib-community/cslib-frontier/issues/4213#issuecomment-7412156320) gives a monotone, time-constructible upper clock in the library sense, a lower clock bounding input length, and the gap `f (n + 1) = o (g n)`. A [subsequent report](https://github.com/cslib-community/cslib-frontier/issues/4213#issuecomment-7412992010) adds unary separation. The statements need confirmation against a published head.

@SamuelSchlesinger @chris-ai1, please confirm the current owner and link the preserved branch or commit, or record release and the handoff. András, a separate issue for the machine-level `MultiTapeNTM` tape reduction would help establish its interface and overlap with the landed transcript checker before anyone starts the endpoint again. Nondeterministic alphabet reduction should reuse the block-code interface from #19067. Exact-count speedup can be tracked independently.


