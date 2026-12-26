---
name: Quadratic error from translated relator counts
does: Convert exact signed counts of small loop products into a uniform nonlinear comparison on all finite quotients.
use_when: Two noncommutative factorizations agree after counting each generator at its actual base vertex.
kind: bound
field: Geometric group theory
status: proved
checked: CHECKED by Codex by sorting factors, retaining the cost of each conjugator and checking identified base points.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finitely-generated-counterexample-to-the-Eilenberg-Ganea-conjecture-September-23-2026/paper.pdf — §3.2, exact counts and uniform estimate (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finitely-generated-counterexample-to-the-Eilenberg-Ganea-conjecture-September-23-2026/build/sections/presentation.tex#L174-L322)
found: 2026-12-26
---

## Statement

PROVED, in a form isolating the estimate. Use unit quaternions with Euclidean distance. Let $b_j$ be indexed by both a loop type and its base vertex, $|b_j-1|\le h$. Write
$$
 z=\prod_{k=1}^n a_k b_{j_k}^{\sigma_k} a_k^{-1},\qquad
 |a_k-1|\le r,\quad \sigma_k\in\{1,-1\},\quad
 \sum_k\sigma_k e_{j_k}=e_{j_*}
$$
in the free abelian group of indices. Then
$$
 |z-b_{j_*}|\le 2nrh+n(n-1)h^2 .
$$
The bound persists under any identification of indices with a common value at each resulting index. If the count is zero, use $1$ as the comparison product.

## Why it works

Expand $ab-ba=(a-1)(b-1)-(b-1)(a-1)$. Removing one conjugation costs at most $2rh$, as inversion preserves distance to $1$. Bi-invariance and telescoping add these errors. Sorting by index takes at most $n(n-1)/2$ adjacent swaps of cost $2h^2$. The result cancels exactly. CHECKED the count identity descends by the homomorphism of free abelian groups induced by identifying base points. Ignoring base points before establishing the counts would be unsound.

In the paper the cellular relator boundary map is injective. Equal chains therefore give equality of the translated relator coefficients. Auxiliary words are products of a bounded number of conjugates of small relators, so $r\le K(\epsilon+h)$ even if their own conjugating words are long.

## Limits

If $h$ is the supremum of the compared distances and $|z-1|\le C\epsilon$, one gets $h\le C\epsilon+C'(h+\epsilon)h$. This excludes $h=\delta$ only if $C\epsilon+C'(\delta+\epsilon)\delta<\delta$. Large solutions may remain. The source's global topological obstruction was not independently proved here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED candidate for comparing two fixed block paths after transporting plaquettes to the same tree. The fastest rejection is to count swaps and check transport distances as the lattice is refined. For a whole physical sheet $n$ grows as area in lattice units and the raw quadratic cost fails without cancellation. Commuting groups have zero error, so the unsigned upper bound alone cannot separate the phases. Open only as a local error estimate.
