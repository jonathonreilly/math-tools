---
name: A twice differentiable penalty for a Dini modulus
does: Build a bounded increasing correction whose logarithmic slope dominates a continuous modulus and whose second logarithmic derivative is controlled.
use_when: A maximum principle needs to differentiate a penalty twice but the underlying modulus has no derivative.
kind: bound
field: Nonlinear elliptic equations
status: proved
checked: Codex differentiated the integral and verified all scale and slope constants
source: https://arxiv.org/pdf/2612.40295v1 §2 Proposition 2.3 pp. 6–7 and equations (3.2)–(3.7) pp. 9–10
found: 2026-12-26
---

## Statement

PROVED · Suppose \(\delta:[0,1]\to[0,\infty)\) is continuous nondecreasing, \(\delta(0)=0\), \(I=\int_0^1\delta(t)\,dt/t<\infty\). Let \(s_0=\tfrac12e^{-256I}\), \(K(0)=0\), and for \(0<r\le s_0\) put
\[
 K(r)=64\int_0^{2r}(t^{-1}-(2r)^{-1})\delta(t)\,dt.
\]
Then \(K\) is continuous at zero and twice continuously differentiable for positive radii. One has \(0\le K\le64I,\ 32\delta(r)\le rK'(r)\le1/4,\ 0\le r(rK'(r))'\le1/4\).

## Why it works

CHECKED · The kernel vanishes at the moving endpoint. Thus \(rK'=32r^{-1}\int_0^{2r}\delta(t)\,dt\), and \(r(rK')'=64\delta(2r)-rK'\). Restrict to the upper half for the lower bound. For \(I>0\), \(I\ge\delta(2s_0)\log(1/(2s_0))=256I\delta(2s_0)\). For \(I=0\) the modulus vanishes. The Dini integral gives continuity.

PROVED · For a shape parameter \(0<\theta\le1/4\) and \(\phi\ge0\), take \(r=s_0(4\theta)^{1/4}e^{-\phi/2}\) and \(P=4s_0\theta e^{K(s_0)-K(r)-\phi}\). Then \(2\theta P_\theta=P-P_\phi\) and \(P+P_\phi=PrK'/2\). The second identity leaves a positive amount to pay for oscillation.

## Limits

The available scale is exponentially small in \(I\). The borderline modulus \(1/\log(e/t)\) has divergent Dini integral. I did not verify every use of the coupled penalty in the PDE argument.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Open only for a remainder after subtracting the marginal term. For scale \(t=2^{-j}\), check whether \(\sum_j\delta(2^{-j})\) is bounded uniformly in cutoff. A \(1/j\) tail fails, a \(1/j^2\) tail passes this test. A modulus of the full bare coupling is not supplied.
