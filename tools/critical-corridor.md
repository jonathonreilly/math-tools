---
name: Eliminating a critical corridor by a second change-of-measure bound
does: Prove nullity at the cube-root threshold when a first cover estimate only confines the surviving paths.
use_when: A clipped two-scale weight has different linear slopes on the two sides of a centered walk.
kind: multiscale
field: Random fractal geometry
status: proved
checked: CHECKED by Codex by summing the geometric rounding errors and deriving the independent-block cost
source: https://hexagonmath.org/2612.09492v1 §§2.2–2.3 pp. 7–8, (2.3)–(2.7)
found: 2026-12-29
---

## Statement

PROVED in the affine critical case. CHECKED abstraction. Under a reference path law Q let \(X_n\) be a sum of bounded i.i.d. centered real increments with positive variance, \(r>1,\ l(n)=\lceil rn\rceil,\ A\le r^{1/3},\ D\ge r\).
Suppose a random set coded by such paths (all allowed increments uniformly bounded) has, for each deterministic prefix event E through l(n), covers of the corresponding points with diameters uniformly tending to zero and expected p-dimensional cost at most
\[
 C E_Q[{\bf1}_E e^{F_n}],\qquad F_n=\min(A X_n,D X_n)-X_{l(n)} .
\]
Then its p-dimensional Hausdorff measure is zero almost surely.

## Why it works

Choose small \(c>0\) so \(\sup_n E_Q e^{cX_n^2/n}<\infty\) by Hoeffding. Discard paths with \(F_n\le cX_n^2/n-3\log n\) infinitely often by summable expected covers. For negative \(X_n\), \(v_n=-X_n/n\) then satisfies \(v_{l(n)}\ge v_n+c'v_n^2-O(\log n/n)\). Along geometric iterates total error is \(O(\log n/n)\). Starting above twice that error forces unbounded growth. Thus \(X_n\ge-O(\log n)\). Both signs give \(X_{l(n)}\le r^{1/3}X_n+3\log n\). Iterate backwards from N using \(\lfloor N/r\rfloor\), paying bounded rounding costs before normalization. The normalized errors sum geometrically, so \(|X_i|\le H i^{1/3}\) for some path-dependent integer H.

Fix H. Confinement through n requires every disjoint block of length \(\lceil L_H n^{2/3}\rceil\) to have absolute increment at most \(2H n^{1/3}\). For large fixed \(L_H\) the CLT gives probability at most 1/2 per block eventually. Thus its probability is at most \(C_H e^{-c_H n^{1/3}}\). Apply the cover bound again inside this event with \(F_n\le c_H n^{1/3}/2\). Survivors must now lose a fixed positive amount in \(X_n/n^{1/3}\) at every dilation, since rounding costs \(O_H(1/n)\). This contradicts confinement. Take the countable union over H.

## Limits

Clipping before summation, a positive reference variance and the prefix-event estimate are crucial. Independence is needed here in the reference law. I did not verify the positive-volume direction, random transfer or simultaneous chart estimates.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Open only if a scale decomposition yields this precise cover cost for exceptional contributions. First test the law of increments on separated shells for a uniform small-ball bound conditional on the previous shells. Shared slow modes can destroy the product saving. No such Wilson representation is known from this audit.
