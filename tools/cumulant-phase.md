---
name: Relative phase control from finitely many cumulants
does: Locates individual zeros despite exponentially small amplitude using one even moment and an exponentiated formal series.
use_when: Taking a logarithm of a characteristic function would already assume the needed zero-free region.
kind: bound
field: Probability and Lee–Yang theory
status: proved
checked: Codex checked the two Taylor remainders, the derivative loss and phase inversion. The growing-order Ising estimates were not rebuilt.
source: https://doi.org/10.5281/zenodo.25646276 §3, pp. 7–8, proof of Theorem 1.1
found: 2026-12-27
---

## Statement

**PROVED** (finite-order argument). Let \(V\) be real with finite even moment of order \(N\ge2\). Put \(P(z)=\sum_{k=1}^N\kappa_k(V)z^k/k!\), with cumulants defined formally from the moments. If \(|e^{P(z)}|\le B\) on \(|z|=R\), then for \(|s|\le\eta R,\ 0<\eta<1\),
\[
|\mathbb E e^{isV}-e^{P(is)}|\le B\eta^N(1+1/(1-\eta)),
\]
and the error after one real derivative is at most
\[
(B/R)\eta^{N-1}\big[N+N/(1-\eta)+\eta/(1-\eta)^2\big].
\]
Thus if \(B\le e^{CN}\), \(R=\sqrt N\), a sufficiently small fixed \(\eta\) makes both errors \(O(e^{-2N})\).

## Why it works

**CHECKED** The coefficients of the exponential through \(N\) are the moments divided by factorials. Cauchy's estimate at \(N\) controls the absolute moment since \(N\) is even. Use the real oscillatory Taylor remainder through \(N-1\) and the derivative through \(N-2\), then sum the analytic tail and its derivative. No exponential moment of \(V\) is needed.

**PROVED** For the fair mixture of \(\pm(m+V/\sqrt M)\), set \(s=w/\sqrt M\). After dividing out \(e^{\Re P(is)}\) the remaining leading term is \(\cos(mw+\Im P(is))\). If \(\Re P\ge-N/3\), the derivative of the real part grows at most polynomially in \(N\), \(M\ge1\), and the phase derivative stays above a fixed positive constant, the normalized error and derivative tend exponentially to zero. Each complete phase interval \([j\pi+\pi/3,j\pi+2\pi/3]\) then contains exactly one simple zero, with none in the intervening gaps. For normalized phase \(w-a w^3/M^2+b w^5/M^4+\cdots\), the inverse through order five is \(u+a u^3/M^2+(3a^2-b)u^5/M^4\).

## Limits

**CHECKED** The disk bound and the lower modulus control are separate. The source aligns the torus sign with local phase signs before comparing many cumulants to their bulk values. A fixed-order central limit theorem cannot provide this accuracy.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. A two-phase approximation would first require two stable conditional laws and a growing-order cumulant bound. Zeros of a field generating function would still need a transfer argument to bound the box defect.
