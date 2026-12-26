# Batch checkpoint

Completed on 2026-12-26. The 25 manifest rows, 40 tool entries and eight priorities are in [coverage](../../../coverage/2026-12-26.md). The earlier Gaussian permanent and swap projection entries have local replacements. No writes to the source library or research record.

## Sources

- Source inventory gives manifest ordinal, id, SHA-256 of the downloaded source, then line count for the TeX or page count for a PDF. Item 1 uses paper/main.tex from c083e31 in 01z/release.zip. Items 2–25 use the versioned PDFs in NNp/doc.pdf. The archive was read as data. No paper code was run.
- [Reading helper](../../../work/2026-12-26/b00/read.py) takes page selections such as `python3 -I work/read.py 12:4-6` from the batch root, or TeX line selections for item 1. The proof sections used for each tool are recorded in its source field.
- The initial web reader did not resolve the first two records. Direct HTTPS access to the landing pages and full sources worked. The landing pages are in 01 and 02. An outdated Clay PDF path gave an HTML 404, retained in clay/404.html. The current [Clay statement](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) was available through the web reader. The 404 was outside the manifest.
- Validation records manifest and library index hashes. [Validator](../../../work/2026-12-26/b00/validate.py) takes the read-only library path as a positional argument and checks the local copies against its template and index. It checks metadata, mapping, paths, final counts, source hashes and successful Lean logs. It does not assess mathematical correctness or availability of third-party citations.

## Proof checks and failed route

Lean 4.37.1, one job per invocation, memory option -M640. No external projects rebuilt.

| Source | Log | Scope |
|---|---|---|
| [ChordCheck](ChordCheck.lean) | chords | Finite binding and interleaving predicates, no axioms |
| [Pressure](Pressure.lean) | pressure | Integer coefficient identity, integer budget and arbitrary-order finite differences |
| [Geometric](Geometric.lean) | geometric | All matched integer power sums and top-label separation |
| [Abel](Abel.lean) | abel | Signed prefix comparison in integer units and exact rational thresholds |

The first Pressure attempt failed on an invalid rewrite. Explicit recurrence equalities fixed it. The final declarations use at most propext, Classical.choice and Quot.sound. The logs are scoped to the displayed declarations. Hand arguments include the capped integral estimate, the Markov realization, the conditional SU(2) layer calculation, and the implications of the transfer hypotheses.

## Open obligations

The Gaussian layer comparison diverges at large beta. Finite heat trace agreement permits separated spectral edges in an abstract model. Conditional Gram projections in [pairing-projection](../../../tools/pairing-projection.md) give a nonnegative decomposition. The next decision is whether the Wilson exchange mixture can meet its two uniform bounds. Test the plaquette difference at level two and the spin-one-half output of adjacent high spins before trying to sum all levels. No uniform estimate or continuum gap has been established. The external formalizations, upstream arithmetic inputs and physical constructions remain unaudited.
