---
name: A terminal error bound for integrated martingales
does: Control the maximum truncation error over a time interval by the error at its right endpoint.
use_when: The derivative of the residual is a martingale after revealing the random coefficients at time zero.
kind: bound
field: Probability and diffusion models
status: conditional
checked: Assistant derived the maximal inequality and checked the Hermite series and variance by hand
source: https://arxiv.org/pdf/2612.36970 §4.1 (29)–(31) p. 15 and §4.2 Thm 4.2 (33)–(38) pp. 16–17, maximal estimate added here
found: 2026-12-29
---

## Statement

CHECKED, independent extension. Let \(M_t\) be a real continuous martingale on \([0,U]\), \(0<U<\infty,\ E|M_U|^p<\infty,\ 1<p<\infty\). For \(R_t=\int_0^t M_s\,ds\),
\[
 \big\|\sup_{t\le U}|R_t|\big\|_p\le\frac p{p-1}\|R_U\|_p .
\]
The same argument works for an integral against a deterministic continuous strictly increasing clock starting at zero, by changing time.

PROVED in the paper at fixed times. Let \(B\) be standard real Brownian motion, \(\psi_n=\mathrm{He}_n/\sqrt{n!}\) the orthonormal probabilists’ Hermite polynomials of standard Gaussian measure \(\phi\), and \(W\) an independent isonormal Gaussian process on \(L^2(\phi)\) with coordinates \(\xi_n=W(\psi_n)\). For \(0\le t\le U<1\) define \(P_n(x,s)=s^{n/2}\psi_n(x/\sqrt s)\) by polynomial extension at zero and
\[
 Z(t)= W\left(\int_0^t\frac{y-B_s}{1-s}
 \frac{d\mathcal N(B_s,1-s)}{d\phi}(y)\,ds\right),
 \qquad Z_N(t)=\sum_{n=1}^N \xi_n\sqrt n\int_0^t P_{n-1}(B_s,s)\,ds .
\]
Here the argument of \(W\) is fixed after conditioning on \(B\). In the paper's logarithmic clock this \(Z(t)\) is \(Z_{-\log(1-t)}\). For \(N\ge0\) the terminal mean square is \(2\sum_{k\ge N+2}U^k/k\). CHECKED, using continuous versions,
\[
 E\sup_{0\le t\le U}|Z(t)-Z_N(t)|^2
 \le 8\sum_{k\ge N+2}U^k/k
 \le \frac{8U^{N+2}}{(N+2)(1-U)} .
\]

## Why it works

CHECKED. Project the **terminal integral** onto the present. Conditional Fubini gives \(Y_t=E[R_U\mid\mathcal F_t]=R_t+(U-t)M_t\). Solving this first-order equation pathwise yields
\[
 R_t=(U-t)\int_0^t\frac{Y_s}{(U-s)^2}\,ds,\quad t<U.
\]
The positive kernel has mass \(t/U\). Pass to \(U\) by continuity. CITED. Doob's \(L^p\) inequality on \(Y\) now gives the assertion.

CHECKED. The density ratio has coefficient \(E[\psi_n(B_1)\mid B_s]=P_n(B_s,s)\), by the exponential generating function. Differentiation in the mean inserts the prefactor \((y-B_s)/(1-s)\) and lowers the coefficient to \(\sqrt n P_{n-1}\). For a fixed Brownian path on this compact interval the ratio and its derivative have bounded Gaussian \(L^2\) norm. Each \(P_j(B_s,s)\) is a martingale with covariance \(\min(s,t)^j\). Reveal all independent \(\xi_n\) initially. Any finite tail of the derivative remains a martingale. Its integrated mode \(n\) has second moment \(n\int_0^U\int_0^U\min(s,t)^{n-1}\,ds\,dt=2U^{n+1}/(n+1)\). Distinct modes are orthogonal. Apply the maximal estimate to finite tails, then take the Cauchy limit in \(L^2\) of the uniform norm. Fixed-time expansion identifies the resulting continuous version.

## Limits

CHECKED. At \(U=1\) the variance series diverges. The bound is averaged over both sources of randomness. Revealing the entire Brownian path initially would invalidate the martingale argument. I did not check the empirical-process approximation or time quadrature. The paper's continuous endpoint uses other estimates.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested for an integrated scale error. Check first whether its derivative really is adapted and drift-free after revealing the fixed disorder. A predictable drift can return the error to zero at the terminal scale while leaving an arbitrarily large excursion earlier. The pressure difference has no such representation here.
