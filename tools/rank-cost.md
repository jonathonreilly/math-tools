---
name: Integrating rank deficits in a determinant expansion
does: Convert the dimension of inexpensive row terms at each threshold into an exponential determinant saving.
use_when: Many terms share low-dimensional approximants and an entrywise estimate discards their dependence.
kind: bound
field: Diophantine approximation
status: proved
checked: CHECKED here, abstract determinant estimate and per-block sum by hand
source: https://arxiv.org/pdf/2612.32603v1 §4 pp. 13–15, argument of Lemma 4.1
found: 2026-12-22
---

## Statement

PROVED principle in §4. CHECKED the following normed version. In a complex $n\times n$ matrix let row $i$ be $\sum_j v_{ij}$ with costs $c_{ij}\ge0$ and $A_i=\sum_j e^{c_{ij}}\|v_{ij}\|_2<\infty$. Let $r(x)$ be the dimension spanned by all terms of cost strictly below $x$. Then
\[
 |\det M|\le \left(\prod_i A_i\right)
 \exp\left(-\int_0^\infty(n-r(x))\,dx\right).
\]
For any designated block of $Lm$ rows, $L,m$ positive integers, suppose terms either cost at least $W>0$ or have an index $p\ge0$ of cost $\ge\rho p$ with $\rho>0$, and block terms of this second kind through integral index $P$ span at most $m+P$ dimensions. For integral indices the block guarantees a saving in the exponent of at least $\sum_{j=1}^{(L-1)m}\min(W,\rho j)$. Add such savings across disjoint row blocks, as an alternative to the global rank estimate.

## Why it works

CHECKED multilinearity selects one vector per row. Nonzero terms select independent vectors. At least $n-r(x)$ selected costs reach $x$ at every threshold. Integrate that count, use Hadamard on the weighted vectors and sum absolutely. Within a block the $i$th smallest selected index is at least $(i-m)_+$, and replacing any such row by an expensive term costs at least $W$.

In the source, rotate variables so the affine part of a logarithm depends on one coordinate. For fixed transverse monomial there are $L$ copies of the $m$ allowed longitudinal powers. A degree-$p$ Chebyshev factor raises the dimension bound only to $m+p$. Every positive Taylor degree in the logarithmic error costs at least $W$. The rank saving opposes height bounds at the other places.

## Limits

Many terms individually cheap in different spaces may jointly span everything. A lower bound requires independent nonsingularity and arithmetic input. I did not replay the product-formula constants or final computer search.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED for transfer eigenvalue weights $p_i$ normalized to sum one, $1-\sum p_i^2=2\sum_{i<j}p_ip_j$. The [pressure test](../coverage/2026-12-22.md) sums squared areas over **all** pairs. Its optimized cost lies within a factor 16 of this deficit. ARGUED reject any construction that presupposes the unknown vacuum or controls only selected minors. The [whole-slice cutoff](../work/2026-12-22/b00/slice-cutoff.md) controls the discarded trace. The low-cost decomposition inside the retained space is open.
- Simultaneous Pell equations (2026-12-22) — PROVED use in the source to bound the fourth entry before bounding individual recurrence indices.
