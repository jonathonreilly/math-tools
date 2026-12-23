---
name: Perron optimization of weighted maximal minors
does: Recover a maximizing real frame by solving an ordinary symmetric eigenvalue problem.
use_when: Plücker coordinates have multiplicative weights and the optimizing exterior vector must be decomposable.
kind: bound
field: Convex geometry
status: proved
checked: Codex checked the Pfaffian expansion, odd-dimensional contraction and column scaling derivative.
source: https://hexagonmath.org/2612.05770v1 §§2–3 and §5, quadratic identity and fitting lengths
found: 2026-12-22
---

## Statement

PROVED. Take $n\ge d\ge2$, $r_i>0$, $r_I=\prod_{i\in I}r_i$. Form the skew matrix $L$ with $L_{ij}=r_i r_j$ for $i<j$, adding a first index 0 with $r_0=1$ only for odd $d$. For increasing $d$-subsets set $I^+=I$ in even dimension and $\{0\}\cup I$ otherwise. Let $B_{IJ}=\det L_{I^+,J^+}$. Then
$$\max_{X\in\mathbb R^{d\times n},\,XX^t=I}\sum_I r_I\det X_I=\sqrt{\lambda_{\max}(B)}=:H(r).$$
The maximizing minors form the positive unit Perron vector. For prescribed column lengths $\ell_i>0$ the maximum of $\sum_I\det A_I$ is $\min H(r)$ subject to $\sum\ell_i^2/r_i^2=d$. At the minimum multiply each maximizing frame column by $r_i$.

## Why it works

The unweighted sign matrix has all even principal Pfaffians one by alternating expansion. Expand the Pfaffian of $XLX^t$ (augment $X$ by a unit first block if odd) and square. Cauchy–Binet gives $z^tBz$ for minors $z$. Even minors are nonnegative by expanding each sign row as a step row or an average of adjacent steps. Principal and vacant adjacent moves are positive, giving a primitive matrix. Powers preserve simple exterior vectors, also in odd dimension by wedging, applying the compound and contracting. Thus the Perron limit actually represents a plane.

For $X=A\,\mathrm{diag}(1/r_i)$ the trace constraint gives $\det XX^t\le1$. At a maximizing frame $Q$, scaling column $i$ by $e^t$ multiplies the Gram determinant by $1+(e^{2t}-1)\|Q_i\|^2$. Touching both bounds at zero gives $\partial_{\log r_i}\log H=\|Q_i\|^2$. The multiplier equations and the trace then give $\|Q_i\|^2=\ell_i^2/r_i^2$.

## Limits

Arbitrary weights need not have a Pfaffian representation or preserve the cone of simple exterior vectors. A direct matrix has order $\binom nd$. Section 4 gives a frequency shortcut that I did not independently verify. The hull volume interpretation uses a CITED formula and ordered convexity.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct application. The Wilson transfer operator has no known exterior-power structure of this type. Positivity alone does not suffice.
- ARGUED — a candidate upper bound for related maximal-volume problems on Grassmannians with signed or nonuniform minors. Test decomposability first.
