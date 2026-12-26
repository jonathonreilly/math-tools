---
name: Cancel an indefinite determinant by a fiber energy
does: Turn a positive conserved current and a fiberwise Monge–Ampère solution into a scalar energy inequality with only boundary leakage.
use_when: A Schur complement has unknown sign and the moving boundary has a common tangential null direction.
kind: comparison
field: Nonlinear PDE and dispersive estimates
status: proved
checked: CHECKED by Codex, boundary sign, Schur cancellation and both constants, conditional on the smooth solution
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Local-smoothing-for-the-Euclidean-wave-equation-October-25-2026/paper.pdf §4, Energy balance and Energy comparison, with §§3.2–3.3 and §5
found: 2026-12-22
---

## Statement

**PROVED** The following is the smooth identity isolated from the wave geometry. Use blocks of three real coordinates, base $z\in\mathbb R^3$ indexed by $T$ and $n\ge2$ fiber blocks $\zeta$. Put $e=(1,\mathbf i,\mathbf j)$, $G_a(v)=\sum_\alpha e_\alpha\partial_{a\alpha}v$, $H_{ab}(v)=\sum_{\alpha\beta} e_\alpha\bar e_\beta\partial_{a\alpha}\partial_{b\beta}v$. Use Hermitian quaternion matrices with $A:B=\Re\operatorname{tr}(AB)$ and the Moore determinant. Suppose all data are smooth up to the wall.

1. The fibers $\Omega_z=\{\zeta:r(z,\zeta)<0\}$ are locally uniformly bounded (periodic coordinates allowed), with $\nabla_\zeta r\ne0$ on their boundary.
2. $A\ge0$, $\mu=A_{TT}>0$, and the real columns of $(\Re(\bar e_\alpha A_{ab}e_\beta))_{a\alpha,b\beta}$ have zero divergence in the total space.
3. $B=H(B_0)\ge0$ and its fiber block both have rank one. $A:B=0$. At each wall point $B,H(r)$ have a common nonzero kernel vector in the quaternionic orthogonal complement of $G(r)$.
4. A real $u\le0$ vanishes on the wall. With $D=H_{\rm fib}(B_0+u)>0$ assume $\det D=\lambda\mu$ for constant $\lambda>0$. Write
$$
 H(B_0+u)=\begin{pmatrix}l&c^*\\c&D\end{pmatrix},\quad
 \sigma=l-c^*D^{-1}c,\quad \Sigma=H(B_0+u)-\sigma e_Te_T^*.
$$
Here $e_T$ is the coordinate vector of the base block. Put $D_\theta=(1-\theta)B_{\rm fib}+\theta D$, $X=\int_{\Omega_z}(-u)\mu$, and
$$
 F=X+\lambda^{-1}\int_{\Omega_z}u\int_0^1\det D_\theta\,d\theta\,d\zeta .
$$
Then $\Sigma\ge0$ and
$$
 \frac{n-1}{n+1}X\le F\le\frac n{n+1}X,\qquad
 \Delta_z F+\int_{\Omega_z} A:\Sigma\,d\zeta
 =\int_{\partial\Omega_z}(u/r)\,G(r)^*A G(r)\frac{dS_\zeta}{|\nabla_\zeta r|}.
$$
Use the smooth boundary trace of $u/r$ and the **full** gradient in the quadratic form.

## Why it works

**CHECKED** Against a compactly supported function of $z$, Green's identity gives $\Delta_z X=\text{wall}-\int A:H(u)$. Schur elimination gives $A:H(u)=A:\Sigma+\det H(B_0+u)/\lambda$. Apply the same Green identity to the full cofactor of $H(B_0+\theta u)$, whose columns are conserved by [cofactor-divergence](cofactor-divergence.md). Its base diagonal is $\det D_\theta$. Its normal entry is the determinant on $G(r)^\perp$, which vanishes since the restriction there equals the restriction of $B+\theta(u/r)H(r)$ and has a null vector. Integrating the determinant derivative in $\theta$ therefore gives exactly the opposite full determinant term. The initial determinant is zero.

For the size, the rank-one perturbation gives $\det D_\theta=\theta^n\det D+(1-\theta)\theta^{n-1}C(D):B_{\rm fib}$, with $C$ the determinant gradient. Thus $F=nX/(n+1)-I/[\lambda n(n+1)]$ for $I=\int(-u)C(D):B_{\rm fib}\ge0$. Integration by parts gives $n\lambda X-I=\int G_{\rm fib}(u)^*C(D)G_{\rm fib}(u)\ge0$.

## Limits

**ARGUED** The identity moves the entire difficulty to producing a compatible Dirichlet solution and controlling its normal flux. The vanishing cofactor boundary term does not annihilate the boundary term for $A$. I did not verify the existence theory in Appendix A or the full wave barrier estimate. A background of higher rank changes the comparison constants and interpolation polynomial.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), untested. Seek an auxiliary interpolation with one exceptional direction for a blocked boundary measure. On one block, test whether a positive response tensor annihilates the proposed rank-one background. Strict positivity on that direction kills this implementation before any Dirichlet analysis. There is no current or wall with these properties supplied here.
