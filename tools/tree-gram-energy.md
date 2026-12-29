---
name: Grounded energy criterion for leaf correlation matrices
does: Convert positivity of a unit-diagonal Gram matrix from a tree metric into one grounded Laplacian solve.
use_when: Squared distances are additive along a tree whose internal vertices are unobserved.
kind: comparison
field: Metric geometry
status: proved
checked: Independent edge-flow derivation and star threshold by Codex
source: https://hexagonmath.org/2612.07953v1 §§1–3, universal theorem part iv and Thomson principle
found: 2026-12-26
---

## Statement

PROVED. Let a finite tree have positive edge lengths $a_e$ and at least two leaves $L$. Put $I=V\setminus L$, $m_v=\deg(v)-2$ for $v\in I$ and let $A$ be the internal principal block of the Laplacian with conductances $1/a_e$. For the leaf path distances $D$,
$$G=\mathbf1\mathbf1^t-2D\succeq0\quad\Longleftrightarrow\quad \sum_e a_e-m^t A^{-1}m\le1.$$
Take zero energy for empty $I$. At equality the nullity is one. Above threshold there is exactly one negative eigenvalue.

## Why it works

CHECKED by minimizing over signed leaf masses. For $X=\sum x_\ell$, let $b_e$ be mass on the tail side of an oriented edge minus mass on its head side. Each separated pair contributes twice in $x^tDx$, so
$$x^tGx=(1-\sum a_e)X^2+\sum_e a_e b_e^2.$$
At an internal vertex, outward divergence of $b$ equals $(\deg v-2)X$ because the opposite components partition the leaves. Conversely every such flow occurs. Define $x_\ell=(X+\operatorname{div}_\ell b)/2$. Total divergence zero and $\sum_I m=|L|-2$ give the required sum. The reconstructed flow has identical divergences, hence agrees on a tree. The minimum energy is $X^2m^tA^{-1}m$ by the potential $XA^{-1}m$ grounded at the leaves. On $X=0$ the form is strictly positive off zero.

## Limits

Signed masses are essential in the test. Positive lengths ground the inverse. CHECKED on a star of $k$ leaves of length $a$, the threshold is $4a(k-1)/k\le1$, also obtained from the constant-vector eigenvalue. No review of the separate metric-cone hierarchy.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested as a rejection test for hierarchical covariance approximations. Fit $D=(1-G)/2$ on four normalized reflected observables and test tree additivity first. Failure of the four-point condition kills this representation, and positivity alone gives no gap.
