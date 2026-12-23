---
name: A spectral strip for a derivative perturbation
does: Confine the zeros of a perturbed even polynomial and certify a uniform relative margin on a vertical line.
use_when: A matrix determinant reduces to a polynomial plus its derivative with separated imaginary zeros.
kind: bound
field: Spectral theory of threshold-linear networks
status: proved
checked: CHECKED here by hand, pole sum, conjugate pairing and both constants
source: https://arxiv.org/pdf/2612.31900v1 Proposition 2.1, Lemma 3.4 on pp. 9–10, application Lemma 3.7
found: 2026-12-22
---

## Statement

PROVED. For $k\ge3$, let $0=\omega_0<\omega_1<\dots<\omega_k$, $\Delta=\min_{1\le j\le k}(\omega_j-\omega_{j-1})>2$. Put $E(z)=\prod_{j=1}^k(z^2+\omega_j^2)$ and $P=E+E'/(2k)$. The zeros obey the first inequality below. The second holds everywhere on the indicated line.
\[
 -1/(2k-1)<\Re z<0,\qquad
 |P(z)|\ge |E(z)|/6\ \text{on }\Re z=-1/(k+1)
\]

## Why it works

CHECKED simple roots prevent common zeros. At $z=-u+iv$, $\Re(P/E)=1-S/(2k)$ with $S=\sum_{j,\pm}u/(u^2+(v\pm\omega_j)^2)$. A zero requires $u>0$. Reflect to $v\ge0$. Charge the nearest positive pole $1/u$, the $r$th remaining one on each side distance at least $(r-1/2)\Delta$, and negative poles at least $r\Delta$. Hence $S\le1/u+12u/\Delta^2$ using the two inverse-square sums bounded by 5 and 2.

No real root is possible since at $v=0$ each term is at most $1/(2\omega_j)$. Vieta gives $\sum u=1$ counting multiplicities, so conjugate pairing gives $u<1/2$. Then $2k<1/u+3u$ first gives $u<1/3$, then $u<1/(2k-1)$. On the test line $S<k+2$, giving the margin. The source uses this reserve to absorb a finite clone correction via a rank-one determinant identity.

## Limits

The distance from zero is part of the spacing hypothesis. The strip shrinks with $k$. A relative polynomial bound gives no general operator norm estimate for a nonnormal matrix. I did not audit the coefficient rounding or final network size bounds.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. No separated imaginary poles or derivative representation for the Wilson transfer determinant were established. The shrinking strip alone fails the physical-scale test.
- Optimal growth of the non-clique stability threshold (2026-12-22) — ARGUED test the margin after compressing the frequency ladder, before rounding graph weights.
