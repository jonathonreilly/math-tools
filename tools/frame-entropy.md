---
name: Bounding variational entropy error by frame multiplicity
does: Bound the spurious free-energy gain of nonorthogonal trial labels by the logarithm of a frame bound.
use_when: Trial states are normalized separately after a common transformation that may fold or duplicate them.
kind: bound
field: Quantum statistical mechanics
status: proved
checked: CHECKED by hand, operator inequality, sharp duplicate example and fold integrability
source: https://arxiv.org/pdf/2612.35727v1 Theorem 1 and Appendices A–B, PDF pp. 4–5 and 12–13
found: 2026-12-26
---

## Statement

PROVED ([Thm 1 and A2–A4](https://arxiv.org/pdf/2612.35727v1#page=12)). Let \(T>0\), \(H\) be self-adjoint bounded below on the physical Hilbert space with \(Z=\operatorname{Tr} e^{-H/T}<\infty\). For orthonormal functions \(\phi_j\) on \(\mathbb R^d\) use a locally Lipschitz map \(f:\mathbb R^d\to\mathbb R^d\) with \(1\le\#f^{-1}(z)\le B<\infty\) almost everywhere. Normalize \(V\phi_j=|\det Df|^{1/2}\phi_j\circ f\) to \(u_j\) in the same physical sector. For probabilities \(p_j\) with finite entropy and mean form energy,
\[
 \sum_j p_j(\langle H\rangle_{u_j}+T\log p_j)\ \ge\ -T\log Z-T\log B.
\]
CHECKED the same holds for any unit vectors satisfying \(\sum_j |u_j\rangle\langle u_j|\le BI\).

## Why it works

CITED area formula gives \(\|\phi\|^2\le\|V\phi\|^2\le B\|\phi\|^2\). Individual normalization can only decrease the sum of outer products, initially bounded by \(VV^*\le BI\). CHECKED spectral Jensen gives \(\sum_j e^{-\langle H\rangle_j/T}\le\sum_j\langle u_j,e^{-H/T}u_j\rangle\le BZ\). Minimize over label probabilities. On a one-dimensional space with zero energy and \(B\) duplicate labels, the uniform distribution attains the loss for integer \(B\).

## Limits

The entropy used here is that of the labels. The bound says nothing about sample accuracy. CHECKED near a smooth simple zero of the determinant, with nonvanishing composed amplitude, the squared normal derivative grows as inverse distance, giving infinite kinetic energy. I did not check training or Monte Carlo. Missing image mass can also invalidate the normalization argument.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED open as a diagnostic for an overcomplete gauge-invariant cut. For a positive trace-class slab \(K\), two frame bounds \(AI\le S\le BI\) control the trace by \(B^{-1}\operatorname{Tr}(KS)\le\operatorname{Tr}K\le A^{-1}\operatorname{Tr}(KS)\). Kill a raw application if \(A=0\) on even one omitted channel or if \(\log(B/A)\) grows with the cut. The theorem alone gives only one side. CHECKED a specific lower frame bound in [five matching averages](matching-frame.md).
