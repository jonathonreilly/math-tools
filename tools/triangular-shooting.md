---
name: Triangular shooting modulo row signs
does: Turns a pointwise matrix inequality on a constraint into a sharp integral action bound on a flag of trial spaces.
use_when: Rows may mix with earlier rows and a matrix density has a primitive in an auxiliary variable.
kind: bound
field: Variational spectral theory
status: proved
checked: CHECKED by Codex for endpoint regularity, confinement, the penalty sign and the order of limits. The compactness passage to the whole line was not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-One-Dimensional-Lieb-Thirring-Constants-September-23-2026/paper.pdf §§3, 5–6 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-one-dimensional-Lieb-Thirring-inequalities-for-matrix-potentials-October-5-2026/sharp-matrix-lieb-thirring.pdf §§2, 4–6 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Equality-cases-in-the-sharp-one-dimensional-matrix-Lieb-Thirring-inequality-October-5-2026/sharp-one-dimensional-lieb-thirring-inequalities-matrix-potentials.pdf §3 and Appendix B
found: 2026-12-28
---

## Statement

PROVED. Let \(I=(a,b)\) be bounded, \(U\in H^1_0(I;\mathbb R^{n\times d})\), \(\int UU^T=I_n\), \(K=\operatorname{diag}(k_i)\) with \(0<k_i\le\kappa\). Take \(0<\sigma<1,\ r=1/\sigma,\ q=1+r,\ b_\sigma=\int_{-1}^1(1-s^2)^\sigma ds\). For each \(\eta>0\) there are a real lower triangular \(C\), \(A=CU,\ \rho=AA^T\), and a symmetric \(C^1\) path \(B\) from \(K\) to \(-K\), \(\|B\|_{op}\le\kappa\), such that
\[
 \int_I(\|A'\|_{HS}^2+\operatorname{tr}(K^2\rho-\rho^q))
 \ge b_\sigma\sum_i k_i^{1+2\sigma}-\eta+
 \int_I(\|A'-BA\|_{HS}^2+c_*\min\{1,\|[B,K^2]\|_{op}^2+
 \|K^2-B^2-\rho^r\|_{op}^2\}).
\]
Here \(c_*>0\) depends only on \(\sigma,\kappa\). Order the \(k_i\) decreasingly for a spectral application so row \(i\) stays in the first \(i\) trial spaces.

## Why it works

Use \(M(B)=c\int_{\rm sym}[f(K^2-2sB+s^2I)-f(s^2)I]ds\), where \(f(0)=0,\ f'(u)=(u_++\delta)^{\sigma-3/2}\) and \(c=\sigma/\int_{\mathbb R}(1+s^2)^{\sigma-3/2}ds\). Affine dependence on \(B\) makes \(-M\) a trace gradient of \(J\) by integrating the scalar primitive before the trace. The diagonal path gives \(J(-K)-J(K)=\sum_i\int_{-k_i}^{k_i}((k_i^2-s^2+\delta)^\sigma-\delta^\sigma)ds\).

Shoot \(\epsilon B'=\theta\chi(B)M(B)-CUU^TC^T\) from \(K\), using a compactly supported sign-invariant nonnegative cutoff equal to one on the operator ball. At \(\theta=0\) the endpoint requires \(CC^T=2\epsilon K\). The diagonal solutions form one orbit under row signs. CHECKED. The differential of \(CC^T\) there multiplies each lower entry \(H_{ij}\) by \(C_{jj}\), twice that on the diagonal. Integration bounds \(CC^T\) at every zero. A vanishing row would force the corresponding axis to be invariant by reflection and its diagonal coordinate to stay \(k_i\) by scalar uniqueness. Hence the sign action is free near the compact zero set. Smooth equivariantly, perturb to transversality away from the initial collar and count boundary points modulo signs. With no terminal zero the quotient would have one boundary point, impossible. For each unit \(e\), \(e^TBe\) is nonincreasing outside \([-\kappa,\kappa]\) by scalar concavity. The two endpoints exclude excursions, removing the cutoff.

At \(\theta=1\), differentiate \(J(B)+\operatorname{tr}(B\rho)\). Subtracting it from the action density leaves exactly
\[
 \|A'-BA\|^2_{HS}+\epsilon^{-1}\|M-\rho\|^2_{HS}
 +\operatorname{tr}((K^2-B^2)\rho-\rho^q).
\]
At \(M=\rho\), apply the resolvent deficit with \(V=K^2-B^2+\delta I,\ N=\rho+\delta^\sigma I\). The two squares on \(1\le t\le2\) give the clipped defect with error at most \(n(\delta\kappa^{2\sigma}+\delta^\sigma(\kappa^2+\delta))+\delta^{2\sigma}\) for \(0<\delta\le1\). Compactness of the bounded matrix pairs forces the same lower bound up to \(o(1)\) for the penalized expression as \(\epsilon\downarrow0\). Then take \(\delta\downarrow0\).

## Limits

The regularization error is extensive in row count. Remove it before taking that limit. No claim that the path has \(M\ge0\) off the constraint, nor that one can choose \(C\) invertible at the end.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Plausible only after a reduction to a local one-variable action with orthonormal rows. The periodic trace has no Dirichlet endpoint cancellation for arbitrary auxiliary paths. Reject a cut if its boundary price grows like the slice area. Untested for an exact reduced model.
