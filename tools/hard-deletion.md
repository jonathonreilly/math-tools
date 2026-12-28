---
name: Removing a local weight by a marked interpolation
does: Compares hard exclusions after cancelling their common bulk cost, using an insertion estimate only at positive weights.
use_when: The excluded event has exponentially small probability and a smooth comparison breaks down at zero weight.
kind: comparison
field: Constructive lattice gauge theory
status: proved
checked: Codex derived the finite inequality by hand. The SU(2) application uses additional blocking inputs and is unverified in Lean.
source: Adaptation of the relative comparison in https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov §9 and the cancellation in §12.7. The interpolation and the endpoint bound are in astra63-polyakov.md §§11.1–11.5.
found: 2026-12-28
---

## Statement

For $i=1,2$ let $M_i$ be nonzero finite positive measures and $h_{ij}$ measurable functions in $[0,1]$, $1\le j\le n_i$, $n_i\ge1$. Write
\[
 H_{ij}=h_{ij}+u(1-h_{ij}),\quad Z_i(u)=\int\prod_j H_{ij}\,dM_i,\quad
 f_{ij}=u(1-h_{ij})/H_{ij}.
\]
Use normalized expectations $E_{i,u}$ in this product law at $u>0$. Suppose on $[v,1]$, $0<v<1$, for all $i,j$,
\[
 |E_{i,u} f_{ij}-m(u)|\le u b(u),\qquad
 \sum_j E_{i,v} f_{ij}\le d_i<1,
\]
where $m,b$ are measurable and $b$ integrable. Then $Z_i(0)>0$ and uniformly in $0\le t\le1$,
\[
 \left|\frac{1}{n_1}\log\frac{Z_1(t)}{Z_1(1)}
 -\frac{1}{n_2}\log\frac{Z_2(t)}{Z_2(1)}\right|
 \le 2\int_v^1 b(u)\,du+\sum_i\frac{-\log(1-d_i)}{n_i}.
\]

## Why it works

The marked factor cancels its own denominator. The derivative of $\log Z_i$ is $\sum_j E_{i,u} f_{ij}/u$, so the common term cancels per site. At $v$ the product of $1-f_{ij}$ has expectation $Z_i(0)/Z_i(v)\ge1-d_i$. Monotonicity pays for the entire remaining integral. Both bounds still hold for the integral of the absolute difference of normalized derivatives.

## Limits

One needs the comparison in the altered law throughout the interval. Agreement of arbitrarily many derivatives at one need not control the void event. For unscaled log ratios the cost on the right must beat the volume.

## Tried on

- Four-dimensional SU(2) twisted partition sums (2026-12-28). Worked conditionally on the common one-step inputs in astra63-polyakov.md §11. Site reflections give the small endpoint error. The global perturbation in §10.1 defeats any inference from unaltered marginals alone.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
