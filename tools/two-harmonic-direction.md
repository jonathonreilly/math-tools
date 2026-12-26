---
name: Direction recovery from unoriented second and third harmonics
does: Upgrade weak recovery of a projected polar vector to strong angular convergence without fixing its sign.
use_when: One harmonic fixes only a line and the amplitude measure may be singular.
kind: rigidity
field: Geometric measure theory
status: proved
checked: Codex checked projection energy, injectivity and local convergence
source: https://arxiv.org/pdf/2612.40268v1 Proposition 2.5 pp. 8–9, equations (2.16)–(2.17)
found: 2026-12-26
---

## Statement

PROVED · Algebraic part of the diffuse-measure argument. On a locally finite Radon measure space in an open Euclidean domain take a measurable unit vector \(p=(p_1,\ldots,p_4)\). Put
\[
 U(c)=(\cos2c,\sin2c,\cos3c,\sin3c),\quad P(c)=U(c)U(c)^T/2.
\]
If \(P(c_r)p\rightharpoonup^*p\) locally in \(L^\infty\) as \(r\downarrow0\) for measurable angles \(c_r\), then a.e. \(p=\pm U(c_*)/\sqrt2\) and
\[
 e^{ic_r}\longrightarrow e^{ic_*}=(p_3+ip_4)/(p_1+ip_2)
 \quad\text{in } L^1_{\rm loc}.
\]

## Why it works

CHECKED · Each matrix is an orthogonal projection. Testing with \(p\) on a relatively compact set makes the integral of \(|p-P(c_r)p|^2=1-p\cdot P(c_r)p\) tend to zero. Pass from any sequence to a subsequence with a.e. vanishing error. Compactness of the circle yields pointwise cluster angles, all with the same ratio because both complex components carry the same sign. The denominator has modulus \(1/\sqrt2\). Bounded convergence and the subsequence criterion give the whole limit.

## Limits

The two projections must be coupled into one real line in four dimensions. Separate unknown signs would leave a half-turn ambiguity. I did not reconstruct the fourth-order commutator estimates supplying the hypothesis.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Test whether a pair of holonomy observables can monitor an unoriented defect. This formula needs a shared phase and both sine components. Ordinary SU(2) conjugacy traces are real and invariant under angle reversal. Failed for those probes alone.
