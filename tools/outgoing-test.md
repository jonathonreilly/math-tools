---
name: Eliminating one stationary point in a tested wave limit
does: Recover the outgoing amplitude with a quantitative error using a null derivative and a polynomial angular test.
use_when: Energy data have no angular derivatives and the antipodal stationary point contributes at leading order.
kind: bound
field: Wave equations and mathematical relativity
status: proved
checked: CHECKED by Codex for the endpoint, sign and constants and an additional all-frequency free-wave estimate by hand.
source: https://doi.org/10.5281/zenodo.25644994 §3, Theorem 3, pp. 4–5, for the fixed annulus.
found: 2026-12-28
---

## Statement

**PROVED** for the free wave on a fixed annulus in three spatial dimensions. With \(c=(2\pi)^{-3/2},\ \rho=|\xi|,\ \theta=\xi/\rho\), let
\[
 w_+(t,x)=c\int a(\xi)e^{ix\cdot\xi-it\rho}\,d\xi .
\]
Take \(a\in L^2\) supported on \(0<\rho_0\le\rho\le\rho_1<\infty\). For the paper's transverse traceless tensor take \(a\xi=0,\ \operatorname{tr}a=0\). The integration works componentwise, including for scalars. For a polynomial tensor \(T\) restricted to the sphere and \(\eta\in C_c^\infty(\mathbb R)\), define
\[
 J_R=\int\eta(u)T(\omega):\tfrac R2(\partial_t-\partial_r)w_+(R+u,R\omega)\,d\omega\,du,\quad
 J_\infty=-2\pi c\int a(\xi):T(\theta)\widehat\eta(\rho)\,d\xi
\]
where \(\widehat\eta(\rho)=\int\eta(u)e^{-iu\rho}du\), using surface area measure on the sphere. Then \(|J_R-J_\infty|\le C R^{-1}\|a\|_2\).

**CHECKED extension here.** For this free tested functional, remove the annulus. The same bound holds with \(C=C(T,\eta)\) for \(a\in L^2(\mathbb R^3)\). For just \(\|\rho a\|_2<\infty\), the error is at most \(C R^{-1/2}\|\rho a\|_2\) for \(R\ge1\), improving to \(C R^{-1}\|\rho a\|_2\) if \(\int\eta=0\). Define the tested functionals by continuous extension from smooth compact annular data.

## Why it works

**CHECKED.** Set \(z=\omega\cdot\theta,\ \lambda=R\rho\). The azimuthal integral \(G(z)\) of \(T\) is polynomial, since odd transverse monomials average to zero and the others supply powers of \(1-z^2\). Derivatives through order two are bounded uniformly in direction. The derivative contributes \(-i\lambda(1+z)/2\). For \(H=(1+z)G\) the endpoints are \(0,4\pi T(\theta)\) at \(-1,1\) respectively. Two integrations by parts give
\[
 -\tfrac{i\lambda}2\int_{-1}^1 e^{i\lambda(z-1)}H(z)\,dz
 =-2\pi T(\theta)+E,\quad
 |E|\le (|H'(1)|+|H'(-1)|+\|H''\|_1)/(2\lambda).
\]
At low frequency the original integral is \(O(\lambda)\) including the prefactor, so \(|E|\le C_T\min(1,\lambda^{-1})\).

For the extension, the squared \(L^2(d\xi)\) error multiplier norm is bounded by \(C R^{-2}\int_0^\infty|\widehat\eta|^2d\rho\) using the radial Jacobian. For the energy norm divide the multiplier by \(\rho\). Its squared norm is bounded by
\[
 C\int_0^\infty|\widehat\eta(\rho)|^2\min(1,(R\rho)^{-2})\,d\rho.
\]
Splitting at \(1/R\) gives \(O(1/R)\). When \(\widehat\eta(0)=0\), use \(\widehat\eta/\rho\in L^2(d\rho)\) for \(O(R^{-2})\). The limiting multiplier itself is bounded in the required dual norms by rapid decay and the radial Jacobian.

## Limits

**CHECKED sharpness in operator norm.** For scalar \(T=1,\ \widehat\eta(0)\ne0\), the error multiplier before the time factor tends to \(2\pi\) as \(R\rho\to0\). The squared energy-dual norm on \(0<\rho<c_0/R\) is at least a positive constant times \(1/R\). Thus a uniform \(R^{-1}\) energy estimate requires extra cancellation or control. This lower bound allows data varying with \(R\).

**PROVED** on the fixed annulus for forced waves scattering to a free wave, add a constant times the supremum of the energy-norm remainder after \(R-U\) when \(\eta\) is supported in \([-U,U]\) and \(R>U+1\). The free extension above does not remove the band restriction in that forced estimate or address nonlinear transport.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, no direct use. The calculation for massless free waves already has decay of the tested observable, so such decay cannot distinguish a gap. The low-frequency example is a quick check on proposed extrapolation from a fixed band.
- Nonlinear gravitational radiation (2026-12-28), ARGUED, open. A mean-zero time test could reduce infrared loss. First verify a common optical frame and a uniform forced remainder. Free propagation alone gives neither.
