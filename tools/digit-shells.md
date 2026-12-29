---
name: Disjoint shells for shifted digit tests
does: Derives a mean-square law for digit frequencies from polynomial Fourier decay on a p-adic cube.
use_when: A digit shift has carries but its Fourier support occupies a narrow band of conductors.
kind: decay-and-gaps
field: Harmonic analysis
status: proved
checked: CHECKED by Codex for the coefficient formula, norm sum and separated-shell variance.
source: https://hexagonmath.org/2612.07641v1 §6, Lemma 6.1 and Theorem 1.6, pp. 27–28
found: 2026-12-28
---

## Statement

**PROVED** in the coordinatewise case. Let a probability \(\mu\) on \(\mathbb Z_p^d\) satisfy \(|\widehat\mu(\xi)|\le C\|\xi\|_p^{-\delta}\) for nontrivial dual characters \(\xi\in(\mathbb Q_p/\mathbb Z_p)^d,\ \delta>0\), in the maximum norm with the standard conductor. Let \(T\) delete the lowest digit in each coordinate. For a function \(g\) on \((\mathbb Z/p^L)^d\), \(L\ge1\), of uniform mean zero,
\[
\int\Big|N^{-1}\sum_{n=0}^{N-1}g(T^n x\bmod p^L)\Big|^2\,d\mu=O_{p,d,g,L,C,\delta}(1/N).
\]
All finite joint blocks therefore have uniform frequencies almost surely.

## Why it works

**CHECKED.** In one coordinate write \(x=r+p^ny\). The normalized coefficient of \(g(T^nx)\) at numerator \(a\) modulo \(p^{n+L}\) equals
\(\widehat g(a\bmod p^L)\,p^{-n}\sum_{r<p^n}\exp(-2\pi i ra/p^{n+L})\).
For each nonzero residue mod \(p^L\), the absolute sum of the second factor over its lifts is at most \(3+n\log p\) by bounding the endpoints by one and the interior by reciprocal distance to the nearer end divided by two. For zero residue only one lift survives. Multiply the kernels over coordinates. The Fourier norm is at most \((3+n\log p)^d\|\widehat g\|_1\) and support lies in \([p^{n+1},p^{n+L}]\) in norm. For \(m\ge n+L\) every frequency difference has the larger norm. Exponential decay in \(m\) outweighs both polynomial norm factors and summation. The remaining \(O(LN)\) pairs use the sup norm. Sum the variance along squares and fill gaps by boundedness.

## Limits

**CHECKED.** Constants depend on block length. This is not a uniform discrepancy bound. Extension-field digit systems need a separate coordinate argument. The paper's Lean checks were not replayed.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct use. Peter–Weyl products can return low modes and the needed Fourier decay is itself missing.
- **Normality on thin sets, ARGUED.** Test for any unbounded ray with Fourier coefficient one before applying the criterion.
