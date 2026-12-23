---
name: Full-width separation of paired annular modes
does: Use strict Hankel ratio monotonicity to invert conjugate Fourier pairs without extra exponential loss.
use_when: An inner and an outer wall move together in a complex Helmholtz field.
kind: bound
field: Scattering theory
status: proved
checked: Codex checked the likelihood ratio argument and limiting determinant by hand
source: https://arxiv.org/abs/2612.35174 §1.3, equation (5) and the flux argument, pp. 6–7
found: 2026-12-22
---

## Statement

PROVED. For \(0<a<b\), \(L=\log(b/a)\), put \(R_j=H^{(1)}_j(b)/H^{(1)}_j(a)\) for integral \(j\ge0\), with outgoing Hankel functions. Then \(|R_{j+1}|<|R_j|\). For fixed real \(C\ne0\), the matrices with rows
\[
 (-Ce^{nL}R_{n+1},b),\qquad(-Ce^{nL}\overline{R_{n-1}},b)
\]
and their inverses are uniformly bounded for integers \(n\ge1\). The paper takes \(a,b\) the first two positive zeros of \(J_1\) and \(C=aJ'_1(a)/J'_1(b)\).

## Why it works

CITED Nicholson's integral writes \(|R_j|^2\) as the expectation of \(K_0(2b\sinh t)/K_0(2a\sinh t)\) under density proportional to \(K_0(2a\sinh t)\cosh(2jt)\) on \(t>0\), using modified Bessel functions. CHECKED. The log derivative in the scale variable uses \(q(x)=xK_1(x)/K_0(x)>x\) and \(q'=(q^2-x^2)/x>0\). Thus the quotient decreases. The adjacent density ratio increases because \(s\tanh(st)\) increases with \(s\). The covariance is strictly negative by pairing two independent draws. CITED fixed-argument large-order asymptotics give limits \(e^{-L},e^L\) for the rescaled ratios. Their separation bounds the tail determinant away from zero, and strict monotonicity deals with the finite rest.

## Limits

Constants depend on the radii. The zero mode requires another argument. At the Bessel zeros the real coefficient is \(b(1-R_1^2)>0\). A remaining imaginary residual \(icJ'_1(b)e^{i\theta}\) has zero imaginary boundary flux, so \(c=0\) while the real first Fourier component of the normal derivative remains nonzero. I did not verify analytic dependence on the shape or the scattering-array error bounds.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. A rank-one radial separation gives neither a positive comparison of interacting transfer channels nor uniformity as the annulus degenerates.
