---
name: Velocity-weighted Crofton determinant
does: Convert repeated contacts on rotating lines into a distance-weighted pair integral without an inverse-distance singularity.
use_when: First projection moments stall and repeated hits at a line can have unbounded multiplicity.
kind: counting
field: Integral geometry
status: proved
checked: Codex checked ordered-pair normalization, the Jacobian and the collinear convention.
source: https://hexagonmath.org/2612.07588v1 §3, counting pairs lemma and determinant estimate, §4 two-point certificate
found: 2026-12-28
---

## Statement

PROVED — Use a finite list of nondegenerate plane segments parameterized by $X=X_0+uD_X$ with constant nonzero velocity on each segment. Count copies separately and let $d\mu=du$ on the disjoint parameter intervals. For $0\le t<\pi$ put $n=(\cos t,\sin t)$, $a_X=|n\cdot D_X|$, $v_X=n'\cdot X$. Give points nonnegative measurable marks $m_X(t)$ vanishing at $a_X=0$ with bounded $m_X/a_X$ off those zeros. At almost every $(t,s)$ define
$$B(t,s)=\sum_{n\cdot X=s}(m_X/a_X)(1,v_X)^T(1,v_X).$$
For bounded nonnegative angular weight $w$,
$$2\int_0^\pi\!\int_{\mathbb R}w(t)\det B(t,s)\,ds\,dt
=\iint |X-Y|\,w(t_{XY})m_X(t_{XY})m_Y(t_{XY})\,d\mu(X)d\mu(Y),$$
where $n_{t_{XY}}\cdot(X-Y)=0$ and the diagonal contributes zero.

## Why it works

CHECKED — The determinant is half the ordered-pair sum of $m_Xm_Y(v_X-v_Y)^2/(a_Xa_Y)$. Inverting the line equations gives Jacobian rows $(-v_X,1)/(n\cdot D_X)$ and the analogous row for $Y$. The absolute determinant absorbs one velocity difference. The other equals the Euclidean separation on the joining line. Collinear carriers contribute zero on both sides by the mark convention. A single contact has rank one.

PROVED — For an upper bound the paper adds a second derivative matrix of an obstacle solution so the corrected two-by-two matrix has trace zero on the active set. Its determinant is then nonpositive. This avoids charging every pair by a single-line price.

## Limits

This identity is independent of the large numerical inequalities. The stronger barrier bound requires the obstacle estimates, admissible fields, angular interpolation and computer certificates. I did not reproduce those certificates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. A two-replica determinant suggests keeping relative motion through a change of variables, but no one-crossing parameterization of gauge configurations is known here.
- Opaque-set problem for a square — Open outside the square. First test whether the projected support interval used to pay for the first hit still contains all contacts. Excursions outside the square invalidate that budget.
