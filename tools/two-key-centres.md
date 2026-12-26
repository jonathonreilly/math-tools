---
name: Simultaneous simplex centres on a bipartite incidence pattern
does: Realize compatible group-centre distances on every star of a weighted bipartite graph at once.
use_when: Repeated rows in two partitions must share centroids while each partition wants an equilateral configuration.
kind: construction
field: Distance geometry
status: proved
checked: Codex checked the stress sign, clipping inequality and attainable quadratic cost.
source: https://hexagonmath.org/2612.08218v1 §3 Theorem 2(b), appendix proof of simultaneous placement
found: 2026-12-26
---

## Statement

PROVED (geometric core). Let the occupied pairs $g=(a,b)$ form a finite nonempty simple bipartite graph with positive integer multiplicities $m_g$. Write $n_s=\sum_{g\ni s}m_g$, $N=\max n_s$. For $2\le n\le N$ take positive nonincreasing sides $e_n$ with nondecreasing radii $e_n\sqrt{(n-1)/(2n)}$. There exist Euclidean points $z_g$ in sufficiently many dimensions with
$$\|z_g-z_h\|^2=\tfrac12 e_{n_s}^2(1/m_g+1/m_h)$$
whenever distinct edges meet at $s$. Consequently one can put a regular simplex of side $e_{n_s}$ on the $n_s$ copies at each vertex so each pair of corresponding groups has a common centroid. The minimum total squared displacement of corresponding copies is $\sum_{g=(a,b):m_g>1}(m_g-1)(e_{n_a}-e_{n_b})^2/2$.

## Why it works

PROVED. If $N=1$ there are no distance constraints and the cost is zero. Otherwise minimize squared residuals of squared distances over Gram matrices, anchoring connected components for compactness. Make the off-diagonal target-minus-actual residuals a matrix $M$ (zero off constraints), setting row sums to zero. Rank-one positive perturbations imply $M\succeq0$, and scaling implies zero pairing of off-diagonal residuals with actual distances. Failure would give strictly positive pairing with targets.

CHECKED. Write $M_{gh}=\zeta_g\cdot\zeta_h$, $V_s=\sum_{g\ni s}\zeta_g$, $u_g=\|\zeta_g\|^2/m_g$, $y_g^s=\zeta_g\cdot V_s/m_g$. Then $y_g^a+y_g^b=u_g$ by sparsity and zero sums, still true after clipping each to $[0,u_g]$. Twice the pairing is $\sum_s e_{n_s}^2 T_s$ with $T_s=\sum_{g\ni s}(y_g^s-u_g)$ and $\sum T_s=-\sum u_g$. The side squares lie between $2\rho_N^2$ and $2\rho_N^2(1+1/(n_s-1))$ for largest radius $\rho_N$ and $n_s>1$. Singleton stars contribute zero.

For a fixed star let $A=\{y>u\}$, $B=\{0\le y\le u\}$, $Y=\sum_A y$, $Q=\sum_A my$, $Q'=\sum_B my$. When $A$ is nonempty Cauchy gives $YQ\le n_s\sum_A my^2\le n_s(Q+Q')\sum_A u$. Thus $Y\le n_s\sum_Au+Q'$ and $Q'\le(n_s-1)\sum_B y$. Hence $T_s\le(n_s-1)\sum\mathrm{clip}(y,0,u)$, also when $A$ is empty. This makes the pairing nonpositive. Add separate orthogonal simplex spaces per group, aligning both copies. The displacement minimum follows by subtracting group means and applying the reverse triangle inequality to each pair difference.

## Limits

ARGUED. Free ambient dimension and exactly two incidences per group matter. No three-dimensional guarantee. I did not check the optimization code or empirical layouts.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. Link variables do not have the two-incidence simplex geometry.
