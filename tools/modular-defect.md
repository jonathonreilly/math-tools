---
name: An integrated modular defect from conditional information
does: Control a weighted continuum of imaginary-power discrepancies by one conditional mutual information.
use_when: A strip argument needs a bound near time zero that a single recovery fidelity cannot supply.
kind: bound
field: Quantum information
status: proved
checked: Codex recomputed the boundary norms, sign of the derivative and Poisson kernel factor, including support projections.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000205-three-query-lcc-bound/three-query-lcc-bound.pdf (§9.2, pp. 20–21, Lemma 9.1)
found: 2026-12-22
---

## Statement

**PROVED.** Let \(\sigma\) be a state on finite dimensional \(A B E\). Subscripts denote reduced states extended by identities, powers vanish on the kernel including at exponent zero, and \(S\) uses natural logarithms. Put
\[
 V_t=\sigma_{AE}^{it}\sigma^{1/2},\qquad
 W_t=\sigma_E^{it}\sigma_{BE}^{-it}\sigma^{1/2+it}.
\]
Both have Hilbert–Schmidt norm 1. With \(I=S(AE)+S(BE)-S(E)-S(ABE)\),
\[
 \int_{\mathbb R}\frac{\|V_t-W_t\|_2^2}{\sinh^2(\pi t)}\,dt\le \frac{2}{\pi} I .
\]

## Why it works

**CHECKED.** Take
\(g(z)=\operatorname{tr}\sigma^{1-z}\sigma_{BE}^{z}\sigma_E^{-z}\sigma_{AE}^{z}\)
on \(0\le\Re z\le1/2\). On the left \(g(it)=\langle W_t,V_t\rangle\). The support of the joint state lies in each extended marginal support and the \(BE\) factor preserves the \(E\) support. Hence the two vectors have unit norm. On the right apply Hilbert–Schmidt Cauchy–Schwarz. The squared norm of the last three factors reduces by partial traces to \(\operatorname{tr}\sigma_E\sigma_E^{-\bar z}\sigma_E\sigma_E^{-z}=1\).

Thus \(\Re(1-g)\) has nonnegative boundary values, vanishes at zero and has inward derivative \(I\) there by differentiating the four powers. The left strip Poisson density at \(a\in(0,1/2)\) is \(\sin(2\pi a)/(\cosh(2\pi t)-\cos(2\pi a))\). Divide by \(a\), discard the right boundary and use Fatou. The density divided by \(a\) tends to \(\pi/\sinh^2(\pi t)\) away from zero, and the boundary discrepancy is half the squared norm.

## Limits

The conclusion is integrated and one-sided. It does not give a uniform bound at each prescribed time. I did not check the subsequent choice of a measurement in §9.3.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, untested.** On a finite representation truncation a small conditional information across a buffer would control modular errors. First test a persistent shared classical label recorded in the buffer. It gives zero defect even if the endpoints agree perfectly, so this alone cannot imply mixing. No uniform conditional-information estimate is supplied.
