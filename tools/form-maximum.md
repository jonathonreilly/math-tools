---
name: Maximum principle for successive concentrating form costs
does: Add a concentrating form at the larger of two relative costs up to arbitrary slack.
use_when: A potential vanishes on fixed tests but its form norm does not go to zero.
kind: multiscale
field: Geometric analysis and spectral theory
status: proved
checked: CHECKED by Codex by weak splitting and a drifting-coordinate counterexample. Geometric compactness is a separate input.
source: [Matching form and compactness](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/appendices/shield-global.tex#L20-L85) · [Maximum of successive form costs](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/appendices/shield-global.tex#L235-L329) · [Shell Hardy estimate](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positive-scalar-curvature-and-uniform-codimension-two-width-September-23-2026/build/appendices/shield-local.tex#L418-L616)
found: 2026-12-22
---

## Statement

PROVED · Fixed-window form of the manuscript's argument. Let $\mathcal H$ be Hilbert with squared norm $h=N+e_0\|\cdot\|_2^2$, $N\ge0$, $e_0>0$, compactly embedded into $L^2$. Let $0\le V\in L^\infty$ have $\int V|v|^2\le\theta h(v)$. Let $A_j$ be nonnegative quadratic forms tending to zero on a dense set, with
$$
A_j(v)\le aN(v)+C\|v\|_2^2
$$
for all $v$, with fixed nonnegative $a,C$. Then
$$
\limsup_{j\to\infty}\ \sup_{h(v)=1}(\int V|v|^2+A_j(v))\le\max(\theta,a).
$$

## Why it works

Uniform boundedness extends vanishing to each fixed vector. For proposed violators take $v_j\rightharpoonup v$ and write $w_j=v_j-v$. Strong $L^2$ convergence leaves the old term at most $\theta h(v)+o(1)$. The new mixed term vanishes by form Cauchy–Schwarz. The remainder costs at most $a(1-h(v))+o(1)$ by weak orthogonality. This is a convex combination.

In the paper $a=0.78$ for a shrinking shell near a singular subset. Matching traces across a seam permit the same squared partition on both sides. The localization error is $\int c\sum|\nabla\chi_i|^2|v|^2$ for gradient coefficient $c$, absorbed by $e_0$ using wide transitions. A violating window far out in a product cylinder is translated back. This needs the product geometry, uniform local estimate and compactness on the translated window.

## Limits

Freeze $V$ **before** choosing the new scale. In $\ell^2$ take $A_j(v)=|v_j|^2$, $V=1$, $h=\|\cdot\|_2^2$, $N=h/2$, $e_0=1/2$, $a=1,C=1/2$. Fixed tests see $A_j\to0$ but the combined norm is 2. Compact embedding fails. Even on the energy space $h=\sum n^2|v_n|^2$, moving both forms together as $j^2|v_j|^2$ costs two. Each old multiplication is bounded for fixed $j$, without a common compact approximation.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED Open, worth testing for a bound on the time semigroup on the vacuum complement. Separate fixed coarse observables from states escaping toward short scales. Test the latter on unit sequences with all coarse projections tending to zero. The method needs a strict bound there and a compact old term. It controls operator norm only. Many equal small eigenvalues kill a direct trace inference. See the finite-box comparison in the batch report.
