---
name: "Cancelling frame changes on self-identified simplices"
does: "Reduce invariance of a multiply glued state sum to identities on a single abstract simplex."
use_when: "A vertex has several preimages in one cell and local frame changes carry face phases."
kind: local-to-global
field: "PL topology and tensor networks"
status: conditional
checked: "CHECKED by Codex. Paired the ordered factors including self-gluings. No finite enumeration replay."
source: "https://hexagonmath.org/2612.07251v1 §2, local frame coboundary lemma and invariance theorem part (a), §5 contractions"
found: 2026-12-28
---

## Statement

**PROVED conditional on local identities.** Work over a field on finitely many abstract 4-simplices whose tetrahedral incidences are paired by vertex bijections. Allow both incidences in one cell. Fix coherent reference orders on shared faces, with trivial face stabilizers. Sum products of cell weights over finite compatible colorings, with any additional measure invariant under the relabelings below.

Assume each global vertex flip induces a bijection of compatible colorings by flipping **all** its local occurrences. For each local flip the new cell weight is the old one times a product of nonzero factors on incident facets. A facet's state and factor depend only on its current ordered data and flipped slot. Nonincident flips leave that data unchanged. On paired facets, matched flips keep data matched and have reciprocal factors. Finally the accumulated update and multiplier on each facet are independent of the order of its distinct flipped slots (check adjacent interchanges on every reachable state). Then the closed sum is unchanged by any sequence of global flips.

## Why it works

**CHECKED.** In each cell perform the local flips sequentially. On each paired facet separately sort the induced list by its reference order. Both sides now visit matched intermediate states, so their successive factors multiply to 1. This works even if no cell order induces all those sorted lists simultaneously. Sum by the coloring bijection. In the paper the signs square away and powers of a unit cancel through opposite incidence signs.

## Limits

Without the interchange identity, matching just the sets of slots is inadequate. For a boundary, retain an uncancelled boundary operator. The paper reports local enumeration in characteristics 113 and 257. I did not replay it, the PL certificates or the contractions. Invariance under bistellar moves requires additional identities. **CITED** reduction through a common ring homomorphism detects inequality when residues differ. Equal residues do not recover a value.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** For a center twist this distinguishes a removable change of frame from a surviving global flux. Test a seam with nonzero pairing against a winding cycle. The coboundary argument stops there. No size estimate, and the same cancellation works for abelian frames.
