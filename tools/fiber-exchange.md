---
name: Exchanging coordinates before summing concave fiber bounds
does: Uses symmetry to turn weighted sublinear fiber bounds into a global count that rewards large weights.
use_when: One can charge the second coordinate on each first-coordinate fiber, but summing with the minimum weight loses too much.
kind: counting
field: Arithmetic combinatorics
status: proved
checked: Codex checked the exceptional-fiber sign and scalar maximization
source: https://arxiv.org/pdf/2612.36937v1 §8, exchanging the coordinates after (12), p. 16
found: 2026-12-28
---

## Statement

PROVED. On a finite set let \(X,Y\) take values in the same label space with identical counting distributions. Let \(v\) be real-valued on the label space. Put \(f_i=\#\{X=i\}\). On a subset of labels \(I\) suppose \(v(i)\ge1\) and
\(\sum_{X=i}v(Y)\le a_i f_i^{2/3}\) with \(a_i\ge0\). Require \(\sum_{X\notin I}(v(X)-v(Y))\ge0\). For every \(\lambda>1\),
\[
 \sum_{i\in I} f_i\le\frac{4\lambda^3}{27}\sum_{i\in I}\frac{a_i^3}{(\lambda v(i)-1)^2}.
\]

## Why it works

CHECKED. Subtract the omitted contribution from the zero sum of \(v(X)-v(Y)\). This gives \(\sum_I f_iv(i)\le\sum_I a_i f_i^{2/3}\). Multiply by \(\lambda\), then subtract \(\sum_I(\lambda v(i)-1)f_i\). The maximum of \(A x^{2/3}-B x\) over \(x\ge0\) is \(4A^3/(27B^2)\) for \(B>0\). It is enough that the omitted coordinate attains a maximum weight there, as for the zero-coordinate fibers in the source.

## Limits

The omitted mass must itself be bounded separately. I did not check the global choice of weights or all common-zero estimates feeding the application.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Open for a rotation-invariant positive distribution of paired flux labels. Try bounding the conditional weight in the perpendicular direction at fixed first flux. Kill this if the resulting sum of cubed coefficients grows with the cutoff or if contributions carry signs. Axis symmetry alone also holds in U(1).
