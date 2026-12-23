---
name: Face descent with a Schur complement constraint
does: Reduces a concave minimization with one reverse convex constraint to feasible vertices and boundary points of edges.
use_when: A determinant condition cuts a polyhedron but the objective depends only on a positive definite principal block.
kind: comparison
field: Discrete geometry
status: proved
checked: Codex checked the tangent direction, unbounded interval case and integer descent. No check of the enumerated cones.
source: https://hexagonmath.org/pdf/2610.00479v1 §3 Proposition 3.2, pp. 6–7
found: 2026-12-22
---

## Statement

PROVED in the packing setting. CHECKED the following version. Let $R$ be a closed line-free finite-dimensional polyhedron (locally polyhedral suffices) of symmetric block matrices $J=\left(\begin{smallmatrix}Q&b\\b^\top&c\end{smallmatrix}\right)$ with $Q>0$, $c$ scalar and $\log\det Q$ bounded below throughout $R$. Write $\sigma=c-b^\top Q^{-1}b$. For each $J\in R$ with $\sigma\le0$ there is a matrix of no larger $\det Q$ which is either a vertex with $\sigma\le0$ or lies inside an edge and has $\sigma=0$.

## Why it works

CHECKED. Let $d$ be the dimension of the minimal face. Decrease $2d+\mathbf1_{\sigma<0}$. At a strictly negative point of positive face dimension use any nonzero face direction. At equality with $d\ge2$ take a nonzero face direction $X$ satisfying $u^\top Xu=0$ for $u=(-Q^{-1}b,1)$. The same $u$ gives $\sigma(J+tX)\le u^\top(J+tX)u=0$ all along the feasible line, by minimizing the quadratic form on vectors of last coordinate one.

On the connected feasible interval containing zero, concavity of $\log\det Q$ gives a finite endpoint with no larger value. On a half-line a decreasing secant towards infinity would contradict the lower bound. A full line is excluded. At the endpoint either the face dimension drops or strict negativity has become equality in the same face. Both decrease the integer.

## Limits

The relaxation to $\sigma\le0$ matters. A vertex with negative Schur complement need not itself describe a packing. To apply the result to an equality constraint one must prove the relaxation has the same infimum. The two-translate paper does so before the descent. The condition on a direction costs one dimension for a scalar block.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. The transfer-kernel positivity constraints are generally semidefinite and the physical family is not a polyhedron.
- Sphere packing in dimension five (2026-12-22) — PROVED reduction for two translates only. For more translates, test whether a higher-rank Schur deficit can be represented by a single supporting functional. Open.
