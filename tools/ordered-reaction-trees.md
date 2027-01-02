---
name: Compressing repeated transport expansions into two counts
does: Evaluate a fixed-time semilinear transport flow by a polynomial-length code and two nonadaptive counting queries.
use_when: A characteristic integral branches polynomially at each reaction but many ordered terms give identical numerical products.
kind: construction
field: Computational complexity of PDEs
status: proved
checked: CHECKED here, the tree-size recurrence, multiplicities and quadrature precision
source: https://arxiv.org/pdf/2612.36466 Thm 3.1 and Lemmas 3.2–3.5, pp. 17–24
found: 2026-12-27
---

## Statement

PROVED. Fix rational velocities $c_i$, finitely many rational polynomial reactions $F_i$, positive rational $T$ and fixed polynomial-time evaluable periodic Lipschitz initial functions of one spatial variable (period $2\pi$). Suppose a bounded classical solution of $\partial_t z_i+c_i\partial_x z_i=F_i(z)$ with continuous first derivatives exists on the closed cylinder through $T$. A component at a variable point of that cylinder is computable to $2^{-n}$ with polynomial bit work and two parallel queries to a single fixed #P function, given real inputs by approximation oracles. Constants may depend on all fixed data and a solution bound.

## Why it works

PROVED. Split time into a fixed number $J$ of intervals. Multiply each reaction integral by a complex parameter. On a ball larger than the solution bound choose intervals short enough for strict contraction even on the parameter disk of radius two. Cauchy estimates give geometric tails, so $k=O(n+1)$ terms per interval suffice with fixed stability factors. At a reaction of monomial degree $l$ use $l$ ordered children, with total remaining order reduced by one. At a data leaf shift along its characteristic and restart on the preceding interval. Use a separate unit-cube variable $q$ at each reaction to integrate at time $sq$, multiplying by the Jacobian $s$.

CHECKED. With degree bound $d\ge1$ a local tree has at most $1+dk$ vertices and at most $1+(d-1)k$ external data leaves. Substitution yields $S_j+1\le(dk+2)(S_{j-1}+1)$, $S_0=1$. Preorder with arities fixed by labels and trailing padding codes each tree once. For a square, the two order-one placements in the second-order coefficient are distinct. For $\ell$ code bits and integrand sup and max-metric Lipschitz bounds $2^S$, midpoint meshes of width $2^{-n-\ell-S-12}$ and values rounded to $n+\ell+12$ bits suffice after summing. Count positive and negative integer parts separately by guessing a code, grid cell and integer below the respective magnitude, then subtract and scale.

## Limits

Fixed $J$ is critical. The tree bound need not be polynomial if the horizon grows. I did not audit every bit-rounding inequality. The two-query argument does not give an ordinary polynomial-time evaluation algorithm.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen. A code for summation gives no smallness or sign control.
