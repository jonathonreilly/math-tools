---
name: A polynomial test for fitting a spindle between alternating sectors
does: Convert almost-everywhere sector exclusions into a finite obstruction to three labels on an open set.
use_when: Two extra labels are forbidden at sums of directions from opposite alternating sectors.
kind: computation-to-proof
field: Euclidean graph coloring
status: proved
checked: Codex kernel-checked the radical brackets and seven integer interval comparisons in work/Spindle.lean, with the interval interpretation and geometry checked by hand.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Euclidean-plane-is-not-five-colorable-September-23-2026/paper.pdf §8, polynomial three-label region and seven-point certificate
found: 2026-12-26
---

## Statement

PROVED. Suppose a weak measurable five-coloring (equal colors at unit displacement on a null set of area times arc length) has the following property around some center, taken as zero after a rigid motion. For almost every pair of angles $a,b$ with $\sin(3a)\sin(3b)<0$, $e^{ia}+e^{ib}$ has one of the same three fixed labels. Then a contradiction follows. This is the local obstruction after the paper derives alternating sectors.

Put $l=x^2+y^2$. The open region
$$0<l<4,\qquad y^2(3x^2-y^2)^2<l^3(1-l/4)(l-1)^2$$
contains the image of the following seven vertices under $g\mapsto (35+12i)(g+(-290+149i)/250)/37$:
$$0,A,B,T,uA,uB,uT,\quad A=(\sqrt3+i)/2,\quad B=\bar A,\quad T=\sqrt3,\quad u=(5+i\sqrt{11})/6.$$

## Why it works

PROVED. For $x+iy=\sqrt l e^{i\phi}$ take $a,b=\phi\pm\arccos(\sqrt l/2)$. The polynomial inequality is exactly the negative sign condition by the triple-angle identity. The sum map is locally invertible here, so almost everywhere in this open region only the three labels occur. Two unit triangles on $AB$ force $0,T$ equal, and their rotated copies force $0,uT$ equal, though $|T-uT|=1$. Use one small common translate so every vertex is a density-one point of its color and avoids the exceptional null set. Such points exclude every same-color unit pair by the disk-and-arc argument in [the transfer lemma](continuous-color-factor.md).

## Limits

CHECKED. [Spindle.lean](../work/openai/b29/Spindle.lean) brackets $\sqrt3,\sqrt{11},\sqrt{33}$ directly at scale $10^5$ and tests the placements without the manuscript's rounded centers. Before rotation coordinates have denominator $12\cdot10^5$, afterward $37$ times that. For squared-coordinate denominator $N$ use upper endpoints for the left side and lower endpoints for each positive right factor, including the squared distance of the radius-squared interval from one. Both closed arithmetic theorems have no axioms. The interval enclosure rules, transfer and derivation of the sector hypothesis are outside Lean. I did not check the entire five-color argument.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen for Wilson pressure.
- Hadwiger–Nelson problem (2026-12-26) · ARGUED, open. For six labels a region allowing four colors would need a different finite obstruction and a new placement. The spindle itself admits four colors.
