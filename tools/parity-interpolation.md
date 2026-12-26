---
name: Symmetric interpolation on an opposite-shift slice
does: Recovers three simultaneous shifts modulo a prime cube from three scalar values and one parity identity.
use_when: A terminating series acquires reflection parity when two parameters shift in opposite directions.
kind: algebraic
field: Hypergeometric congruences
status: proved
checked: Codex — checked coefficient transfer, both systems and the terminating tail
source: https://hexagonmath.org/2612.08330v1 §§2 and 4, symmetric interpolation and Theorem 2
found: 2026-12-26
---

## Statement

PROVED, interpolation step. For a prime \(p\ge5\) put \(d=p/2\). Let \(F\in\mathbb Z_p[X,Y,Z]\) be symmetric, with \(F(-d,d,Z)\) even or odd in \(Z\). Write \(T=F(0,0,0), K=F(-d,d,0), U=F(-d,-d,-d)\). For \(x,y,z\in\mathbb Z_p\) put \(l=x+y+z,\ q=x^2+y^2+z^2,\ r=xy+yz+zx\). Modulo \(p^3\),
\[
 F(dx,dy,dz)=
 \begin{cases}
 T+Aq+Br &\text{even},\\
 T+\frac{4T-U}{3}l+Tr &\text{odd},
 \end{cases}
\quad A=(K-T)/3+(U-T)/9,\quad B=2A-(K-T).
\]
In the odd case \(K=0\) automatically. The value \(U\) vanishes for the particular series below by alternating cancellation.

## Why it works

CHECKED. Only \(1,l,q,r\) survive. Opposite shifts are even in the shift magnitude, so every \(Z\)-coefficient on that slice agrees with its unshifted counterpart modulo \(p^2\). This kills the scaled linear term in the even case or the pure square in the odd case. Evaluate at \((-1,1,0)\) and \((-1,-1,-1)\) to solve. In the odd case \(K=0\) forces the coefficient of \(r\) to equal \(T\) modulo \(p^3\). If \(a\) multiplies \(l\), then \(U\equiv T-3a+3T\).

PROVED application. With \(h=(p-1)/2\) and rising factorials take
\[
 F(X,Y,Z)=\sum_{j=0}^h\frac{(1/2+X)_j(1/2+Y)_j(1/2+Z)_j}{(j!)^3}.
\]
On the opposite slice this is the mean of the Legendre polynomial \(P_h(1-2t)\) under the beta law with parameters \(1/2+Z,1/2-Z\) for real \(|Z|<1/2\). Reflection gives parity \((-1)^h\) polynomially. When \(h\) is odd the alternating cubic binomial sum \(U\) cancels in pairs. Extending to \(p-1\) at the scaled arguments adds three factors divisible by \(p\) per new term.

PROVED using CITED scalar inputs. Set \(N=\binom{h}{\lfloor p/4\rfloor}\), \(e=p^2 E_{p-3}\) with \(\operatorname{sech} t=\sum E_j t^j/j!\). Then the series at the scaled arguments is congruent modulo \(p^3\) to
\[
 \begin{cases}
 (N^2/4^h)\left[1+e(2q+r-3)/6\right]& p\equiv1\pmod4,\\
 -(p^2/N^2)(1+4l/3+r)& p\equiv3\pmod4.
 \end{cases}
\]

CHECKED by [finite enumeration](../work/2026-12-26/b02/examples.py). Direct modular multiplication through \(p-1\) agrees with the formula on every \(0\le x,y,z<p\) for the nine primes \(5\le p\le31\). This covers 82,115 evaluations, only a finite test of the scalar inputs. See the log.

## Limits

The scalar base values still require evaluation. I did not verify the CITED local gamma and supercongruence inputs.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Small shifts only truncate the analytic expansion if the remainder has a uniform bound. The divisibility argument has no such real counterpart.
