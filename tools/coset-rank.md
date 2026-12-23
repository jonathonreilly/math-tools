---
name: Coset blocks for a two-error rank bound
does: Gives a one-copy rank lower bound for a dyadic matrix under simultaneous congruence and Frobenius errors.
use_when: A subgroup indicator is flattened across a cut and a modular term can have large norm.
kind: bound
field: Tensor geometry
status: proved
checked: Codex checked disjoint minor indexing, divisibility and the determinant upper bound
source: https://hexagonmath.org/2612.05863v1 §4, Theorem 4.1(2), pp. 14–15
found: 2026-12-22
---

## Statement

PROVED · Let \(F\) be the zero-one matrix of a subgroup \(C\le A\times B\) of finite abelian groups or its translate. Set \(r=|\pi_A C||\pi_B C|/|C|\). Suppose
\(F=Z+G+E\), \(Z_{ij}\in2^{-b}\mathbb Z,\ G_{ij}\in2^Q\mathbb Z\) for integers \(b\ge0,\ Q\ge1\), and \(\|E\|_F\le\epsilon\|F\|_F,\ 0\le\epsilon<1\). Over the reals,
\[
 \operatorname{rank}Z\ge(1-\epsilon^2)r
 \frac{Q-\log_2(1+\epsilon/\sqrt{1-\epsilon^2})}{Q+b}.
\]

## Why it works

CITED · The coset decomposition is standard. CHECKED · Nonzero row supports are cosets of the same kernel. Permuting yields \(I_r\otimes{\bf1}_{u\times v}\) after trimming. Fixing one internal row and column index across all blocks gives \(uv\) entry-disjoint **whole** identity submatrices, including their off-diagonal zeros. One has error squared at most \(\epsilon^2 r\). There \(B_0=I-E_0\) has rank \(r_0\ge(1-\epsilon^2)r\) by testing on its kernel.

For a nonzero order-\(r_0\) minor, at most \(d=\operatorname{rank}Z\) rows from \(Z\) can contribute in a multilinear expansion. Its modulus is at least \(2^{Q(r_0-d)-bd}\) by a common dyadic divisor. The restricted identity has Frobenius norm at most \(\sqrt{r_0}\), so the upper bound by singular-value means is \((1+\epsilon\sqrt{r/r_0})^{r_0}\). Compare logs, using triviality for a negative numerator.

## Limits

This needs arithmetic precision and equal block sizes. I did not verify the separate asymptotic wire-cost framework or the surface application.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct use seen. A Wilson kernel is continuous and the dyadic minor floor disappears in the fine-precision limit.
