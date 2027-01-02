---
name: Reconstruction of intervals from expanded coverage
does: Peel apart a disjoint interval family from the multiplicity function of its centred dilates.
use_when: You know the original support but its internal breaks are invisible after expansion.
kind: construction
field: Inverse combinatorics
status: proved
checked: Codex integrated the two partial moments and checked that the peeling survives gaps.
source: https://hexagonmath.org/2612.09423v1 §18.1 overlap reconstruction, lines 653–667
found: 2026-12-29
---

## Statement

**PROVED.** Let U be the union of a finite family of pairwise disjoint half-open bounded intervals of positive lengths. Fix \(1<\alpha\le2\). Given U and \(C=\sum_I1_{I^*}\) where each interval is enlarged about its centre by α, the family is uniquely recoverable. Endpoint conventions are immaterial up to null sets.

## Why it works

**CHECKED.** On nonempty U the coverage is at least one almost everywhere and its integral there is strictly below \(2|U|\) since the leftmost interval spills out. Choose y in the interior of a region of coverage one inside U. Put \(G=C-\alpha1_U\). All other intervals and their expansions either lie wholly to the right or have cancelling mass and first moment on the left. For the interval of length k and centre c containing y, write z=y−c. Then
\[
 \int_{-\infty}^y G=-(\alpha-1)z,\qquad
 \int_{-\infty}^y(y-t)G(t)\,dt
 =\tfrac{\alpha-1}{2}\bigl(\alpha k^2/4-z^2\bigr).
\]
The first integral determines z, the second the positive k. Remove this interval from U and its expanded indicator from C. The same strict integral bound holds on the remainder.

## Limits

For α>2 the counting argument need not supply a singly covered point. At α=1 all internal cuts are lost. Exact moments are assumed. I did not check the further reductions in the number of Hilbert polynomials needed.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No use seen. The excitation spectrum does not supply disjoint base intervals and an observed centred dilation profile.
