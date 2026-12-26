---
name: Bures comparison for a signed product integral
does: Recover a three-quarter power from a Cauchy moment problem using the smallest ordered particle.
use_when: A confluent Pfaffian observable has vanishing moments and oscillations obstruct termwise estimation.
kind: bound
field: Random matrices and lattice walks
status: proved
checked: Codex checked symmetrization, the inverse-moment powers and the monotone fractional change. The transfer interpolation was not independently derived.
source: 237.11 positive integral for the homogeneous moment https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-strip-crossing-mass-on-the-honeycomb-lattice-September-26-2026/build/sections/05_positive_integral.tex#L250-L313 · 237.11 smallest coordinate https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-strip-crossing-mass-on-the-honeycomb-lattice-September-26-2026/build/sections/06_hard_edge.tex#L1-L354
found: 2026-12-22
---

## Statement

**PROVED** Let \(0<y_1<\cdots<y_N<1\), \(N\ge1\), have probability density proportional to
\[
 \prod_i\omega(y_i)\prod_{i<j}K(y_i,y_j),\quad
 K(u,v)=(v-u)^2/(u+v),\quad
 \omega(x)=\tfrac12\sqrt{\sqrt{(1+x)/(2x)}-1}.
\]
Put \(G(x)=\mathbb E\prod_i(y_i-x)/(y_i+x)\). Then
\[
 \int_0^1(1-G(x))\omega(x)\,dx/x\asymp N^{3/4}.
\]
Also \(G=1-x\int_0^1 P(y)\omega(y)/(x+y)\,dy\) for a polynomial of degree below \(N\), with \(\int x^jG(x)\omega(x)\,dx=0\) on \((0,1)\) for \(0\le j<N\). These conditions determine \(G\).

## Why it works

**CHECKED** Partial fractions cancel one Vandermonde and the denominators involving the selected coordinate. Adjoin \(x\) as one more particle. Symmetrization leaves the divided difference of \(z^j\) at \(N+1\) nodes, zero for \(j<N\). For uniqueness the moment matrix integrates \(x^i y^j x/(x+y)\) against both weights. Its determinant has a strictly positive ordered integral by two Vandermondes and the Cauchy determinant.

Pointwise the deficit of the product is at most \(2\min(1,x\sum y_i^{-1})\) and at least \(1/2\) on \([y_1/3,y_1/2]\). Thus the integral is between constants times \(\mathbb E y_1^{-1/4}\) and \(\mathbb E(\sum y_i^{-1})^{1/4}\).

**PROVED** Use the same \(K\) on \(0<r_1<\cdots<r_n\) with weight \(r^{a-1}e^{-r}\), fixed \(a>0\). The ordered normalizer by Schur and de Bruijn is
\[
 Z_n(a)=\prod_{i=0}^{n-1}\Gamma(a+i)\prod_{0\le i<j<n}\frac{j-i}{2a+i+j}.
\]
Bounding interactions of the first \(k\) particles below \(h\) with each larger one by that larger coordinate gives
\[
 \Pr(r_k<h)\le\frac{h^{D_k}Z_{n-k}(a+k)}{a^k k! Z_n(a)}
 \le(C_a hn^2/k^3)^{D_k},\quad D_k=ak+k(k-1)/2 .
\]
At \(a=1/2\) use power \(1/4\) for \(k=1\) and power one thereafter. At \(a=2\), \(\mathbb E\sum 1/r_i=O(n^2)\). Peeling off the minimum at \(a=1\) costs \(Z_{n-1}(2)/Z_n(1)=n(n+1)/2\), with product correction at least \(1-3s\sum 1/r_i\) at minimum \(s\). This gives positive probability at scale \(n^{-2}\).

**CHECKED** Association follows from \(\partial_u\partial_v\log K>0\) and conditioning on the maximum. For the upper bound condition \(y_N<1/2\), then compare with \(r/(bN)\), \(a=1/2\), same truncation and large fixed \(b\). The target likelihood increases and the reference truncation retains fixed mass by the gamma tail. For the lower bound write \(y=2z/(1+z)\). Against \(r/(bN)\), \(a=1,\ b<1/2\) positive, the ratio on \(z_N<1\) has decreasing single factors \(\omega(y)(1+z)^{-N-1} e^{bNz}\) and decreasing pair factors \((1+2uv/(u+v))^{-1}\). Truncation itself also lowers coordinates. Both comparisons give the scale \(N^{1/4}N^{1/2}\).

## Limits

The full first inverse moment can diverge. Splitting off the smallest particle before Jensen matters. To recover a decreasing crossing mass \(B_N\) one further needs \(m_{N+1}-m_N\asymp B_N\) with \(m_N\) proportional to this integral. Compare \(m_{LN}-m_N\) for a sufficiently large fixed integer \(L\), not neighboring asymptotic errors.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. A signed character quotient would have to give the same positive ordered pair structure or another verifiable monotone comparison. Positivity of the partition function alone gives neither.
