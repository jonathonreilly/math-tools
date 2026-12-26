---
name: Higher integrability from a gap downstairs
does: Control a positive eigenfunction on a possibly infinite cover using only the base Poincaré gap.
use_when: There is no useful gap upstairs but a power of the eigenfunction has lower Rayleigh quotient than the base gap.
kind: bound
field: Spectral geometry
status: proved
checked: Reader checked the Sobolev pushdown, volume exponent and threshold. Congruence gap and geometry of the source covers not checked.
source: https://arxiv.org/pdf/2612.40056v1 §5, Proposition 5.1 and equations (5.2)–(5.3), pp. 24–26
found: 2026-12-26
---

## Statement

PROVED in a hyperbolic setting. CHECKED form for a Riemannian covering π:S→T of complete second-countable manifolds. Let T have finite volume V>0 and Poincaré inequality \(\|\nabla v\|_2^2\ge g(\|v\|_2^2-V^{-1}(\int v)^2)\) with g>0. For bounded nonnegative smooth \(\phi\in W^{1,2}(S)\) solving \(-\mathrm{div}\nabla\phi=\lambda\phi\) weakly, 2<p≤4, \(b=p^2\lambda/(4(p-1))<g\),
\[
 (1-b/g)\int_S\phi^p\le V^{1-p/2}(\int_S\phi^2)^{p/2}.
\]
Use unnormalized Riemannian volume on both spaces.

## Why it works

CHECKED. Push a compactly supported smooth w down by \(v(y)=(\sum_{\pi x=y}|w(x)|^2)^{1/2}\). This preserves the L² norm, and the norm map on every fiber contracts the gradient by Cauchy. Extend by density and lower semicontinuity. For w=φ^{p/2}, test the equation by φ^{p−1} to get \(\|\nabla w\|_2^2=b\|w\|_2^2\). Boundedness makes both powers legitimate. Poincaré leaves the square of the integral of v divided by V. Bound v by \((\sum_{\pi x=y}\phi(x)^2)^{p/4}\) and integrate by concavity.

## Limits

The bound blows up at b=g. The fiber norm removes signs, so a low antisymmetric eigenfunction need not push down to a mean-zero function. There is no spectral exclusion here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested for lifted lattice sectors. Test a double cover with a slowly varying sign and nearly constant modulus. Delocalization is compatible with a small gap, so an additional cancellation estimate would be required.
