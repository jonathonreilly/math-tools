# Reading checkpoint · 2026-12-26

**CHECKED.** Complete. All 25 papers obtained and read for the mechanism, 36 entries under tools, five selected for Yang–Mills. The function index, reading order, template, claim labels and local links were checked. No edits to the supplied library or research record.

- Input SHA-256 40576c3022778d2e11b82149e249c40216406507732786333fe0ad4bfe6198a7
- Revision and hash inventory in sources.tsv, SHA-256 6495c2b30464bafaee27880abab1b52b2a6630584c637e3016f5c6786ef6c41e. For 02 both files are pinned to the supplied commit. For 10 the abstract page gives the revision. Paper 14 is v2. The other arXiv sources are v1.
- The attempted Python downloads failed certificate verification. manifest.log records the failures. The system HTTPS client retrieved all PDFs, as recorded in download.log and inventory.log.
- The supplied library reader ran on local files only. validation-before-index.log and validation.log record the results before and after adding the subject-independent index. No index build in the external library.

## Lean 4.37.1

**CHECKED.** Successful kernel runs are Bounds.log, Envelope-pass.log and ShortTrace-first.log. SHA-256 of the corresponding sources follows.

- Bounds.lean 79250d965fff1e2e41a3bfedcdc5113b4dcdd60d86f7a2c1fb446207f4380b08
- Envelope.lean 07999bbbb4c31fd82b6555c723cd36d6d4c41012fec8c2e0ebd6cde88b4414ff
- ShortTrace.lean 68b9dac84dbcf359ca9dafec4533a950aab2487336d011cd54ef72a021a4b83f

Earlier Envelope drafts failed on an induction lemma name, a dependent induction hypothesis and a product association, respectively. First, second and third are failure logs. Only Envelope-pass.log applies to the completed file. No author projects, exhaustive searches, fits or simulations replayed.

## Open mathematics

**ARGUED.** The next decision is whether a Wilson-specific estimate on the full discarded spectral weight can hold uniformly at fixed physical size. See [gram-repair](../../../tools/gram-repair.md), [rectangle-tail](../../../tools/rectangle-tail.md) and the negative control in [plane-switch](../../../tools/plane-switch.md). The real transfer and calculus proofs are by hand. The needed weak-coupling input and the full continuum construction are outside the verified results.
