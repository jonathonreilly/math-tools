---
name: Moment-curve lift for prescribed pencils
does: Converts the largest gap of restricted angle sums into a covering radius for spanned hyperplanes.
use_when: The planes must share generating points and a free choice of normals would solve the problem.
kind: construction
field: Discrete geometry
status: proved
checked: CHECKED by Codex, interpolation identity and limiting distances by hand
source: https://arxiv.org/pdf/2612.32629v1#page=8 (pp. 8–10, Lemmas 2.1–2.2)
found: 2026-12-22
---

## Statement

PROVED. Take $n\ge d\ge2$ distinct angles in $(0,\pi)$, $x_k=-\cot\theta_k$, $t_k=\eta(x_k,\ldots,x_k^{d-2})$ (empty for $d=2$). Choose $\eta>0$ with every $\|t_k\|^2<1/2$. Put $y_k=(t_k,s/(i-x_k))$ in $\mathbb R^{d-2}\times\mathbb C$, $0<s\le1/\sqrt2$. These are in the closed unit ball. Every $d$ of them span a hyperplane. If $G$ is the largest cyclic gap modulo $\pi$ of the sums over **distinct** $d$-subsets, the maximum in the unit ball of distance to the nearest such plane tends to $\sin(G/2)$ as $s\downarrow0$.

## Why it works

CHECKED. On a subset let $P=\prod(X-x_k)$. Comparing the leading coefficient in Lagrange interpolation kills every power through $d-2$ with weights $1/P'(x_k)$. Interpolating the constant one at $i$ gives the weighted lift sum $1/P(i)\ne0$, of argument $-\sum\theta_k$. Thus one actual direction is purely vertical. The other $d-2$ directions can be chosen with independent fixed base projections by Vandermonde and lifts tending to zero. The limiting bases retain rank, so projections converge uniformly on the ball. The farthest transverse unit vector bisects the largest gap.

## Limits

Fix the angles before shrinking. There is no uniform conditioning as nodes collide. This gives an infimum bound. I did not check the paper's computer-assisted optimality result.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Prescribing directions of flat spans supplies no control of Wilson weights.
- Spanned-plank conjecture (paper §10, 2026-12-22) — open. Test near-uniform restricted sumsets against the counting lower bound on the largest gap.
