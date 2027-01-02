---
name: Splitting a multiplicative convolution of two plus distributions
does: Reduce the product pushforward of two logarithmic endpoint distributions to ordinary single-endpoint integrals.
use_when: Two singular variables enter only through their product and both endpoint subtractions matter.
kind: algebraic
field: Perturbative field theory
status: proved
checked: CHECKED by hand, symmetric subtraction and two moments for zero log powers
source: https://arxiv.org/pdf/2612.35700v1 Appendix A, Eqs. A5–A14 and Table I, PDF pp. 21–22
found: 2026-12-26
---

## Statement

PROVED ([Appendix A](https://arxiv.org/pdf/2612.35700v1#page=21)). Put \(h_j(x)=\log^j(1-x)/(1-x)\) for integers \(j\ge0\), and \(D_j=[h_j]_+\) acting by integrating against \(f(x)-f(1)\). For \(g\in C^2[0,1]\),
\[
 (D_m\otimes D_n)(g(xz))=\int_0^1 (g(t)-g(1))\{K_{mn}(t)+K_{nm}(t)\}\,dt ,
\]
where for \(0<t<1\), \(a=\sqrt t,\ F(x)=\log^n(1-t/x)/(x-t)\),
\[
 K_{mn}(t)=\int_a^1 h_m(x)(F(x)-F(1))\,dx+
 F(1)\frac{\log^{m+1}(1-a)}{m+1}.
\]

## Why it works

Split the square along the diagonal. At fixed product the larger variable ranges from \(\sqrt t\) to one. Only that variable now needs the subtraction. CHECKED independently by integrating the first oriented term back with \(t=xz\). Its unsubtracted term has \(z\le x\) and its endpoint subtraction covers the full interval in \(z\), giving the subtraction with \(g(z)-g(1)\). Adding the transpose gives the double difference \(g(xz)-g(x)-g(z)+g(1)\). One can cut off the larger variable at \(1-\epsilon\) first. Missing strips after pairing have integrals tending to zero by endpoint Lipschitz bounds times powers of logs. For \(m=n=0\) the sum is \((2\log(1-t)-\log t)/(1-t)\). Testing \(1,t\) gives \(0,1\), as does the tensor product.

## Limits

The outside subtraction is essential. Converting to a sum of ordinary functions and plus terms introduces a delta coefficient. I did not check the full polylogarithmic table or phenomenological inputs.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. A product of two scalar endpoint distributions is absent from the Wilson trace comparison.
