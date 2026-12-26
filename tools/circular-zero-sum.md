---
name: Recovering an inverse-square zero sum on a closed disc
does: Extracts a signed quadratic zero statistic from two upper growth bounds without separating boundary zeros.
use_when: The analytic function has a removable Gaussian growth term and may vanish on the counting circle.
kind: bound
field: Complex analysis and statistical mechanics
status: proved
checked: Codex — checked factors, sign, boundary correction and finite constants
source: https://hexagonmath.org/2612.08326v1 §5 final subsection V3, circular zeros
found: 2026-12-26
---

## Statement

PROVED mechanism, finite version. Suppose \(F\) is holomorphic near \(|z|\le2R,\ R>0\), \(F(0)=1\). Suppose
\[
 \log|e^{az^2/2}F(z)|\le M\quad(|z|=R),\qquad
 \log|e^{bz^2/2}F(z)|\le M_2\quad(|z|=2R)
\]
for finite \(M,M_2\ge0\) and complex \(a,b\). With zeros repeated by multiplicity,
\[
 \left|a+(\log F)''(0)+\sum_{|\zeta|\le R}\zeta^{-2}\right|
 \le\frac{4M+M_2/\log 2}{R^2}.
\]

## Why it works

CHECKED. Jensen at \(2R\) gives \(N(R)\le M_2/\log 2\). Divide the first tilted function by \((1-z/\zeta)/(1-\bar\zeta z/R^2)\) for each strictly interior zero. These factors equal one at zero and have boundary modulus \(R/|\zeta|\). The quotient has an analytic log inside with real part at most \(M\) and constant term zero. The Carathéodory bound on its second coefficient is \(2M/R^2\). Twice this coefficient equals the expression inside absolute values with each zero term replaced by \(\zeta^{-2}-\bar\zeta^2/R^4\). On the circle this difference vanishes. All corrections together cost at most \(N(R)/R^2\).

## Limits

Angular cancellation is possible. This neither counts microscopic zeros sharply nor supplies a zero-free disc. The paper obtains small growth remainders by cutting a forest at large responses. I did not verify all those estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Apply separately to normalized finite-volume source partitions, keeping the extensive quadratic terms paired. Reject if individual remainder bounds are extensive or if zeros prevent analytic division of the two volumes. Even a small signed sum permits cancelling zeros at arbitrarily small radius.
