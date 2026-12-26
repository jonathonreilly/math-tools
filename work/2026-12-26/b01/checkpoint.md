# Batch checkpoint · 26 December 2026

The 25 versioned identifiers and exact landing URLs are in papers.tsv. access.log records the SHA-256 of each source ZIP and a short file inventory. Each number is the last two digits before v1. The files under each number are the landing page, the archive in src/data and numbered text files starting at 0 in descending size order. The first landing page is in 67/page and the other landing pages are in web/page within their numbered directories. Only source text was read. No archive commands were run. The library snapshot had 1008 entries. The lane references are cmtev-skeleton-r1 with the row 2363 note and the 1 December 2026 obstruction inventory.

## Recovery and proof scope

- The web reader failed on the first landing page. Direct HTTPS retrieval worked for every landing page and versioned source, with each new download in its own fresh directory. The Clay PDF was located through the [official June path](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6).
- [Cube.lean](Cube.lean) initially failed to simplify an ordered product and then selected a later subexpression. The final proof fixes the order and rewrites specified prefixes. See first, rewrite and accepted logs.
- [Corner.lean](Corner.lean) exceeded the configured Lean memory limits on a full expansion and the first split. Symbolic coefficients for the two support lines and disabling unused linear arithmetic kept the proof within the limit. See initial, split and accepted logs.
- [Affinity.lean](Affinity.lean) first needed explicit witnesses of nonnegative products. It now checks the scalar implications over an ordered commutative ring. See initial and accepted logs.
- Accepted checks used Lean 4.33.1, one worker, sequentially. Cube and Affinity used -M650. Corner used -M740. The failed attempts have no proof weight. No paper repository, outside theorem development or lane verification was run. The log checks in [validate.py](../../../work/2026-12-26/b01/validate.py) read the accepted receipts without rerunning the proofs.

## Remaining mathematical obligations

The [pressure note](pressure.md) lacks a cutoff-uniform bound on its residual conditional variance costs. The [cube note](cube.md) concerns an obstruction on one space of observables. It has no result on the size of the physical pressure source in the obstructed direction. The analytic parts of both are hand calculations. The shortlist, precise attributions and final counts are in [coverage](../../../coverage/2026-12-26.md). The parser and file check is recorded in validation.log.
