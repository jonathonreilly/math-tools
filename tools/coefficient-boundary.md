---
name: Compressing a change of polynomial modulus
does: Confine the relative correction between two long coefficient computations to a short set of times after scalar convolution.
use_when: A cost comparison needs specialization at an exceptional point and continuity is unavailable.
kind: comparison
field: Polynomial matrix algorithms
status: proved
checked: CHECKED by Codex by deriving support on both sides of the conjugation and a shorter one-sided specialization proof. No implementation of the general modulus algorithm.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-tensor-savings-and-exact-Fourier-circuits-September-25-2026/main.pdf §6, coefficient boundaries, feedback and specialization, using §5.
found: 2026-12-26
---

## Statement

PROVED · Fix \(G\in\operatorname{Mat}_n(\mathbb C[z])\) with \(G(0)\) invertible. Put \(N=n^k,\ k\ge1,\ d=k\deg G,\ t>d\). Let \(A,W\) act on \(t\) coefficient vectors by multiplying by \(G_k=G^{\otimes k}\) modulo \(z^t,\ell(z)\), respectively. Assume \(\ell\) monic of degree \(t\), \(\ell(0)\ne0\), and \(W\) invertible. Choose \(G^{-1}=J/u\) with polynomial numerator, scalar denominator, \(u(0)\ne0\), and set \(e=k\deg J\). A scalar time change and its inverse, each costing \(O(Nt\log(2t))\) linear gates, conjugate \(A^{-1}W\) to identity off at most \(e+2d\) times. The active part costs \(O_G((k+1)^6N)\) gates with prechosen scalars for an adjugate choice of \(J,u\).

## Why it works

CHECKED · Let \(T=t-d\). The difference \(W-A\) ignores the first \(T\) input times because there is no overflow. It outputs \(\ell v\bmod z^t\) where \(v\) is minus the quotient in polynomial division and has degree \(<d\). Conjugate by multiplication by \(u^k/\ell\bmod z^T\) on the first \(T\) times and identity on the rest. The right inverse has no effect on the correction because its tail is untouched. The left factor reduces the prefix correction to \(J^{\otimes k}v\bmod z^T\). Only the first \(e+d\) times and the last \(d\) can matter. The identity part is unchanged.

Each spatial block of the correction is a scalar combination of \([z^i]J^{\otimes k}\) times \([z^j]G^{\otimes k}\) **in this order**, since quotient extraction is scalar. Each ordered product costs \(O_G((k+1)^2N)\) by interpolation from tensor evaluations. There are \(O_G((k+1)^2)\) products per time pair and as many time pairs. No bound on coefficient magnitudes enters.

PROVED · Under the hypothetical [price laws](tensor-prices.md), the [corner argument](state-cascade.md) prices an invertible linear circuit of size \(l\), width \(a\), by at most \(8l+2a\) using its rectangular shear. Thus \(|p(W)-p(A)|\le O_G(N(t\log(2t)+(k+1)^6))\). For the cell \(K,H\) of that argument, let \(G=\det(I-zD)H\). Use \(\ell=(z-s)^t\) when \(s\ne0,\ I-sD\) and \(H(s)\) invertible. Translation to the Taylor basis is a factorial-scaled convolution by the binomial theorem. Triangular superadditivity now puts \(tkn^{k-1}p(H(s))\) below the cascade cost plus these errors. With \(t\) a power of two between \((k+1)^8\) and \(2(k+1)^8\), division and passage to the limit give \(p(H(s))\le p(K)\). For \(s=0\) use the corner law.

## Limits

The full price system is refuted by the manuscript. The compression identity and gate bound do not require such a price. Arbitrary scalar preparation is outside the cost model.

CHECKED · A shorter conditional proof of the paper's specialization law needs only one direction. If rational \(X(z)\) is regular and invertible at zero and \(p(X(s))\le C\) with \(X(s)\) defined and invertible off a finite set, clear a scalar denominator nonzero at zero to form \(G\). Choose \(\ell=z^t-a^t\) with \(a\ne0\) avoiding those exceptions and denominator zeros on the full root orbit. Evaluation by scaled FFT gives \(p(W)\le tkn^{k-1}C+O(Nt\log t)\). Its first \(T\) block rows and columns already form the invertible truncated product modulo \(z^T\). The corner and triangular laws give \(Tkn^{k-1}p(X(0))\le p(W)\). Since \(d=O(k)\), the same limit gives \(p(X(0))\le C\). Translate for any regular invertible point. No continuity is used.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. An exact polynomial transfer surrogate would first need bounds on degree, inverse and tail uniform in the cutoff. Specializing a cost cannot justify an analytic limit of log partition functions.
