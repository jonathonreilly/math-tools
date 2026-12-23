---
name: Degree loss from vanishing cyclic traces
does: Convert a finite list of zero trace moments into a low-degree polynomial for weighted products of matrix entries.
use_when: A matrix with simple spectrum marks vertices of closed walks whose products are accessible only through traces.
kind: rigidity
field: Matrix invariant theory
status: proved
checked: CHECKED here by hand, coefficient bound and the condition for division on coincidence planes
source: https://arxiv.org/pdf/2612.31952v1 Appendix A.2, Lemma A.2.3 and (A.2.2)–(A.2.4), pp. 350–351 (PDF 357–358)
found: 2026-12-22
---

## Statement

PROVED coefficient argument, stated in its general form. Let $X=\operatorname{diag}(x_1,\ldots,x_n)$ over $\mathbb R$ with distinct nodes, $P(t)=\prod(t-x_i)$, $p_i=P'(x_i)$ and $U_1,\ldots,U_h$ real $n$ by $n$ matrices, $h\ge1$. If $\operatorname{tr}(X^{b_1}U_1\cdots X^{b_h}U_h)=0$ for all nonnegative exponents of sum at most $M\ge0$, the interpolant of
\[
 (i_1,\dots,i_h)\longmapsto\prod_{j=1}^h p_{i_j}(U_j)_{i_j i_{j+1}},\quad i_{h+1}=i_1
\]
on the node grid, of individual degrees below $n$, has total degree at most $h(n-1)-M-1$. Negative degree forces zero. For $h=3$ with zero diagonals and the bound at most $n-1$, it is divisible by the three-variable Vandermonde product.

## Why it works

CHECKED write the interpolant as the sum over indices of products $(U_j)_{i_j i_{j+1}}P(t_j)/(t_j-x_{i_j})$. The coefficient at $t_j^{n-1-a_j}$ in each quotient is a polynomial of degree at most $a_j$ in the selected node, with coefficients independent of that index. The resulting product coefficient is a linear combination of the given trace moments when $\sum a_j\le M$. This deletes all top degrees at once. On identifying two variables in the triangle case the individual degree in the merged variable is still below $n$ by the total bound. The restricted polynomial vanishes on its entire grid so is identically zero, giving each linear factor.

## Limits

Repeated eigenvalues invalidate this interpolation. With a larger degree bound the coincidence-plane restriction may vanish just at nodes. Small trace errors are not exact zeros and division by the $p_i$ can be ill-conditioned. I did not verify the sharp odd-word cutoff classification.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. High multiplicity is precisely what simple-spectrum interpolation removes. Check degeneracy of the first nontrivial representation before considering a finite block.
- Short trace tests for unitary similarity (2026-12-22) — ARGUED try one distinguished Hermitian letter and insert powers between remaining words. The degree bound must beat the threshold after identifying nodes.
