---
name: Cyclic trace bound from three Gram Hessians
does: Control a cubic matrix contraction by three local quadratic insertions with a dimension-free constant.
use_when: Each vertex sees two incident matrices and the same observable acts on both.
kind: bound
field: Matrix inequalities and harmonic analysis
status: proved
checked: CHECKED by Codex, support conventions, multiplicities in the cubic expansion and complex phase recovery
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-maximal-triangular-Hilbert-transform-at-the-symmetric-point-September-24-2026/paper.pdf §§2–3 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-L3-bound-for-the-dyadic-triangular-Hilbert-form-October-5-2026/dyadic-triangular-hilbert.pdf §§2–3, real case · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Annular-variation-of-the-triangular-Hilbert-transform-at-the-symmetric-point-October-5-2026/annular-variation.pdf §3, averaging and complex diagonals
found: 2026-12-26
---

## Statement

**PROVED** Let \(H_v\) be finite-dimensional complex Hilbert spaces, indices modulo three, \(W_v:H_{v+1}\to H_v\) arbitrary, \(D_v\) Hermitian on \(H_v\), \(D_*=\max_v\|D_v\|\). Put \(R_v=[W_v\ W_{v-1}^*]\), \(T_v=R_v^*R_v,\ U_v=R_v^*D_vR_v\). For \(T\ge0\), Hermitian \(U\) annihilating \(\ker T\), define in an eigenbasis on the support
\[
 \Phi(T)=\operatorname{tr}T^{3/2},\quad
 b_T(U)=\tfrac32\sum_{i,j}\frac{|U_{ij}|^2}{\sqrt{t_i}+\sqrt{t_j}}.
\]
The empty sum is zero. Then
\[
 |\operatorname{tr}(D_0W_0D_1W_1D_2W_2)|
 \le\tfrac53D_*\sum_v b_{T_v}(U_v).
\]
For complex diagonal insertions split into real and imaginary parts, sum their six costs and replace \(5/3\) by \(20/3\).

## Why it works

**CHECKED** On fixed support \(b\) is the Hessian of \(\Phi\) since differentiating the square root in direction \(U\) solves \(\sqrt T X+X\sqrt T=U\). For \(P\le aQ,\ a\ge1\), \(b_P(U)\ge a^{-1/2}b_Q(U)\) on \(P\)'s support by square-root monotonicity and inverse order on Hilbert–Schmidt space, regularizing both by \(\epsilon I\). The cost is jointly convex on a common support. In the variational formula
\[
 b_T(U)=\tfrac32\sup_{X=X^*}\{2\operatorname{tr}(UX)-2\operatorname{tr}(\sqrt T X^2)\}
\]
use \(\sqrt{ET}\ge E\sqrt T\), which follows by squaring the average via vector Cauchy–Schwarz and applying square-root monotonicity.

Make a Hermitian block matrix \(M\) with forward blocks \(W_v\), reverse adjoints and zero diagonal, and put \(D=\bigoplus D_v\). For vertex projections \(P_v\), compare \(MP_vM\le M^2\), then sum the three insertions \(MP_vDM\). By quadratic Cauchy–Schwarz the total cost is at least \(b_{M^2}(MDM)/3\). In the eigenbasis of \(M\) order \(q_i=|m_i|\) decreasing. Set \(A_i=q_i^3|D_{ii}|^2,\ E_i=q_i\sum_{j>i}q_j^2|D_{ij}|^2\), with totals \(A,E\). The cost is at least \((A/2+E)/2\), pairing off-diagonal terms. Group the cubic trace by whether its smallest index occurs once, twice or thrice. Compressing \(D\) to the higher indices, row Cauchy–Schwarz and the diagonal bound give respectively \(D_*(3E_i,3\sqrt{A_iE_i},A_i)\) as the three bounds. Thus \(|\operatorname{tr}((DM)^3)|\) is at most \(5D_*(A/2+E)\). The six orientations give six times the real part. Rotate one edge by a scalar phase to recover the modulus. Its two stars change by right unitaries, leaving the costs unchanged.

## Limits

**CHECKED** Keep the off-diagonal blocks of each Gram. Separate edge bounds lose the joint insertion. The proof uses exactly three vertices. The constant is an upper bound, with no optimality claim.

## Tried on

- **CHECKED** Yang–Mills (2026-12-26) · Direct test failed. For a positive matrix \(K\), put \(W_v=K\otimes K=W\) and use the antisymmetric projection \(D_v=P_-\) on the two copies. The trace is \(((\operatorname{tr}K^3)^2-\operatorname{tr}K^6)/2\). Since \(P_-\) commutes with \(W\), each cost is exactly \((3/4)2^{3/2}\operatorname{tr}(P_-W^3)\) by diagonalizing the common row Gram. This already contains the unknown. Try noncommuting conditional splits as in [the transfer test](split-purity.md).
- **ARGUED** Higher simplex Hilbert transforms (2026-12-26) · Untested. A four-cycle has backtracking terms in the fourth power, so first test whether phase selection can isolate the desired term at controlled cost.
