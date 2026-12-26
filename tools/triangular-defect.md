---
name: Recover the spectrum from a triangular defect
does: Turn a singular-value bound on the failure of isometry into a compact off-diagonal part and an exact spectrum.
use_when: An ordered total family gives invariant finite prefixes and the operator has a bounded inverse.
kind: rigidity
field: Operator theory
status: proved
checked: Codex derived the abstract triangular version, checked the dyad approximation and replaced the quotient injectivity step by coordinate induction.
source: https://arxiv.org/pdf/2612.41112v1 §§2–2.1, Proposition 2.1, Lemma 2.2 and sufficiency in Theorem 1.3, pp. 5–7
found: 2026-12-26
---

## Statement

CHECKED abstract form. Let $R$ be bounded and invertible on a complex Hilbert space with orthonormal basis indexed by positive integers, upper triangular in that order, diagonal $d_j$. Suppose $X_0=I-R^*R$ is compact and $\|X_0\|_\omega=\sum_{j\ge1}s_j(X_0)/j<\infty$, with singular values decreasing. Then $R-\operatorname{diag}(d_j)$ is compact with norm at most $C\|R^{-1}\|\|X_0\|_\omega$ for an absolute $C$. Its consequence for $R$ is
\[
 \sigma(R)=\overline{\{d_j:j\ge1\}},\qquad
 \sigma_{\rm ess}(R)=\bigcap_{k\ge1}\overline{\{d_j:j\ge k\}}
\]
for Fredholm essential spectrum.

PROVED application. Let a nonzero Hilbert space of holomorphic functions on the disk have bounded evaluations, be invariant under multiplication $M$ by $z$ and admit division by $z-a$ whenever a function vanishes at $a$ in the disk. Require $I-MM^*$ in the above ideal. For the full zero multiset $A$ of a nonzero member $f_0$, compress $M$ to the orthogonal complement of functions vanishing to the indicated orders. Its spectrum is $\overline A$, its essential spectrum $\overline A\cap\mathbb T$. No contractivity assumption.

## Why it works

CHECKED. Each finite prefix maps onto itself by injectivity, so $R^{-1}$ is upper triangular. Then
\[
 R-R^{-*}=-R^{-*}X_0 .
\]
Taking strict upper parts removes the inverse term. The right side is in the Macaev ideal by the singular-value inequality for multiplying by a bounded operator.

CITED classical triangular bound, reproved in Lemma 2.2. For a unit dyad $yx^*$ give coordinate $i$ mass $|x_i|^2+|y_i|^2$. Greedily take maximal consecutive blocks of mass at most $1/k$, isolating larger atoms. Adjacent blocks together exceed $1/k$, hence there are at most $4k+1$ blocks. In the strict upper part deleting all diagonal blocks leaves rank at most $4k+1$ by the one-dimensional range in each block row. The deleted operator has norm at most $1/(2k)$ by the block Hilbert–Schmidt bounds $\|x_J\|\|y_J\|$ and vanishes on singletons. Thus the truncated dyad has $s_j\le C/j$. Pair with a matrix by the trace inequality to bound its strict upper part by $C\|\cdot\|_\omega$. Pass from finite sections to operators, then approximate in this ideal by cutting the singular expansion. Truncations of finite-rank operators are Hilbert–Schmidt, giving compactness.

CHECKED. The essential spectrum follows by compact perturbation of the diagonal. Each diagonal value occurs on some invariant prefix. Off their closure $R-\lambda$ has Fredholm index zero, and its adjoint has zero kernel by induction in the lower triangular rows with nonzero diagonal. Hence it is invertible.

PROVED. For the compression take its adjoint as $R$. Evaluation vectors for derivatives of orders below the multiplicities form total Jordan chains by the product rule and the definition of the subspace. Gram–Schmidt gives diagonal $\bar a$ with multiplicities, and $X_0$ is the compression of $I-MM^*$. When $0\notin A$, division gives the inverse on quotient classes by sending $f$ to $(f-f(0)f_0/f_0(0))/z$. If zero occurs first divide $f_0$ by its full power of $z$, apply the result, then restore the finite chain at zero.

## Limits

Invertibility is an input to the abstract lemma. For instance the backward unilateral shift has a rank-one isometry defect and zero diagonal, yet has the closed disk as spectrum. Even for invertible operators an unweighted operator-norm estimate gives no uniform control of triangular truncation. See [Cholesky phase comparison](cholesky-phase.md) for the other direction of the construction. I did not check the classification outside the ideal.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use seen. A self-adjoint transfer matrix with such a triangular basis would already be diagonal. For a proposed nonnormal scale evolution first check the inverse norm and the weighted defect sum on finite prefixes. Even a compact off-diagonal part leaves the location of the diagonal accumulation set to be proved.
