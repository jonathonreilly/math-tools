---
name: Gluing cyclic deletions with three anchors
does: Constructs a common alternating order from cyclic deletion minors and localizes the exceptional bases.
use_when: A rank induction needs strictness or uniqueness and different deletions may use different orders and signs.
kind: rigidity
field: Oriented matroids
status: proved
checked: CHECKED by Codex via circuit parity, overlap normalization and triple coverage.
source: https://hexagonmath.org/2612.07638v1 §3, Lemmas 17–20, pp. 4–5
found: 2026-12-28
---

## Statement

**PROVED.** Let a uniform oriented matroid of rank \(r\ge3\) on \(n\ge r+4\) labels have cyclic deletions at every label of \(H\), \(4\le |H|\le r+1\). Cyclic means that, after label reorientations and a common sign, its chirotope is positive on all increasing \(r\)-tuples in some order. There is one such order, reorientation and sign for all bases missing some member of \(H\). In particular \(r+1\) cyclic deletions force cyclicity and \(r\) leave at most the basis \(H\) undetermined.

## Why it works

**CHECKED.** In an alternating order on at least \(r+2\) points, a pair is consecutive on the circle iff its circuit-sign product is constant on all circuits through it. For a non-neighbor pair exchange one point from either intervening arc while keeping \(r-2\) others fixed. This reverses the product by alternating parity. The criterion survives reorientation. Thus the circle is intrinsic. Pick three labels outside \(H\), cut at the first and orient using the other two. Rotation or reversal can be absorbed into sign choices (moving an endpoint across an \(r\)-tuple costs \((-1)^{r-1}\) when present). Fix the first anchor's reorientation. On each overlap of size \(n-2\), comparing two bases differing in one element forces the ratios of all label signs to agree, and then one common basis fixes the global sign. Pairwise comparisons now glue. Each triple occurs together in a deletion since \(|H|\ge4\), giving transitivity.

## Limits

**CHECKED.** Small overlaps need not identify the circle. One exceptional basis can still change the arrangement. The paper handles that case separately by a three-term sign relation and lost complete words. I did not replay its finite search or Lean verification.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct use. Residual gauge symmetry need not reduce to an order and signs.
- **Roudneff's conjecture in higher dimensions, ARGUED.** Combine with duality to find a label with two noncyclic minors unless the exceptional-basis case intervenes. The small sizes still require separate bounds.
