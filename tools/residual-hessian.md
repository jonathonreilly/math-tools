---
name: Test the Hessian on a first-order commutator residual
does: Exclude every stationary point with a nonzero algebraic residual by a single negative second variation.
use_when: A stationary equation factors through a first-order defect and the Hessian contains the square of the same linear operator.
kind: rigidity
field: Matrix models
status: proved
checked: Codex independently checked the factorization, Hessian coefficients and transverse slice argument.
source: https://arxiv.org/pdf/2612.41214v1, pp. 1–4 and 6–7, (1)–(11), Appendices A–B
found: 2026-12-26
---

## Statement

PROVED for the reduced action. Fix \(N\ge2,\ \Omega>0\) and three traceless Hermitian \(N\)-by-\(N\) matrices. Use summed indices \(1,2,3\) and \(\epsilon_{123}=1\). Put
\[
S=\operatorname{Tr}\left(-\tfrac14[X_a,X_b]^2+
\tfrac{3\Omega^2}{64}X_a^2+i\Omega X_1[X_2,X_3]\right),
\quad (LY)_a=-i\epsilon_{abc}[X_b,Y_c],\quad R=LX/2-3\Omega X/8.
\]
Local minima are precisely \(R=0\), including reducible solutions. At any stationary point with \(R\ne0\),
\[
S''[R,R]=-\sum_{ab}\|[X_a,R_b]\|_{\rm HS}^2-\Omega^2\|R\|_{\rm HS}^2/32<0.
\]

## Why it works

CHECKED \(L^2X/2\) is the double commutator in the gradient. Expanding \((L-\Omega/4)R\) gives that term, \(-\Omega LX/2\) and \(3\Omega^2 X/32\), exactly the gradient. Jacobi gives \(\sum[X_a,R_a]=0\). On transverse \(Y\) satisfying the same constraint, the mixed quartic contribution \(-\sum\mathrm{Tr}[X_a,X_b][Y_a,Y_b]\) equals \(\|LY\|^2-\sum\|[X_a,Y_b]\|^2\) by cyclicity and Jacobi. Thus
\[
S''[Y,Y]=2\|(L-\Omega/4)Y\|^2-\sum\|[X_a,Y_b]\|^2-\Omega^2\|Y\|^2/32.
\]
Use \(Y=R\). Conversely at \(R=0\) the mixed term equals \((3\Omega/8)\langle Y,LY\rangle\). Substitution gives \(\tfrac23\|(L-3\Omega/8)Y\|^2+\tfrac13\sum\|[X_a,Y_b]\|^2\), positive for nonzero transverse \(Y\).

## Limits

Simultaneous fixed conjugation merely conjugates the gauge constraint. For sufficiency use the orthogonal complement of the orbit tangent. A nearby point has a nearest point on the compact orbit, and the difference is transverse there. Uniform transverse positivity along that orbit gives a strict minimum modulo conjugation. I did not check the reduction from the full physical model or any quantum claim.

## Tried on

- Yang–Mills (2026-12-26) CHECKED direct transfer fails. Periodic constant commuting links can have nontrivial cycle holonomy with every plaquette flat. The Wilson action has no deformation supplying the negative mass term. ARGUED a narrower use is to test a proposed nonflat stationary barrier after projecting off gauges and flat directions. Stop if its residual is not transverse or the positive square survives. No cutoff estimate.
