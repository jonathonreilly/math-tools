---
name: Annihilator and digit packing for positive moments
does: Lower-bound the number of generators of a multiplicative family by separating products on its moment tail.
use_when: Logarithms are positive moments except for finitely many large atoms and the products have bounded arithmetic height.
kind: counting
field: Analytic number theory
status: proved
checked: Codex rederived the finite packing inequality including the coefficient height
source: https://arxiv.org/abs/2612.34807 §2, pp. 3–4, (2.1)–(2.8)
found: 2026-12-22
---

## Statement

PROVED in the zeta case, CHECKED in the following form. Take integers \(2\le z<y\), positive \(u_j\) for \(1\le j\le y\), and \(\log u_j=\int t^j\,d\mu\) finite for a positive measure on \(\{k^{-2}:1\le k\le z\}\cup(0,z^{-2})\) with positive mass on the interval. Suppose \(u_j=\prod_{s=1}^m b_s^{e_{js}}\) with positive bases and integer exponents. Put \(E_s=\sum_j|e_{js}|\), \(H=z^2\prod_{k\le z}(1+k^2)\). Then
\[
 z^{2(y-z)}\le\prod_s(1+2HE_s).
\]
No independence of the bases is needed.

## Why it works

Form \(F=\prod_{k\le z}(1-k^2t)\sum_{j=1}^{y-z}d_jt^j\), \(0\le d_j<z^2\) integral. A first digit difference at \(j\) outweighs all later digits since \((z^2-1)t/(1-t)<1\). The prefactor kills exceptional atoms and stays positive on the tail. Hence \(\exp\int F\,d\mu\) takes distinct values. The coefficient bound follows by convolution with the absolute coefficient sum of the prefactor. Count possible exponent vectors.

For \(u_j=\zeta(2j)\), put mass \(1/a\) at each \(p^{-2a}\) for primes \(p\), integers \(a\ge1\). CITED Euler's formula and von Staudt–Clausen give a common denominator \(2(2y)!\prod_{p\le2y+1}p\) after removing \((2\pi)^{2j}\). Kummer makes the larger numerator primes irregular. Taking \(z=\lfloor\log y/(\log\log y)^2\rfloor\) keeps \(H=y^{o(1)}\) and AM–GM charges the average exponent budget per generator.

## Limits

Signed tail mass can cancel the ordering. A huge height budget makes the conclusion weak. I did not independently verify the cited arithmetic theorems.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no useful bounded arithmetic generators for Wilson traces. The conclusion counts generators and gives no spectral separation.
- ARGUED — Siegel's irregular-prime density conjecture, open as an application. Test whether many independent digit blocks can reuse a height budget. The present logarithmic scale falls far short of positive density.
