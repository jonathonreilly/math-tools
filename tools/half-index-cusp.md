---
name: Half-integer crossing correction to a cusp order
does: Bound the holomorphic order of a completed Appell sum including its sign-changing correction.
use_when: A modular transformation leaves two affine elliptic arguments whose fractional slopes differ by at least one half.
kind: bound
field: Mock modular forms
status: proved
checked: CHECKED by the reader, the crossed index, boundary coefficient and a strict counterexample.
source: https://arxiv.org/pdf/2612.40125 §4.1, Proposition 4.1, pp. 46–47
found: 2026-12-26
---

## Statement

**PROVED** Let $q=e^{2\pi i\tau}$, $\Im\tau>0$, $U=u\tau+v$, $W=w\tau+x$, with all slopes, offsets and $\alpha$ real and neither argument on the period lattice. Use Zwegers' normalization
\[
\mu=\frac{e^{\pi iU}}{\vartheta(W;\tau)}
\sum_{n\in\mathbb Z}\frac{(-1)^n q^{n(n+1)/2}e^{2\pi inW}}{1-q^ne^{2\pi iU}},\quad
\vartheta=\sum_{r\in\mathbb Z+1/2}q^{r^2/2}e^{2\pi ir(W+1/2)}.
\]
For $\widetilde\mu=\mu+iR(U-W;\tau)/2$ use the holomorphic correction of $R(a\tau+b)$ given by the sum of
$(\operatorname{sgn}r-\operatorname{sgn}(r+a))(-1)^{r-1/2}q^{-r^2/2-ra}e^{-2\pi irb}$ over half-integers, with sign zero at zero. Set $s=\{u\},t=\{w\},a=s-t,D=\lfloor u\rfloor-\lfloor w\rfloor$. The least holomorphic exponent of $q^\alpha\widetilde\mu$ is at least
\[
\alpha+D^2/2+Da+
\begin{cases}
\min(s+t,2-s-t)/2-1/8& |a|<1/2,\\
|a|/2-1/8& |a|\ge1/2 .
\end{cases}
\]

## Why it works

**CITED** Elliptic translation extracts $D^2/2+Da$ and the first branch bounds the ordinary $\mu$ at reduced slopes. **CHECKED** At $|a|\ge1/2$ exactly $r=-\operatorname{sgn}(a)/2$ crosses. Its sign difference has magnitude one at equality, two beyond. Its exponent beats or ties the ordinary bound by $\min(s,t,1-s,1-t)$. At $(s,t)=(1/12,2/3)$ it gives $1/6$ versus $1/4$, precluding cancellation by $\mu$.

## Limits

The exponent can be a lower bound only where cancellation is possible. Check for poles before reduction, and include cusp width when changing local parameter. I did not check the dissection tables.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No use seen. There is no corresponding modular transformation of the Wilson observable.
