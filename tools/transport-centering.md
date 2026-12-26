---
name: Centering a nonlinear function of a transport Hessian
does: Choose target coordinates in which a nonlinear spectral transform of a Gaussian transport Jacobian has mean zero.
use_when: An affine invariant deficit leaves a constant matrix mode outside the Gaussian energy estimate.
kind: construction
field: Optimal transport
status: proved
checked: CHECKED by Codex using directional Jensen, regression and the two extreme eigenvalue bounds
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-sharp-entropy-bound-and-the-simplex-inequality-for-isotropic-constants-October-5-2026/isotropic-simplex.pdf §2, affine normalization proposition
found: 2026-12-22
---

## Statement

**PROVED** Let $\mu=e^{-V}dy$ be a probability on $\mathbb R^m$, $m\ge1$, $V$ smooth, $0<c_- I\le D^2V\le c_+ I<\infty$. Let $\Phi$ be the standard Gaussian CDF and $q(a)=\Phi'(a)/\Phi(-a)$. Some symmetric positive definite $P$ makes the convex gradient transport from standard Gaussian to $P_\#\mu$ have Jacobian $J_P$ with
$$
 E_\gamma q^{-1}(J_P)=0 .
$$
Apply the scalar inverse by spectral calculus. Recompute the optimal transport after changing the target.

## Why it works

**PROVED** Interpolate potentials from $|y|^2/2$ to $V$. **CITED** Brenier uniqueness, regularity and contraction in both directions give a continuous family of maps locally in the parameters. The passage to Jacobians uses strict concavity of log determinant on bounded spectral intervals. Its integrated tangent deficit forces local strong $L^2$ convergence from weak convergence and the Jacobian equation.

**CHECKED** At any zero, convexity of $q$ on each expected directional spectral measure gives $EJ\ge q(0)I$. Regressing the transport on the input gives $PCP\ge(EJ)^2$ by Gaussian integration by parts, with $C$ the interpolated covariance. Uniform upper and lower covariance bounds along the compact interpolation now give $\lambda_{\min}(P)\gtrsim1$. Thus $A=q^{-1}(J)\ge a_* I$ uniformly by inverse contraction. Since $q'\le1$, $E\operatorname{tr}J\le m(q(a_*)-a_*)$. Poincaré gives $c\|P\|^2\le E\operatorname{tr}J^2\lesssim\|P\|E\operatorname{tr}J$. Zeros stay in a compact region, so the degree at the Gaussian end, $+1$ at $q(0)I$, persists.

## Limits

**ARGUED** No dimension-independent bound on $P$ or uniqueness follows here. I did not independently establish transport regularity or the paper's later scalar certificates.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), no direct use. An invertible affine change of ambient link coordinates cannot give a smooth full-support target.
- **ARGUED** Sharp symmetric slicing (2026-12-22), untested. Try an odd one-dimensional transport adapted to a symmetric extremizer. Test first whether the required spectral inverse even exists, since the derivative of an odd map is even.
