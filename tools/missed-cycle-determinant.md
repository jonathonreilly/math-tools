---
name: An averaged-row determinant for cycles missing a root set
does: Turn within-color swap invariance and a resistance bound into exponential tails for missed labels.
use_when: A permutation is exchangeable only inside color classes and cycles must encounter a sampled subset.
kind: counting
field: Probability on permutations
status: proved
checked: CHECKED by Codex · checked row cancellation, the singular update and the truncated exponential inequality
source: https://hexagonmath.org/2612.09600v1 · Determinantal Root-Hitting Bounds, averaged-row determinant proposition
found: 2026-12-29
---

## Statement

PROVED (paper outline). Partition a finite set into roots and nonroots \(S\), colored by \(c\) on \(S\). A permutation law is invariant under right composition by any within-color transposition of nonroots. Write \(M\) for the union of cycles avoiding roots. For \(K\subseteq S\), \(D=S\setminus K,\ D_v=D\cap c^{-1}(v)\), form \(A(q)\) from the identity by subtracting from each row \(i\in D_v\) the row \(q_v\sum_{j\in D_v}e_{\pi(j)}^T/|D_v|\). Then
\[
 \Pr(M=K)=E[1_{\pi K=K}\det A(1)],\quad\det A(1)\ge0.
\]
Fix colors \(J,\ r>0,\ C\ge0\). For every supported permutation and invariant \(K\) having fewer than \(r\) entries of each target color, suppose all target \(D_v\) are nonempty and every \(u_i=1_D(i)y_{c(i)}\) (zero outside \(D\)) satisfies
\[
 |D_v|y_v^2\le C\sum_i(u_i-u_{\pi(i)})^2,\quad v\in J.
\]
Then \(\Pr(\exists v\in J:|M\cap c^{-1}(v)|\ge r)\le |J|(1+1/(4C+1))^{-r}\).

## Why it works

CHECKED. Before averaging, \(\det(I-1_D P_\pi)\) tests that no cycle remains in \(D\). Average inside each color of \(D\). Two selected rows of one color cancel by swapping their images, one row averages, giving the determinant and nonnegativity orbit by orbit.

For \(0\le q\le1,\ q_v=1\), replacing \(q_v\) by \(a\) multiplies the determinant by \(a+(1-a)s,\ 0\le s\le4C\). In the invertible case \(u=A(q)^{-1}1_{D_v}\) is color constant and \(s=y_v\) by rank-one update. The energy is at most \(4u^TA(q)u\) by weighted Cauchy, hence \(y_v^2\le4Cy_v\). In the singular case every null vector has zero target coordinate and survives.

Use \(b=\log(1+1/(4C+1))\), \(f(n)=(1-e^{b(n-r)})_+\) and \(F(K)=\prod_{v\in J} f(|K\cap c^{-1}(v)|)\). Sum over invariant \(K\) with the determinant expansion weighted by \(F(K\cup T)\) for selected rows \(T\). Grouping by union cancels every nonempty collection of cycles, leaving \(F(\varnothing)\). Averaging instead gives \(F(K)\det A(q)\) with target \(q_v=f(n+1)/f(n)\) and others one. Discard zero factors. Since \(f(n+1)+4C(f(n)-f(n+1))\le1\), this is bounded by \(\det A(1)\). Sum and use \(1-F(\varnothing)\le |J|e^{-br}\).

## Limits

The energy hypothesis must survive removal of every indicated invariant subset. I did not verify the three-dimensional resistance input.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct use for the Wilson trace without a positive permutation law with exact conditional symmetries. Test a within-color swap before attempting a resistance bound.
