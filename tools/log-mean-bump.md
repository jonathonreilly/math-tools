---
name: Sharp logarithmic mean bound with bounded curvature
does: Bound the integral of a positive face from its endpoints and a quadratic curvature allowance.
use_when: Log concavity gives the wrong side of a quadrature bound and a lower curvature bound is available.
kind: bound
field: Stochastic identification and interpolation
status: proved
checked: Codex verified the reflected covariance sign and equality case by hand.
source: https://doi.org/10.5281/zenodo.25646921 §6.3–6.5, pp. 15–17, Theorems 6.7–6.8
found: 2026-12-26
---

## Statement

PROVED. For continuous \(f\) on \([0,1]\), let \(b(t)=r^2t(1-t)/2\) with \(r\) real. If \(f\) is concave and \(f-b\) convex, then for \(a=e^{f(0)},c=e^{f(1)}\)
\[
 L(a,c)\le\int_0^1 e^{f(t)}dt\le L(a,c)\int_0^1 e^{b(t)}dt,\qquad L(a,c)=(c-a)/\log(c/a)
\]
with \(L(a,a)=a\). Both factors are optimal. The upper estimate needs only the second shape condition.

## Why it works

CHECKED. The exponential is between \(a^{1-t}c^t\) and that chord times \(e^b\). Average the chord with its reflection to get \(\sqrt{ac}\cosh((t-1/2)\log(c/a))\). This increases in distance from the midpoint while the bump factor decreases. Integrate the product of opposite differences at two independent uniform points. Equality examples are affine \(f\) below and \(f=b\) above.

## Limits

For \(C^2\) inputs the two tests are \(-r^2\le f''\le0\). A Gaussian exponential tilt supplies the lower curvature bound by convexity of a log Laplace transform. Concavity needs another proof. No author Lean tree replayed.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, failed for direct pressure interpolation. Log partition functions are convex in the coupling and a difference of two such pressures has no automatic curvature sign. An extensive \(r^2\) would also lose the target.
