---
name: Leverage cap for the uniform D-optimal design
does: Improve the equal-weight log-determinant loss to d log(n/d) by controlling every row separately.
use_when: A trace bound for a spanning design loses a factor of dimension in its worst direction.
kind: bound
field: Convex optimization
status: proved
checked: Codex checked a direct determinant proof and a sharp example for indexed designs.
source: https://arxiv.org/abs/2612.40206 §§3–4 pp. 3–5, Theorem 3.2, and Appendix A p. 7
found: 2026-12-26
---

## Statement

PROVED. Given spanning $x_1,\ldots,x_n\in\mathbb R^d$ with $d\ge1$, let $M(u)=\sum u_i x_i x_i^T$ on probability weights, $g=\log\det M$ with singular value $-\infty$. For $u^0_i=1/n$,
\[
\max_i x_i^T M(u^0)^{-1} x_i\le n,\qquad \max g-g(u^0)\le d\log(n/d).
\]
For a spanning sublist of size $s$ the restricted starting loss is at most $d\log(s/d)$, to which one must add the difference of optimum values.

## Why it works

PROVED. The projection onto the column space of the matrix of rows $\sqrt{u_i}x_i^T$ has diagonal $u_i x_i^T M(u)^{-1}x_i\le1$. CHECKED. For any competing weights the relative matrix $M(u^0)^{-1/2}M(u)M(u^0)^{-1/2}$ therefore has trace at most $n$. Apply arithmetic–geometric mean to its $d$ eigenvalues. With one copy of each coordinate vector and $n-d$ zero rows, the uniform matrix is $I/n$ and the optimum $I/d$, attaining equality.

## Limits

The leverage identity itself is standard. The gain is in the initial bound and its reuse on restricted supports. A zero weight does not control its omitted row. I did not verify the CITED volume comparison used for the full selected-subset guarantee.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for controlling an extensive determinant by itself. At fixed oversampling $n/d>1$ the worst loss grows linearly in $d$. A paired cancellation estimate would still be needed and the argument does not see the gauge group.
