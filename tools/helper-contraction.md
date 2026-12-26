---
name: Diagonal return through a polarized helper
does: Retain the diagonal of a bilinear propagation and suppress its off-diagonal fluctuations by refining labels.
use_when: Repeated visits must survive but distinct senders can be assigned disjoint independent Gaussian coordinates.
kind: construction
field: Quantum circuit synthesis
status: proved
checked: CHECKED here for the finite Pauli identity and the commuting Gaussian variance bound
source: [Family 281, §4, helper contraction and quadratics with orthogonal columns](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/QAOA-attains-the-SK-ground-state-energy-in-the-thermodynamic-first-limit-September-25-2026/QAOA-attains-the-SK-ground-state-energy-in-the-thermodynamic-first-limit-September-25-2026.pdf)
found: 2026-12-22
---

## Statement

PROVED finite mechanism. On disjoint receiver, sender and helper sets $I,J,K$ let $A$ be real symmetric, $P_i$ be $Y_i$ or $Z_i$, $b_j=\sum_{i\in I}A_{ij}P_i$, and $f_j$ commuting real scalars. Partition $J=\coprod J_l$. Write
$B_{kl}=\sum_{j\in J_l} A_{kj} X_j b_j$ and $F_{kl}=\sum_{j\in J_l} A_{kj} X_j f_j$.
Then, for $p>0$,
\[
 -\frac1{2ip}\sum_l[\sum_k Z_k B_{kl},\sum_k Y_k F_{kl}]
 =p^{-1}\sum_{kl}X_k B_{kl}F_{kl}.
\]
Pin helpers at $X_k=1$. The equal-sender terms give $\sum_j b_j f_j \sum_k A_{kj}^2/p$ for every partition.

CHECKED Gaussian error criterion for the limiting calculation. For jointly centered real Gaussian pairs $(U_l,V_l)$ independent across parts, with each variance at most $C p_l$ and $\sum p_l\le1$, the $L^2$ norm of $\sum_l(U_lV_l-EU_lV_l)$ is at most $\sqrt{2}C(\sum p_l^2)^{1/2}$.

## Why it works

The coefficients commute and $[Z,Y]=-2iX$. Same-sender terms have $X_j^2=1$. Distinct senders must lie in one part. Gaussian pairing gives variance $\operatorname{Var}U_l\operatorname{Var}V_l+\operatorname{Cov}(U_l,V_l)^2$ there. The sum vanishes with the largest part mass. PROVED in the paper in stronger smooth norms by normal ordering and squaring Hilbert–Schmidt norms of orthogonal tensor columns.

## Limits

Refining labels alone need not shrink coherent off-diagonal sums. The Gaussian criterion requires independence across parts, not within them. Calibration needs $\sum_k A_{kj}^2$ near $p$. Pinning is applied to the completed generator. I did not verify the uniform bounds for every nested circuit insertion.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. Try orthogonal representation labels in a replicated slab, retaining equal channels. Test the mixed fourth cumulant between two distinct labels at one shared link. Haar orthogonality at second order does not imply the Gaussian error criterion.
