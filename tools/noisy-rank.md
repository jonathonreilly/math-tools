---
name: Separating positive factorizations by truncated noise
does: Force exponential nonnegative and semidefinite rank from a negative noisy evaluation on a second bounded-independent encoding.
use_when: A low-degree polynomial is nonnegative on selected rows but negative beyond their support.
kind: bound
field: Extended formulations
status: proved
checked: Codex checked the separation and congruence scaling assuming the positive approximation theorem
source: https://arxiv.org/pdf/2612.35578v1 §3, pp. 14–17, Theorem 3.1 and Proposition 3.5
found: 2026-12-26
---

## Statement

PROVED. Take independent uniform $x,y$ on finite sets and maps $\phi,\psi$ to the same sign cube such that each image law is uniform on any at most $2d$ coordinates, $d\ge1$. Suppose $M_{xy}=F_y(\phi(x))\in[0,1]$ with each real polynomial of degree $\le d$. If $E_y (T_{\rho^2}F_y)(\psi(y))\le-\delta$, $0<\rho<1$, $\delta>0$, then
\[
 \min(\operatorname{rank}_+ M,\operatorname{rank}_{\rm psd}(M)^2)\ge c\delta\exp(Cd(1-\rho)^{3/2})
\]
for absolute positive constants. The second rank uses real positive semidefinite trace factors.

## Why it works

CHECKED. Pair with $\sum_{|S|\le d}\rho^{2|S|}\chi_S(\phi(x))\chi_S(\psi(y))$. Character orthogonality gives the negative evaluation. For factors $A_x,B_y$ of size $r$ project each family to the cube by coefficients $E_x A_x\chi_S(\phi(x))$ and analogously on the right. Apply $T_\rho$ to both. Their inner product is the pairing. Before noise each projection pairs nonnegatively with every positive degree-$d$ test polynomial. Test after noise against the normalized negative spectral part. Move noise to this test and apply [positive-noise](positive-noise.md). The negative part has $L^2$ Frobenius norm at most $r\epsilon$ times the original factor norm, $\epsilon=C'e^{-c'd(1-\rho)^{3/2}}$. Only cross signs can contribute negatively.

For scalar rank-one summands the product of factor norms is at most one since each summand is bounded by the entry. For matrix factors maximize $\det Z$ over the convex hull of the $B_y$ and a positive $tI$ with $t\operatorname{tr} A_x\le1$. Then $\operatorname{tr}(A_x Z)\le1$ and $\operatorname{tr}(Z^{-1}B_y)\le r$ by first variation. Opposite congruences bound the product by $r$.

## Limits

Independence through $d$ alone does not integrate products of degree $d$. An ordinary low-rank decomposition can use signs and evades the test. The paper's application reductions and Lean developments were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested as a lower bound against positive boundary compression. First search for a low-degree column extension that is negative off the admissible sign support after noise. A globally nonnegative extension kills this witness. Rank alone cannot bound the pressure defect.
