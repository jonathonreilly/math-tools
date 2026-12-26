---
name: Compensating noncommuting resampling projections
does: Bound a sum of projection products by paying for low-rank negative terms with shared positive energy.
use_when: Local projections interact even for disjoint indices, but their conditioning data have few correlated modes.
kind: decay-and-gaps
field: Markov chains on simple graphs
status: proved
checked: CHECKED by Codex by hand on the correlated plane, slice eigenvalues and multiplicities.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-Mixing-of-the-Switch-Chain-for-Every-Graphical-Degree-Sequence-September-25-2026/main.pdf §§2, 4–7, especially disjoint interactions in §5 and slice comparison in §6
found: 2026-12-22
---

## Statement

**PROVED.** On uniform simple labeled graphs with any feasible prescribed degrees on $n\ge4$ vertices, let $E_a$ for a pair $a$ retain all edges outside it, its internal edge and each outside vertex's number of neighbors in it. Resample uniformly the assignments of the single neighbors, preserving both degrees. Put $h_a=I-E_a$, $H=\sum_a h_a$. Then $H^2\succeq H$ and the kernel consists of constants.

**CHECKED** portable implication. For orthogonal projections indexed by all pairs, write $H_T=\sum_{a\subset T} h_a$ on triples. Suppose $H_T^2\succeq H_T$. For disjoint $a,b$ suppose there are operators $g_{ab}=g_{ba}, R_{ab}$ such that for all $f$
$$2\Re\langle h_af,h_bf\rangle\ge 2\|g_{ab}f\|^2-\|R_{ab}f\|^2-\|R_{ba}f\|^2,\qquad
\sum_{b\perp a}\|R_{ab}f\|^2\le\sum_{b\perp a}\|g_{ab}f\|^2.$$
Here $\perp$ means disjoint. Then $H^2\succeq H$ with no degree factor. The kernel still needs identification.

## Why it works

Each intersecting ordered product occurs in exactly one triple square, each diagonal in $n-2$. The remaining ordered disjoint sum is nonnegative after pairing and summing the displayed inequalities. Thus $H^2\succeq\sum_T H_T^2-(n-3)H\succeq H$.

**PROVED** realization. On triples, encode one internal edge by an extra column marking its endpoints and two by a column marking the path center. Zero or three edges need no column. Conditioning on the remaining row gives each pair operator. Use [three-row variance](sparse-move-variance.md) on the centered conditional cell.

On disjoint pairs freeze the exterior, both internal edges and each exterior neighbor count into each pair. The binary $2\times2$ cross matrix has fixed total. Dependence between the two retained data occurs only at total two. The six matrices have multiplicities 2 at first row and column sums $(1,1)$ and 1 at $(0,1),(2,1),(1,0),(1,2)$. Exterior choices factor by row and column sum. Only the two indicators of noncentral row or column sum correlate. Their centered unit vectors $u,v$ have inner product $-\rho$ with $0<\rho<1$ in the dependent case. On $xu+yv$ the cross term is $2xy\rho(1-\rho^2)$, bounded below by $-(x^2+y^2)(1-\rho^2)$. The two residual lines lie inside the respective fiberwise centered equality-indicator projections $R_{ab}$ for the two single neighbors indexed by $b$ (zero if inapplicable). Keep $g_{ab}=(I-\text{swap})/2$ exchanging the two central matrices, in the common residual space.

**CHECKED.** On a uniform $q$-subset slice of $N$ singles the equality projections sum to at most $\sum_{i<j}(I-\tau_{ij})/2$, with $\tau$ coordinate exchange. Normalize the centered indicators to unit norm. Their Gram matrix depends only on pair intersection size, killing constants. On coefficients $u_i+u_j$ with $\sum u_i=0$ its eigenvalue is $(2q-N)^2/[2(N-2)p]\le N/2$, where $p=1-2q(N-q)/(N(N-1))$. This follows by summing indicators incident to $i$, which gives a constant plus $(2q-N)x_i$, and using $q(N-q)\ge N-1$. On zero-row-sum coefficients the eigenvalue is at most $\binom N2/(\binom N2-N)\le N-1$ by trace for $N\ge4$. The exchange operator has eigenvalues $N/2,N-1$ on the corresponding linear and quadratic images by summing swaps. Zero indicators and absent spaces are omitted. At $N=4,q=2$ the second bound is sharp.

## Limits

The disjoint products need not be individually positive. Triple losses of $\epsilon H_T$ cost $(n-2)\epsilon H$. The unit gap refers to the unnormalized sum. The manuscript compares it to the switch Laplacian with loss $2n^2$, then divides by $12\binom n4$ for the lazy proposal. Connectivity and the exact sampler were not independently checked.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, open and worth testing. Split an invariant slab into overlapping patches. Compute the conditional cross modes on the smallest shared plaquette after gauge projection. Try to dominate their **sum** by the energy of a shared resampling. Kill the proposed decomposition if any mode survives with zero paying energy, or if overlap losses grow under refinement. Even success for a sampler needs a separate link to physical time. [CHECKED · A sufficient block comparison and a common-update counterexample](../work/openai/b00/commutator-test.md).
- ARGUED (2026-12-22) · Untested. For forbidden-edge switch chains, check first whether the missing central configurations remove precisely the swap that pays for the two residual lines.
