---
name: Local inversion of a polynomial average by an exterior Yukawa problem
does: Invert a spherical average on polynomials with an exponentially small cost for data away from the evaluation point.
use_when: A transform diagonalizes in Legendre polynomials but the degree grows with the large parameter.
kind: bound
field: Spectral analysis and scattering
status: proved
checked: CHECKED by Codex by recomputing the radial recurrence and the angular cap estimate.
source: https://doi.org/10.5281/zenodo.25645392 §9.3, Eq. (9.4) and Lemma 9.2, pp. 24–25.
found: 2026-12-28
---

## Statement

**PROVED.** Fix \(m>0,\ X\ge2\). For complex polynomials let
\[
 (T_X P)(k)=\int_0^\infty e^{-t}\int_0^{2\pi}
 P(ku+\sqrt{m^2+k^2}\sqrt{u^2-1}\cos\phi)\,\frac{d\phi}{2\pi}dt,
 \qquad u=1+t/X.
\]
It is invertible on each space of polynomials of degree at most \(n\). Uniformly for real \(k\) in any fixed compact interval there is \(R\) and, for each sufficiently small fixed \(d>0\), constants \(C_d,a_d>0\) independent of degree and \(X\), such that
\[
 |(T_X^{-1}Q)(k)|\le \sup_{|z-k|\le d}|Q(z)|+
 C_d e^{-a_d X}\sup_{|z-k|\le R}|Q(z)|.
\]

## Why it works

The zonal harmonic product formula continued polynomially makes \(P_j(ik/m)\) eigenvectors for Legendre polynomials normalized at one. Their eigenvalues are
\(\lambda_j(X)=\sum_{l=0}^j(j+l)!/[(j-l)!\,l!\,(2X)^l]\).
Represent the reciprocal functional \(\mathcal L_X P_j=1/\lambda_j(X)\) as
\(\lim_{\rho\to\infty}(\rho/X)e^{\rho-X}U(\rho e)\), where \(e\) is a unit vector and \((\Delta-1)U=0\) outside the radius-\(X\) ball in three dimensions with boundary value \(F(e\cdot\omega)\) and decay at infinity.

**CHECKED.** For \(F=P_j\) substitute the radial multiplier \(Xe^{X-\rho}\lambda_j(\rho)/(\rho\lambda_j(X))\). The equation requires \(2(l+1)c_{l+1}=(j-l)(j+l+1)c_l\) for coefficients of \(\rho^{-l}\), exactly the factorial ratio. Cover the far boundary \(e\cdot x\le(1-\epsilon)X\) by \(O(X^2)\) unit balls centered there. Each barrier \(e^{1-|x-x_i|}/|x-x_i|\) is at least one on its patch and contributes at most \(e^{1-\epsilon X}/X\) in the normalized limit. The maximum principle applied to all real projections costs \(O(Xe^{-\epsilon X})\) times the global norm plus the near-boundary maximum.

Apply \(\mathcal L_X\) to the angular average of \(Q(kb-i\sqrt{m^2+k^2}\sqrt{1-b^2}\cos\phi)\) as a polynomial in \(b\). The same product formula gives the inverse. For \(b\) close to 1 the arguments lie within \(d\) of \(k\), otherwise within a fixed \(R\).

## Limits

The norms are complex disc norms. Interpolation from noisy real values can erase the exponential gain. The integral to infinity is justified here for polynomials. The paper's separate physical approximation and scattering inputs were not checked.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct use before control of a mass scale. The source's application already uses a positive bulk mass and an isolated pole.
- Inverse scattering (2026-12-28), ARGUED. Test whether complex interpolation growth on the large disc stays below \(e^{a_d X}\). Otherwise the localized inverse gives no stable recovery.
