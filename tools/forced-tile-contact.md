---
name: Forcing contact through an uncovered wedge
does: Derive closed inequalities for tile configurations even when the test point already lies in two tiles.
use_when: An exact covering is rigid but pointwise membership misses the active contacts.
kind: rigidity
field: Geometric covering
status: proved
checked: CHECKED the closed-cover limit and both orientations of the line intersection.
source: https://doi.org/10.5281/zenodo.25651409 complete proof pp. 4–5, Lemma 7
found: 2026-12-26
---

## Statement

PROVED. In a finite closed-tile cover of a planar container, two tiles lie on the inner sides of supporting lines with independent outward normals \(u_1,u_2\). Their lines \(u_i\cdot X=c_i\) meet at an interior point \(P\). If all remaining tiles except one are excluded from \(P\), that last tile must contain it. The same holds for a tile line meeting a straight container side transversely in its relative interior, with the container side replacing the second tile. For a remaining tile half-plane \(u_3\cdot X\le c_3\), put \(D=\det(u_1,u_2)\). Then
\[
 \mathrm{sgn}(D)[c_3D-c_1\det(u_3,u_2)-c_2\det(u_1,u_3)]\ge0.
\]

## Why it works

CHECKED. Approach the crossing inside the open wedge outside both supporting half-planes, or along the side outside the first. Finiteness and closure force a third tile at the limit. Expand \(u_3\) in the two normals to avoid interval division by \(D\).

## Limits

For use over a box certify nonparallelism, interior location and the excluded tiles throughout it. Lines need not meet on their actual edge segments. This step alone does not certify the reported tilings.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. Compactness of a covering family does not provide a Wilson inequality.
- Covering a square by unit squares (2026-12-26). ARGUED, open for further sizes. Check first whether the candidate intersections force unique third tiles.
