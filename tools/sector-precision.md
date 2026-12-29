---
name: Mellin anti-concentration from a sector bound
does: Bound relative timing precision without a lower bound on decay rates.
use_when: The waiting density has a matrix exponential representation with controlled numerical range.
kind: concentration
field: Quantum clocks
status: proved
checked: CHECKED by Codex on the cutoff and cosine argument. The detector-specific metric estimates were not replayed.
source: https://hexagonmath.org/2612.07507v1 — Proof of uniform bound, sector-to-precision lemma · [TeX 13](../work/13.txt) lines 413, 486
found: 2026-12-27
---

## Statement

PROVED. Let \(A\) be a finite matrix acting on \(d\times d\) matrices in Hilbert–Schmidt geometry. Suppose \(p(t)=\langle I,Ae^{-tA}\rho\rangle\) is a probability density for \(T>0\), \(\rho\) a density matrix. Suppose \(G>0\) has condition number \(\le3\), and the numerical range of \(G^{1/2}AG^{-1/2}\) excludes zero and lies in \(|\arg z|\le\pi/2-\delta,\ 0<\delta\le1/2\). Write \(M=\sqrt{d\operatorname{Tr}\rho^2}\). Then
\[
\frac{(\mathbb ET)^2}{\operatorname{Var}T}\le288\delta^{-2}\log^2(26M/\delta),\qquad
\|p_{\log T}\|_\infty\le\frac{2\log(26M/\delta)+1}{\pi\delta}.
\]

## Why it works

The matrix gamma integral gives \(\mathbb E T^{is}=\Gamma(1+is)\langle I,A^{-is}\rho\rangle\). CITED Crouzeix–Palencia bounds the power in the changed metric by \((1+\sqrt2)e^{(\pi/2-\delta)|s|}\). The gamma modulus leaves \(13M\sqrt{|s|}e^{-\delta|s|}\) for \(|s|\ge1\).

CHECKED. At \(s_0=2\log(26M/\delta)/\delta\) this is at most \(1/2\). For \(Y=T/\mathbb ET\) on \(|Y-1|\le1/(4s_0)\), cosine of \(s_0\log Y\) is at least \(17/18\). Chebyshev on the complement yields \(1/2\ge17/18-32s_0^2\operatorname{Var}Y\). Fourier inversion integrates the tail bounded by \(e^{-\delta(s-s_0)/2}/2\) on the positive side.

## Limits

Sector control of eigenvalues alone is inadequate for nonnormal matrices. The source builds a metric using the inverse fast dissipative block. A signed response need not be a density.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED, failed as a gap diagnostic. Rescaling \(A\) by any positive scalar preserves this bound while sending its spectral bottom to zero.
