---
name: Eliminating a filtration level by opposite actions
does: Transport invertibility through end actions that agree up to a locally nilpotent difference.
use_when: Left and right insertions coincide only on associated graded pieces of a sewing complex.
kind: algebraic
field: Four-manifold topology
status: proved
checked: Codex checked the finite geometric series and the commuting polynomial extension.
source: "[Lowering bar length](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Gluing-sweep-operators-and-skein-width-in-dimension-four-December-4-2026/build/F-local.tex#L132-L149) · [Fractions from either end](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Gluing-sweep-operators-and-skein-width-in-dimension-four-December-4-2026/build/F-local.tex#L282-L304) · [Positive width quotient](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exotic-four-spheres-detected-by-Khovanov-homology-December-4-2026/build/X-charge.tex#L344-L377)"
found: 2026-12-26
---

## Statement

PROVED, algebraic step. On a module let $L_i,R_i$ be finitely many mutually commuting endomorphisms, with each $L_i-R_i$ locally nilpotent (an exponent may depend on the vector). If $L=f(L_i)$ is invertible for a polynomial over the scalar ring then $R=f(R_i)$ is invertible too. Thus if $R$ is locally nilpotent the module vanishes. Apply on each positive quotient of an exhaustive increasing filtration indexed by nonnegative integers to reduce to level zero. In the simpler case of a single locally nilpotent operator with a left inverse, the quotient already vanishes.

## Why it works

CHECKED. Telescope each monomial. $L-R$ is a sum of commuting multiples of the differences. On a vector killed by their respective powers $n_i$, every monomial of total degree above $\sum_i(n_i-1)$ in the differences vanishes. Set $B=L^{-1}(L-R)$. Then $R^{-1}=\sum_{k\ge0} B^k L^{-1}$ is finite on every vector. A filtration by finite bar lengths supplies local nilpotence when each difference strictly lowers length. For a left inverse $S$ of $A$, $S^mA^m v=v$ suffices.

## Limits

PROVED in the companion by regularizing opposite sweeps and factoring smoothing errors through width two less. CITED here for that topology. In an infinite product completion length need not be finite. Without commutation the sum of the two opposite off-diagonal matrix units squares to the identity although both units square to zero.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested for exact redundancies only. Check that an insertion descends to a filtration of gauge-invariant cut states and its difference strictly lowers degree. The squared fundamental trace retains a neutral contribution, so eliminating odd characters cannot finish. The finite series has no uniform norm bound.
