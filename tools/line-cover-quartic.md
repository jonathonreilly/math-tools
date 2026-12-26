---
name: A quartic Jacobian identity for covering a square by lines
does: Build a positive dual measure on a one-parameter family of lines with exactly uniform planar coverage.
use_when: An integral bound on each section is available but parallel slicing loses too much.
kind: bound
field: Discrete geometry
status: proved
checked: CHECKED by Codex on the four simple roots, both interpolation sums and the total dual weight.
source: https://hexagonmath.org/pdf/2612.08161v1 pp. 2, 5–7, Theorem 1.1 and Lemmas 3.1–3.2
found: 2026-12-26
---

## Statement

PROVED. Let \(Q=[-1/2,1/2]^2\), \(W\ge0\) Borel on \(Q\) and \(L_W(\ell)=\int_{\ell\cap Q}W(|dx|+|dy|)\). For \(0\le\theta<2\pi\) take
\[
 \ell_\theta:\ x\sin\theta+y\cos\theta=\tfrac12\cos2\theta,\quad
 c=|\sin\theta|+|\cos\theta|,\quad q(\theta)=|\sin2\theta|/(4c).
\]
Then \(\int_Q W=\int_0^{2\pi}q(\theta)L_W(\ell_\theta)\,d\theta\). Thus \(L_W\le1\) on all lines implies \(\int_Q W\le2-\sqrt2\log(1+\sqrt2)\).

## Why it works

At an interior point write \(g=x\sin\theta+y\cos\theta-\cos(2\theta)/2\). Parameterize a line by signed arclength from its normal foot. The absolute area Jacobian is \(|g'|\) at a preimage. The axis signs alternate, so there is a root per quadrant. On \(z=e^{i\theta}\),
\[
 -4z^2g=P(z)=z^4-2(y-ix)z^3-2(y+ix)z+1 .
\]
CHECKED. All four roots are simple and \(\operatorname{sign}g'=\operatorname{sign}\sin2\theta\) there. Since \(P'(z)=4izg'\) at roots, the sum of \(\sin(2\theta)/g'\) is \(2\sum (z^3-z^{-1})/P'(z)=4\) by interpolation of \(z^3\) and partial fractions of \(1/P\) at zero. Thus the area formula gives unit density. Integrate \(q=(c-1/c)/4\) over four quadrants, using \(c=\sqrt2\cos(\theta-\pi/4)\) on the first.

## Limits

The family has tangencies outside the interior. Boundary lines occur at finitely many angles. The constant caps this weighting method, not the integral piercing number. I did not replay the computer-assisted conic and polynomial primal certificate.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. Positive section inequalities with a pointwise Jacobian are absent.
- Keller's chessboard piercing problem (2026-12-26). CHECKED scope. Any improvement beyond the displayed constant must exploit additional constraints such as integrality. A new nonnegative cell weighting alone fails this test under the paper's discrete-to-continuous comparison.
