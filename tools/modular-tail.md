---
name: A modular tail test for every local jump representation
does: Rules out globally KMS-symmetric dissipation from injectivity on each allowed local algebra.
use_when: Individual jumps may interfere and the Hamiltonian correction is unrestricted.
kind: rigidity
field: Open quantum systems
status: proved
checked: CHECKED by Codex by compressing both sides of the generator and checking the exterior-grade cases.
source: https://hexagonmath.org/2612.08193v1, §3 Exact complete-jump threshold, appendix All-placement modular support obstruction
found: 2026-12-26
---

## Statement

PROVED. In a finite-dimensional matrix algebra let $\sigma>0$ be a density, $M=\sigma^{1/2}$ and $\mathcal V$ the complex span of a family of unital local star subalgebras. Use Hilbert–Schmidt projection. If $A\mapsto P_{\mathcal V^\perp}MAM^{-1}$ is injective on the ordinary-traceless part of each individual algebra, the only generator
\[
\mathcal L(X)=i[G,X]+\sum_a (L_a^*XL_a-\{L_a^*L_a,X\}/2),\qquad G=G^*,
\]
self-adjoint for $\mathrm{Tr}(M X^* M Y)$ with each complete $L_a$ in one allowed algebra, is zero.

The paper verifies injectivity for intervals of length $r$ in the open $N$-spin chain $H=\sum h_j Z_j+\sum J_j X_jX_{j+1}$ with every real field and bond nonzero, $\sigma\propto e^{-\beta H}$, $0<\beta<\infty$, $1\le r\le N/2$.

## Why it works

CHECKED. Center the jumps, absorbing scalar cross terms into $G$. In the coefficient matrix for $P^*XQ$, terms with one identity factor vanish on double compression. The KMS adjoint replaces jumps by $M L_a^* M^{-1}$. On the forbidden subspace this gives zero equal to a sum of positive rank-one matrices. Each tail must vanish separately. The remaining derivation preserves $\sigma$ and is skew-adjoint, hence zero.

In the chain a diagonal gauge turns Majorana evolution into a Jacobi exponential with nonvanishing minors by connected exclusion walks. An even-grade local image contracted down to a vector would have support at most $2r-1$, below $2N-2r+1$. Odd interior grades carry a mandatory prefix and a vacant suffix. Either the last output coordinate is forbidden or the first is compulsory. Wedge with the transferred first vector, or apply the complementary argument to the last vector. At a boundary the allowed prefix intersects the transferred interval in dimension below the grade.

## Limits

Injectivity on the sum is unnecessary and generally false. A linear combination of short Pauli words need not be a single short jump. I did not verify the optimal primitive construction or rate frontier.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED test an auxiliary local reversible sampler by projecting a conjugated gauge-invariant block onto its tails. A nonzero surviving local kernel defeats this obstruction. A successful obstruction would concern the sampler. The physical Hamiltonian gap is a separate question.
