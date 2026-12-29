---
name: Uniform symmetry exclusion for a weighted minimizing boundary
does: Turn local minimization with a volume forcing into an eighth-power bound on singular tube volume.
use_when: Dimension bounds alone do not supply a quantitative covering number and the tangent comparison cones need not be minimizers.
kind: bound
field: Geometric measure theory
status: proved
checked: Codex checked the density rescaling, phase extension and lateral price in the product competitor. The quantitative stratification theorem is cited.
source: OpenAI math [260.10 Appendix A, weighted perimeter and quantitative stratification](https://github.com/openai/math/blob/25d68c071b/preprints/Conformal-flow-and-the-Riemannian-Penrose-inequality-with-minimizing-frontiers-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** On a smooth $n$-manifold, $n\ge8$, take a smooth positive density $\rho$ and smooth $\Phi$ on an open set $U$. Let a locally finite-perimeter set $E$ locally minimize
\[
 \int_{\partial^* E\cap W}\rho\,dA_g-\int_{E\cap W}\Phi\rho\,dV_g
\]
against changes compactly supported in each $W\Subset U$. For any compact $\mathcal S$ in the singular locus of the perimeter support in $U$ there are $C,t_0>0$ with $\operatorname{Vol}_g(B_t(\mathcal S))\le Ct^8$ for $0<t<t_0$.

## Why it works

**CHECKED** In $g_*=\rho^{2/(n-1)}g$ the perimeter is ordinary and the force is $\Phi\rho^{-1/(n-1)}$. At scale $r$ its rescaled bound is $O(r)$. **PROVED** Glue the limiting phase into the approximants across a sphere chosen by coarea. The trace discrepancy tends to zero, yielding strict perimeter convergence and excluding hidden sheets.

If arbitrarily small scales at singular centers were arbitrarily close to cones with $n-7$ translation symmetries, a limit cone would agree on the unit ball with a nontrivial minimizing boundary. Radial tangency gives $x\cdot D\chi_E=0$ there for the limiting phase. Extend that phase by dilation. Scaling competitors inward proves minimization everywhere for the extension. The invariant directions give a product phase $\mathbb R^{n-7}\times F$.

**CHECKED** Replacing $F$ by $G$ on a cube of side $L$ in the invariant factor costs at most $2(n-7)|G\triangle F|/L$ per unit cube volume on the sides. Let $L\to\infty$ to get minimization of $F$.

**CITED** In residual dimension seven the cone is flat. Small-excess regularity contradicts singular centers, giving a uniform symmetry exclusion on every sufficiently small scale. Naber–Valtorta quantitative stratification in the rescaled smooth metric gives the tube estimate in stratum $n-8$.

## Limits

**ARGUED** Constants depend on a buffered neighborhood and the particular minimizer. Bounded mean curvature alone does not give the minimizing phase argument. I did not independently verify the cited theorem or its use in the external positive mass proof.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct application. A Yang–Mills connection is not a minimizing boundary. Transferring the exponent eight from a perimeter problem to gauge-field defects would lack the dimension-seven regularity step.
