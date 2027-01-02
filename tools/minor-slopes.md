---
name: Tropical slopes of a weighted Gram determinant
does: Recover a convex minor-order diagram and its subgradient graph with uniform errors.
use_when: Positive Gram blocks have known orders of maximal minors even where phases cancel in individual determinants.
kind: comparison
field: Tropical geometry and gauge theory
status: conditional
checked: Codex derived the finite matrix estimate and graph bound by hand. The monopole identification is announced only.
source: https://arxiv.org/pdf/2612.36619v1 §2.2 p. 5, Theorem A, §4 pp. 10–11
found: 2026-12-28
---

## Statement

CHECKED finite version of the paper's sketch. Let \(B=[B_1\cdots B_N]\) have \(k\) rows, finitely many columns and full row rank for all small \(h>0\). Group its maximal minors by column counts \(v\) from the blocks. Suppose the sum \(c_v(h)\) of squared moduli in each nonempty group satisfies
\[
 a e^{-\phi_v/h}\le c_v(h)\le b e^{-\phi_v/h}
\]
for a fixed set of \(M\) surviving groups, \(0<a\le b\), and all others vanish identically. Let \(F\) be the closed lower convex envelope of these heights, infinite outside their convex hull. Then
\[
 L_h(w)=h\log\det\sum_s e^{w_s/h}B_s B_s^*,\quad
 \|L_h-F^*\|_\infty\le\epsilon=h\max(|\log a|,|\log(Mb)|).
\]
The same error holds for the conjugates on their common domain. The graphs of \(\nabla L_h\) and \(\partial F^*\) have Euclidean Hausdorff distance at most \(2\sqrt{2\epsilon}\).

## Why it works

Cauchy–Binet gives a positive sum over minors. Compare to its largest exponential, and reverse inequalities under conjugation. CHECKED given \((x,p)\) on one graph, \(x\) minimizes the corresponding function plus \(\|z-x-p\|^2/2\). For the other function the minimum at \(y\) improves the value at \(x\) by at most \(2\epsilon\). Strong convexity gives \(\|y-x\|\le2\sqrt\epsilon\) and the other subgradient is \(x+p-y\). Reverse roles. No differentiability of the limiting diagram is required.

## Limits

The article defers complete proofs. ARGUED its metric-to-lattice comparison, component classification and converse jump criterion are outside this check. Squaring removes cancellation between minors only. The \(\log M\) cost matters if size grows.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED use mixed two-column minors as a rank diagnostic. A leading slope alone loses finite multiplicities. Duplicate a block exponentially many times in \(1/h\) to break uniformity. No pressure estimate follows from the monopole analogy.
