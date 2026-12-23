---
name: Testing a projection with a product of two columns
does: Bounds the average compressed diagonal energy of a product of columns using the fourth powers of projection entries.
use_when: A flat projection is tested against correlations that select a partial matching after seeing the columns.
kind: bound
field: Spectral combinatorics
status: proved
checked: Reader derived the finite average identity directly by expanding entries. The source uses spectral truncation for a generic pair. No verification of the wider conditional theorem.
source: Multiplicity proposition, steps 1–3 https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000182-polynomial-factoring-under-grh/tex/mixing.tex#L112-L148
found: 2026-12-22
---

## Statement

PROVED · The paper compresses a diagonal test \(F\) by a real orthogonal projection \(E\) using \(\|EFE\|_{\rm HS}^2=f^\top(E\circ E)f\) for \(F=\operatorname{diag}(f)\), where \(\circ\) denotes pointwise multiplication. It bounds an exceptional eigenspace of the off-diagonal part of \(E\circ E\) and controls its overlap with a generic column pair.

CHECKED · Here is a direct finite average version. Suppose \(E\) is \(N\times N\) of rank \(1\le M<N\), with constant diagonal \(a=M/N\). Put \(g=(E-aI)/\sqrt{a(1-a)}\), and \(f_i=g_{iu}g_{iv}\) for independent uniform column indices \(u,v\) including repeats. Then
\[
\mathbb E\|EFE\|_{\rm HS}^2=
\frac{M^2}{N}+
\frac{(1-2a)^2}{N^2 a^2(1-a)^2}\sum_{i\ne j}E_{ij}^4
\le \frac{M^2}{N}+(1-2a)^2\max_{i\ne j}|g_{ij}|^2 .
\]

## Why it works

CHECKED · The trace identity follows by \(E^2=E\). Independence gives \(\mathbb E f_i f_j=((g^2)_{ij}/N)^2\). Expand \(g^2=((1-2a)E+a^2 I)/(a(1-a))\). Its diagonal is \(N\), and \(\sum_{i\ne j}E_{ij}^2=Na(1-a)\). This gives both the equality and the bound. For any partial permutation matrix \(S\), even selected after the columns, \(|\langle EFE,S\rangle|\le\sqrt M\|EFE\|_{\rm HS}\) by moving the projections onto \(S\).

## Limits

CHECKED · Sampling a pair from an event of probability \(\theta\) may lose \(1/\theta\) on the mean square. An adversarial pair is not covered. A nonconstant diagonal changes the normalization. The linear algebra uses no number-theoretic hypothesis.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Test a finite-rank transfer projection in a basis indexed by symmetry-related configurations. Check equal diagonal and the scaled fourth-power sum first. A few concentrated columns or a lack of transitivity can destroy the estimate. Average energy alone gives no bound on the largest return.
