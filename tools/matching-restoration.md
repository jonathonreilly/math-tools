---
name: Restoring disjoint comparison factors below half degree
does: Preserve a nonzero squarefree coefficient as missing differences of incidence sums are reinserted.
use_when: A product of linear comparisons is easier to handle after removing a matching of constraints.
kind: local-to-global
field: Extremal combinatorics
status: proved
checked: CHECKED by hand the slice injection and contamination per unused set.
source: https://arxiv.org/pdf/2612.36785v1 §3.1 p. 9 Lemma 3.1
found: 2026-12-29
---

## Statement

PROVED for projective lines. CHECKED extension. Let $A=\mathbb R[x_p:p\in S]/(x_p^2:p\in S)$ for finite $S$. Let $2k$ distinct sets $L_i\subseteq S$ meet pairwise in at most one point, paired by a matching. Write $y_i=\sum_{p\in L_i}x_p$. Suppose a homogeneous $F\in A$ has a surviving monomial $x_T$ with
$$|T\cap L_i|\le |L_i|/2-2k-2$$
for all these sets. Then $F\prod_{(i,j)}(y_i-y_j)\ne0$ in $A$.

## Why it works

CHECKED. For one pair let $\Omega=L_i\triangle L_j$, $n=|\Omega|$. Freeze the outside monomial at the current witness. Inside, its coefficient polynomial is nonzero homogeneous of degree $e=|T_{\rm current}\cap\Omega|$. Multiplication by the difference acts only there. Sign changes turn it into multiplication $U$ by the sum. With squarefree monomials orthonormal, $U^*U-UU^*=(n-2e)I$ by counting additions and deletions. Thus $U$ is injective below half. A new witness has the identical outside. Every later set meets $\Omega$ at most twice so after $j$ restorations its load has risen by at most $2j$. For $j<k$ the next pair's total load is strictly below $n/2$ since at most two incidences cancel.

## Limits

CHECKED. A witness may move throughout the active slice. Greedily multiplying one monomial can overlook cancellation. At degree one on two points $(x+y)(x-y)=0$ in the quotient. No check of the global six-color threshold.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no use seen. Wilson factors do not square to zero.
- Line-profile coloring of projective planes (2026-12-29) — ARGUED untested for five colors. Count collisions before splitting the last class. If their number exceeds available points the squarefree strategy cannot work as stated.
