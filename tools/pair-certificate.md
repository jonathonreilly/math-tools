---
name: Signed two-point certificates from one-point moments
does: Certify a strict bound on a product measure using signed cross terms with nonnegative means.
use_when: Pieces of a dual inequality have unpredictable pointwise signs but their expectations obey linear constraints.
kind: computation-to-proof
field: Geometric optimization
status: proved
checked: Codex verified factorization and tested the dependence obstruction.
source: https://hexagonmath.org/2612.07588v1 §4, moment inequalities and pointwise test, Appendix A on margin reuse
found: 2026-12-28
---

## Statement

PROVED — The dimension-independent argument of the two-point test is as follows. Let $X,Y$ be independent copies with laws varying along a sequence. Suppose $\mathbb E[K(X,Y)-R(X,Y)]\le o(1)$ and $\mathbb E\xi(X)\ge-o(1)$ componentwise. Take bounded measurable fixed finite-dimensional real vectors $\phi,p$ of equal dimension and $g$ of any fixed dimension, and a fixed entrywise nonnegative matrix $U$. If $\phi\ge\xi$, $p\ge U\phi$ pointwise, then the following inequality for all pairs is impossible for any fixed $\varepsilon>0$:
$$K(X,Y)-R(X,Y)\ge p(X)\cdot\phi(Y)+p(Y)\cdot\phi(X)+g(X)\cdot g(Y)+\varepsilon.$$
All expectations are assumed defined and finite.

## Why it works

CHECKED — The right expectation is $2\mathbb E p\cdot\mathbb E\phi+\|\mathbb E g\|^2+\varepsilon$. Both factors in the dot product are bounded and componentwise at least $-o(1)$, which suffices even if individual samples are signed. The paper gets the moments by integrating projection counts against nonnegative piecewise linear hats. Keep the very same rounded $\phi$ in both comparisons and in the final product.

## Limits

With $Y=-X$ for symmetric random signs and $g(X)=X$ the last product is $-1$. Positivity of a matrix as a quadratic form alone does not replace entrywise order in the displayed proof. No replay of the source's spatial and angular subdivisions.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Open. For a finite set of loop identities try two independent replicas on one and the same torus, with gauge-invariant moment tests and a Gram correction. Kill the comparison if the required cross term comes from a glued measure with no product representation, or the margin vanishes on commuting configurations. This step supplies no Wilson-specific moments.
