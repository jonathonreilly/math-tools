---
name: Coefficient repair for sums of rational terms
does: Certify a sign on a product of simplices without multiplying all denominators or trusting interpolation accuracy.
use_when: Separate rational terms have removable boundary singularities and only their sum has a useful sign.
kind: computation-to-proof
field: Polynomial inequalities
status: proved
checked: CHECKED by Codex by clearing each denominator separately and checking the zero-coefficient branch. No full finite verifier run.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Reconstruction-Threshold-for-the-Ferromagnetic-Four-State-Potts-Model-October-5-2026/four-state-potts.pdf §5.3–5.5, Type T and Type P lemmas, §6 subdivision
found: 2026-12-22
---

## Statement

PROVED. Use two nonnegative barycentric vectors $X,Y$ each summing to one. Write $W_j=(\sum X_i\sum Y_i)^j$. Seek $K+\sum_\pi N_\pi/z_\pi^k\ge0$ for a finite sum, $k\ge1$ an integer, $K$ of bidegree at most $(6,6)$, $z_\pi$ bilinear with nonnegative coefficients, positive in the relative interior, and $N_\pi$ homogeneous of bidegree $(k+1,k+1)$. Require continuous extensions of the fractions. The following are sufficient tests on a cell, after barycentric substitution.

1. Choose any homogeneous $J_\pi$ of bidegree $(3,3)$. Form $O=W_2 N_\pi-z_\pi^kJ_\pi$ and $Q=z_\pi^kW_3$. If an $O$ coefficient is negative where the matching $Q$ coefficient is zero, this test fails. Otherwise take $c_\pi$ at least the maximum of zero and all ratios $-O_{IJ}/Q_{IJ}$ with $O_{IJ}<0$. Check that $K+\sum(J_\pi-c_\pi W_3)$ homogenized to $(6,6)$ has nonnegative coefficients.
2. If $N_\pi+m_\pi z_\pi^{k+1}\ge0$ is known, set $t_k(z)=\sum_{i=0}^5\binom{-k}{i}(z-1)^i$. Check coefficient nonnegativity after homogenizing $K+\sum[(N_\pi+m_\pi z_\pi^{k+1})t_k(z_\pi)-m_\pi z_\pi]$ to $(k+6,k+6)$.

## Why it works

CHECKED. In test 1, $O+c_\pi Q$ is nonnegative term by term. Divide by $z_\pi^k$ on the interior and use $W_j=1$. A usable $J$ interpolates at $(I/3,J/3)$ for multiindices of weight three. Use products of $\prod_i\binom{3X_i}{I_i}$ and the analogous $Y$ polynomial. Even rounded ordinates work if the residual uses those exact rounded values. In test 2 the sixth derivative of $z^{-k}$ is positive everywhere on $z>0$. The shift permits multiplication by the Taylor lower bound with either sign of the original numerator. Extend by continuity.

## Limits

A negative coefficient is inconclusive. Bisect a simplex edge and certify both closed halves, retaining exact rational endpoint substitutions. There is no termination guarantee at a zero. The Potts paper reports both tests in its cover. Its reported terminal signs have not been checked here. No reliance on executing accompanying code.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. For a fixed finite set of reflection-positive block data with nonnegative weights, bound a sum over normalized interface outcomes. First check that each zero denominator forces the weighted numerator to vanish to sufficient order. Reject any truncation whose tail error grows with the cutoff. Algebra alone makes no group distinction.
