---
name: Recovering circuit signs across a convex shear
does: Lift a flip of a section to a cone extension test after undoing a piecewise linear shear and restoring a cap.
use_when: Each simplex lies in a linearity region but a flip circuit may cross regions.
kind: local-to-global
field: Polyhedral geometry
status: proved
checked: CHECKED by hand the defect formula, axis coefficient and supporting-plane argument.
source: https://arxiv.org/pdf/2612.36749v1 §7.2 pp. 19–22 Lemma 7.1
found: 2026-12-29
---

## Statement

PROVED in a two-layer fan. CHECKED reusable criterion. Take rays $r_s=(x_s,z_s)$ and $w_s=(x_s,z_s+H(x_s))$ with positive last coordinates after shearing, $H$ a maximum of finitely many linear forms. Suppose non-cap faces of a simplicial fan correspond to the faces of a geometric triangulation on a positive horizontal section of the $w_s$. On each cone one form realizes $H$ on all its generators. The remaining cones join a lower apex to boundary faces. For a flip with minimally dependent signed support $P,M$, old faces $C_p=(P\setminus\{p\})\cup M$ with common link, write its positively rescaled relation
$$\sum_P a_pw_p=\sum_M b_m w_m,\quad a_p,b_m>0.$$
If $\delta=\sum_P a_pH(x_p)-\sum_M b_mH(x_m)$ is zero, or the vertical ray $r_o=(0,1)$ belongs to $M$ with $b_o>\delta>0$, the original rays have a relation of the same signs. For every face $M\cup D$ with $D$ disjoint from both supports, every $C_p\cup D$ is a face, including across the cap.

## Why it works

CHECKED. For each $p$ choose a realizing form $L_p$ on $C_p$. The horizontal relation gives $\delta=a_p(H(x_p)-L_p(x_p))\ge0$. Undoing the shear subtracts $\delta r_o$ on the right. This eliminates many candidates using just the list of possible single-ray slacks. In the paper, when $o\in M$ and all other involved rays have $H=z=1$, comparing heights gives $b_o=2\delta$.

Without the cap, every maximal simplex containing $M$ disappears, since $P$ becomes a face and the two relative interiors meet. The common link therefore supplies all replacements. With the apex present, remove it. A supporting plane containing $M$ and the remaining extra vertices contains a strictly positive convex combination of $P$, hence all of $P$. The replacements are still boundary faces and the apex can be restored.

## Limits

ARGUED. A positive defect with no axis on the right needs another argument. The paper excludes it by its two-layer incidences. I have not verified the full contraction enumeration. The toric conclusion additionally uses the CITED cone extension criterion.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no use seen.
- Connectivity of three-dimensional flip graphs (2026-12-29) — ARGUED untested. In a proposed smaller example list single-ray slacks first. A positively defective circuit avoiding the axis defeats this lifting test.
