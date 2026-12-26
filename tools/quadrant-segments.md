---
name: Corner segments for competing bounds
does: Certifies a strict inequality on a box by covering one-dimensional segments in a plane of two competing estimates.
use_when: Several valid lower bounds win in different parts of a parameter box and the two margins are separately affine.
kind: computation-to-proof
field: Comparison complexity
status: proved
checked: CHECKED by Codex for the convex reduction including degenerate hulls and a corner-only counterexample
source: https://arxiv.org/pdf/2612.41261#page=23 (§5.4, Lemma 5.3, pp. 23–24)
found: 2026-12-26
---

## Statement

**PROVED.** Let $X,Y,c$ be separately affine on a finite closed box. For each certified pair $(a,b)$ suppose $F(u,v)\ge\min(u-a,v-b)$ on the required range. Map every corner to $(X-c,Y-c)$. If every closed segment between two such points, including singleton segments, lies in the union of $(a,\infty)\times(b,\infty)$, then $F(X,Y)>c$ everywhere on the box.

## Why it works

**CHECKED.** Multilinear interpolation puts the image in the convex hull. In dimension two the ray in direction $(-1,-1)$ exits at a point on a corner segment. For a line or point hull the claim holds directly. Upward closure gives a *single* winning pair per point. Restricting both strict affine inequalities to a segment gives one interval for that pair. Check overlap and endpoint coverage, treating equality as failure. No monotonicity of $F$ beyond the stated certificates is needed.

## Limits

Covering the corners alone fails for points $(0,2),(2,0)$ and pairs $(-1,3/2),(3/2,-1)$ at the midpoint. Segment coverage can be stronger than necessary. The paper's charge tables were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested as a certificate for two competing scale estimates. Enclose the two simultaneous margins after subtracting uniform remainder costs. Kill the proposal if a lower hull edge has an uncovered point, or if interval enclosure of nonlinear terms costs more than the slack as the cutoff shrinks. This checks a proposed inequality and cannot supply its Wilson input.
