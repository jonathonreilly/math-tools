---
name: Two conjugate trinomials cut a torus twice
does: Use a pair swap to lower the dimension of exceptional monomial data on a six-dimensional torus.
use_when: Three conjugate pairs have a relation among their products and asymmetric valuations within pairs.
kind: rigidity
field: Algebraic number theory
status: proved
checked: Codex by hand, the two Newton planes and irreducibility by Eisenstein
source: https://hexagonmath.org/2612.08152v1 §10 six-prime counting lemma in the quartic resolvent argument
found: 2026-12-26
---

## Statement

PROVED, geometric step. In $(\mathbb C^\times)^6$ write $z_i=x_i y_i$ for $i\bmod3$. Require $\sum A_i z_i=0$ with nonzero constants. For integers $r_i,s_i$, form a trinomial by taking the three cyclic shifts of $\prod x_i^{r_i}y_i^{s_i}$ with nonzero coefficients. Impose its vanishing and that of a second such trinomial with the same shifts but interchanging $x_i,y_i$ at exactly two fixed indices, with possibly different nonzero coefficients. If $w=(r_i-s_i)_i$ is nonconstant, the common set has dimension at most 3.

## Why it works

CHECKED. Fix $z$ on the two-dimensional base and eliminate $y_i=z_i/x_i$. The three shifts of $w$ form a triangle with normal $(1,1,1)$, since cyclic rotation on the sum-zero plane has order three and the projection is nonzero. The other triangle has two signs reversed in its normal. A Laurent trinomial with independent exponent differences is irreducible. Divide by a monomial and make an integral unimodular change to $a+bX^m+cX^lY^n$, $m,n>0$. Eisenstein at a simple nonzero root of $a+bX^m$ applies before inverting $Y$. The two irreducibles cannot be associates since their planes differ. Thus every fibre has dimension at most one.

PROVED. In the paper the three swapped pairs are conjugate primes, and the Klein four action supplies the second equation. A degree bound and a grid of side $O(X^{1/2})$ then give $X^{3/2+o(1)}$ exceptions.

## Limits

Constant $w$ loses the triangle. The paper handles paired equal orders separately by a cubic plane test. I did not verify the full arithmetic construction, sieve constants or grid degree estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Independent character constraints on a torus need not bound a neighbourhood of their common zeros with cutoff-independent constants.
