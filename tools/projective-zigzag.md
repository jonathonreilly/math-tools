---
name: Semisimplicity from projective units and one zigzag
does: Rules out candidate duality data by testing two projective objects instead of computing a Drinfeld center.
use_when: Evaluation and coevaluation are bimodule categories and a nonsplit extension is visible in the original category.
kind: rigidity
field: Finite tensor categories
status: proved
checked: Codex checked the orientations of the adjunctions and composed the two retracts by hand.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dsps-fusion-dualizable.html §5, EB 5.4–5.5 and §6
found: 2026-12-28
---

## Statement

**PROVED** in [EB 5.4](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dsps-fusion-dualizable-background.html). Work over a perfect field $k$ with finite tensor categories $C,D$ (finite abelian, rigid, $k$-linear, tensor product right exact in both variables). Use finite bimodule categories as arrows, composed by relative Deligne product, and right exact linear bimodule functors as 2-arrows. Let $\mathbf1=\mathrm{Vect}^{fd}_k$,
$$
e:C\boxtimes D\to\mathbf1,\qquad b:\mathbf1\to D\boxtimes C .
$$
Assume $(e\boxtimes 1_C)\circ(1_C\boxtimes b)$ is equivalent to the identity bimodule of $C$ with the standard unit and associativity identifications. Suppose $L\dashv e$ and $b\dashv R$, with units and counits satisfying the triangle identities up to isomorphism. Each unit is a functor out of the identity bimodule of $\mathbf1$. If both send $k$ to projective objects in their respective composites, $C$ is semisimple. No second zigzag on $D$ is required.

## Why it works

**CITED** projectivity transferred through the adjunctions makes every object of $e$ and $b$ projective. The evaluation admits a left module retract. Transport it through the external product with $1_C$. In the zigzag composite each object $z$ becomes a retract of $F(i)$, where $F$ pairs with a fixed evaluation-side object. Semisimplicity of $b$ gives $i$ as a retract of an elementary $a\boxtimes u$. The projective zigzag object lemma gives projectivity of $F(a\boxtimes u)$.

**CHECKED** writing $rs=1_z$ and $r's'=1_i$, the composite retraction is $r F(r')F(s')s=1_z$. Projectives pass to retracts. Thus every epimorphism onto an object of the composite splits. Transfer along the zigzag equivalence.

## Limits

The module-retract and projective-object lemmas were not replayed. Mere existence of adjoints to $e,b$ omits the projective-unit test. The Segal-space statement uses a separate proof. EB 7.25–7.26 are conjectures in this text.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, no use seen.** A semisimplicity test supplies no lower bound on nonzero energy in an infinite-dimensional theory.
