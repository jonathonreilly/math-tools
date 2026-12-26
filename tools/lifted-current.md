---
name: A positive conserved tensor from two auxiliary states
does: Lift a symmetric first-order system to a positive tensor with divergence-free columns and a polarization-dependent Gaussian weight.
use_when: A mode has a null eigenvector and its angular concentration has to survive a nonlinear coordinate change.
kind: construction
field: Dispersive PDE
status: proved
checked: CHECKED by Codex, product rule, change of variables and an eigenvector chart
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Local-smoothing-for-the-Euclidean-wave-equation-October-25-2026/paper.pdf §§2.1–2.3 and Appendix E, first two subsections
found: 2026-12-22
---

## Statement

**PROVED** Let $C^\mu$ be constant real symmetric $n\times n$ matrices. Let $f$ be a holomorphic vector solution of $\mathscr P f=\sum_\mu C^\mu \partial_{X^\mu}f=0$ on an open complex domain. For real $X,w_1,w_2$, with each $w_\ell\in\mathbb R^n$, define wherever admissible
$$
 q^\mu=\tfrac12\sum_\ell w_\ell^t C^\mu w_\ell,\quad
 G=\overline{f(X-iq)},\quad V_{\ell a}=\sum_\mu(C^\mu w_\ell)_a\partial_{X^\mu},
 \quad Z_\ell=\sum_a G_a(\partial_{w_{\ell a}}+i V_{\ell a}).
$$
Then $B=\Re\sum_{\ell=1}^2 Z_\ell\otimes\overline{Z_\ell}$ is symmetric positive semidefinite with divergence-free columns in all real variables.

**CHECKED** With $n+1$ physical coordinates, adjoin a passive complex $\eta$ with zero tensor rows and columns. Write $z=w_1+i w_2$. For a constant real vector $c$ set
$$
 \Theta=(X,\omega),\quad\omega^\mu=z^t C^\mu z/2+c^\mu\eta,\quad
 M_{\mu a}=(C^\mu z)_a,\qquad J=|\det_{\mathbb C}[M,c]|^2.
$$
On any invertible chart with $J>0$, $(D\Theta\, B\,D\Theta^t/J)\circ\Theta^{-1}$ has the same two properties.

## Why it works

**CHECKED** The derivatives in parentheses kill $X-iq$, hence $\bar G$, and send $G$ to $2iV_{\ell a}G$. Thus $\operatorname{div}Z_\ell=2i w_\ell^t\mathscr P G=0$. The other product-rule term is $-i\sum_\mu (G^t C^\mu\bar G)\partial_{X^\mu}$, purely imaginary. Testing the transformed divergence leaves the Hessian contraction $B:D^2\Theta$. It vanishes because the two state blocks of $B$ coincide, their mutual block is zero and the two pure second derivatives of a holomorphic quadratic have opposite signs. The density factor is essential.

**PROVED** For modes $e^{ip\cdot X}$, the multiplier uses the Hermitian form $e^{p\cdot q}$. If $-\sum p_\mu C^\mu=\kappa\left(\begin{smallmatrix}|v|^2&-v^t\\-v&I\end{smallmatrix}\right)$ with $\kappa>0$, $z=(R,\zeta)$, the multiplier is $e^{-\kappa|\zeta-vR|^2/2}$. The coordinate map instead uses the bilinear form. For $C^0=I$, $\phi=\lambda_{\max}(\sum_{j=1}^n \xi_j C^j)$ simple near a unit ray $\omega_0$, the unit eigenvector $e$ supplies the analogous chart if $D^2\phi>0$ transversally. Indeed $Lh=\Pi_{e^\perp}C(h)e$ gives $De[h]=S^{-1}Lh$ and $D^2\phi[h,h]=2\langle Lh,S^{-1}Lh\rangle$ there, where $S=(\phi I-C)|_{e^\perp}$. Equal transverse dimensions give invertibility.

## Limits

**CHECKED** $B$ is a sum of four real squares. Its determinant can vanish identically. An interior eigenvalue may give exponential growth, and a repeated eigenvalue can destroy the chart. I checked the chart by differentiating the normalized eigenvector equation. I did not verify the full cap estimate or global extension argument.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), failed as a direct transfer. Substituting covariant derivatives in the displacement requires parallel transport. Compare the two orders around one plaquette. A noncentral holonomy acts nontrivially on adjoint data, so the flat cancellation needs an additional curvature estimate. The flat identity also holds in the abelian case.
- **ARGUED** Variable-coefficient local smoothing (2026-12-22), open. Freeze the symbol on a ray and compute the new divergence terms from varying eigenprojections. An unbounded contribution at the cap width would rule out this freezing step.
