---
name: Reflection splitting of a wheel period
does: Resolve a four-dimensional scalar wheel integral into two positive spectral sums separated by one zeta value.
use_when: A radial scale quotient has identical angular propagators commuting with a reflection.
kind: algebraic
field: Perturbative scalar field theory
status: proved
checked: Codex checked the reflection character, Fourier multiplier and normalization.
source: https://arxiv.org/pdf/2612.37261 §IV, (23)–(34), Theorem 2, PDF pp. 10–12
found: 2026-12-29
---

## Statement

PROVED. For $L\ge3$ rim vertices, hub at the origin, use the scalar measure
\[
 \prod_{i=1}^L\frac{d^4x_i}{\pi^2|x_i|^2|x_i-x_{i+1}|^2},\qquad x_{L+1}=x_1
\]
per unit common $\log |x|^2$ (fix the last log radius and divide its radial density by two in $\log |x|$ coordinates). Project the angular trace onto even or odd functions for a single coordinate reflection on $S^3$. Then
\[
 P_\pm=\tfrac12\binom{2L-2}{L-1}\{\zeta(2L-3)\pm\zeta(2L-2)\}.
\]

## Why it works

CHECKED. The trace series of reflection on harmonic polynomials is $(1-z^2)/[(1-z)^3(1+z)]=(1-z)^{-2}$. At degree $m-1$ the trace is $m$ in dimension $m^2$, giving ranks $(m^2\pm m)/2$. Gegenbauer addition on the cylinder gives $2e^{-m|t|}/m$ for the wheel measure, multiplier $4/(k^2+m^2)$. All factors commute with the projection, so insert it once. The radial integral $\frac12\int (4/(k^2+m^2))^L\,dk/(2\pi)$ equals $\binom{2L-2}{L-1}m^{1-2L}$. Positive summands permit integration mode by mode. The odd projection drops $m=1$.

## Limits

The split uses a common reflection around the rim. It need not hold for general graphs or gauge numerators. The subsequent finite coupling coordinate based on two odd wheel weights is a proposal. The accuracy of the resummation was not checked.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Untested for individual UV wheel subgraphs. First insert the vector and ghost numerators and check commutation with the same reflection and positivity of the radial weights. Failure of either spoils the positive-sum argument. Discarding even transfer states would lose the full gap target.
