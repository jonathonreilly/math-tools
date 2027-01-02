---
name: Curvature amplification in a shrinking qubit block
does: Forces a unique normalized monotone metric from bounded sectional curvature in dimension at least three.
use_when: A unitarily invariant metric restricts homogeneously to diagonal blocks with a variable mass.
kind: rigidity
field: Quantum information geometry
status: proved
checked: Codex computed the block metric and solved the resulting radial equation
source: https://arxiv.org/pdf/2612.37330 §5 Lemma 5.1 and (5.7) pp. 13–14, §2
found: 2026-12-29
---

## Statement

PROVED. On positive definite trace-one Hermitian matrices of size \(n\ge3\) use a normalized symmetric positive operator-monotone function \(f\) on the positive half-line, \(f(1)=1,\ f(t)=t f(1/t)\). In a diagonal eigenbasis with probabilities \(p_i\), the squared length of a traceless Hermitian tangent \(A\) is
\(\sum_{ij}|A_{ij}|^2/[p_j f(p_i/p_j)]\).
If the absolute sectional curvatures are bounded over the entire interior, then \(f(t)=(1+\sqrt t)^2/4\). Conversely this metric has constant curvature \(1/4\).

## Why it works

PROVED. The fixed points under unitary conjugation of the last \(n-2\) coordinates form a totally geodesic submanifold \(p\sigma\oplus(1-p)I/(n-2)\), with \(\sigma\) a qubit. Geodesic uniqueness keeps invariant initial data fixed.

CHECKED. Cross terms are proportional to \(\operatorname{Tr}d\sigma=0\). The metric becomes \(dp^2/[p(1-p)]+p g_2=dv^2+\sin^2(v/2)g_2\) for \(p=\sin^2(v/2)\). The warped curvature of a fiber plane is \(1/4+(K_2-1/4)/p\). Boundedness forces \(K_2=1/4\). With Bloch radius \(r=\sin t\), the angular coefficient squared is \(r^2/[(1+r)f((1-r)/(1+r))]\). Radial curvature forces the warping function to solve \(h''=-h/4,\ h(0)=0,\ h'(0)=1\), giving \(2\sin(t/2)\) and the stated function. Conversely \(\rho\mapsto2\sqrt{\rho}\) gives the round metric of radius two.

## Limits

ARGUED. Bounds away from rank loss do not suffice. Scalar curvature can mix the diverging planes with other signs. The paper's separate integral representation for all qubit parameters was not checked.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no use seen. This is metric curvature on states, with no comparison to a time generator.
- ARGUED · Constant scalar curvature of monotone metrics (2026-12-29), left open in the source for \(n\ge3\). Compute the mixed normal planes before using this argument on the scalar trace.
