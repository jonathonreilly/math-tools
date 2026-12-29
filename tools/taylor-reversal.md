---
name: Small-subspace expansion by Taylor reversal
does: Build nearly square maps whose images of any small subspace have fewer relations than its dimension.
use_when: An injectivity test must work simultaneously for every feasible pencil, including extension-field witnesses.
kind: construction
field: Algebraic complexity
status: proved
checked: CHECKED by Codex — derived the filtration inequality, dimension loss and strict padding threshold. No audit of list bit costs.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-Hitting-Lists-for-Noncommutative-Rational-Formulas-September-24-2026/Polynomial-Hitting-Lists-for-Noncommutative-Rational-Formulas-September-24-2026.pdf §2, small-subspace expansion and rectangular rank proposition
found: 2026-12-26
---

## Statement

**PROVED.** Let \(n,s\ge1\), \(w=n+1,\ B=2s+1,\ \Delta=2w^3 B\). Take \(M\) the least power of two strictly exceeding \(B\Delta\), \(N=M-\Delta\). Over \(F=\mathbb Q((t))\) let \(\mathcal P_d\) denote polynomials in \(z\) of degree below \(d\). For \(0\le i\le n\) define \(T_i:\mathcal P_N\to\mathcal P_M\) by
\[
 \sum_a c_a(z-i)^a\ \longmapsto\ \sum_a c_a t^a(z-i)^{M-1-a}.
\]
Every \(k\)-plane \(U\) with \(1\le k\le B\) satisfies \(\dim\sum T_iU>(w-1)k\).

If \(A_i\in\mathbb Q^{q\times q},\ 1\le q\le B\), and \(A_0\otimes I+\sum_{i=1}^n A_i\otimes X_i\) is invertible for some common positive matrix size over an extension of \(\mathbb Q\), then \(\sum_{i=0}^n A_i\otimes T_i\) is injective. Padding each \(T_i\) with zero columns gives rank \(qN>(q-1)M\).

## Why it works

**CHECKED.** Reduce each subspace using **all** vectors integral in \(t\). Dimension survives by pivoting at a coordinate of minimum valuation, normalizing it to one, and eliminating it recursively. Write \(a_{ij}, b_{ij}\) for increasing Taylor pivot orders at \(i\) of the reductions of \(U,W=\sum T_iU\), respectively, and \(\ell=\dim W\). Then
\[
 b_{i,\ell-j+1}\ge M-1-a_{ij}.
\]
Lift \(j\) independent vectors detected through order \(a_{ij}\). Every primitive vector in their span has a unit coefficient in that range. The minimum of valuation plus order is therefore attained only there. Reversal puts all leading output terms in the desired high orders, and their distinct powers cannot cancel. Reducing the whole image of this span gives \(j\) dimensions.

For an \(h\)-plane of polynomials of degree below \(d\), the sum of pivot orders at all \(w\) points is at most \(h(d-1)+w\binom h2\) by the Wronskian degree and its leading Vandermonde. Applying this twice, \(\ell\le(w-1)k\) would imply \(k\Delta\le w(\binom k2+\binom\ell2)\le w^3Bk/2\), impossible.

Write a nonzero kernel tuple of polynomials in a basis of its span with coefficient matrix \(P\) of rank \(k\). Rows of \([A_0P\ \cdots\ A_nP]\) are relations among the \(wk\) images, so its rank is below \(k\). All \(A_i\) would shrink the same subspace into a common smaller one, contradicting the witness after scalar extension to Laurent series over its field.

## Limits

The margin is \(M-q\Delta>0\). The padded matrix itself still has a kernel. Use the [division algebra deformation](block-rank-lift.md) to force full rank. Specializing \(t\) to zero before reducing subspaces destroys the argument.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** Injectivity permits arbitrarily small singular values. Multiplying all maps by a small common scalar leaves expansion unchanged.
- **ARGUED — Explicit lossless dimension expanders (2026-12-26), open for a fixed small field here.** Test reduction on a span containing \(1,z^p\) in characteristic \(p\). The ordinary derivative Wronskian already vanishes.
