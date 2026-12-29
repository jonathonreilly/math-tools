---
name: A homogeneous basis from the generic rank and one pairing minor
does: Certify a free quotient by the radical without constructing projectors for its generators.
use_when: Boundary labels bound the generic rank and two trial families have opposite degrees.
kind: algebraic
field: Link homology
status: proved
checked: Codex checked the determinant, integral obstruction and spanning argument by a bordered minor
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/foam-evaluation-robert-wagner.html §5, EL 1.63–1.69, especially Proposition EL 1.69
found: 2026-12-28
---

## Statement

CHECKED (algebra behind the paper's PROVED web criterion). Let $R$ be a nonnegatively graded domain with $R_0$ a field. Let $B:U\times V\to R$ be a graded bilinear pairing of degree zero, possibly with infinitely many generators. Suppose the rank over $\operatorname{Frac}R$ is at most $n$, for example because there are only $n$ intermediate boundary states in a factorization over that field. Find homogeneous $u_a,v_a$ of degrees $d_a,-d_a$ for $1\le a\le n$ with $M=(B(u_a,v_b))$ of nonzero determinant. Then $U/\operatorname{rad}_L B$ has the classes of $u_a$ as a homogeneous basis, and likewise on the right. A degree-$j$ vector has coordinates at $u_a$ vanishing modulo $R_{>0}$ unless $d_a=j$.

## Why it works

CHECKED. Every permutation product has degree $\sum d_a-\sum d_a=0$. Thus $\det M$ is a unit. For arbitrary $u,v$ the bordered determinant vanishes by the rank bound, giving
$$B(u,v)=B(u,v_\bullet)M^{-1}B(u_\bullet,v).$$
The right side gives coordinates in $R$, of degrees $j-d_a$ by cofactors. Invertibility also proves independence. For the paper's symmetric polynomial ring over $\mathbb Q$, the boundary colour count gives the rank cap and $\sum q^{d_a}$ supplies the graded enumeration.

## Limits

Over $\mathbb Z$ the minor $(2)$ already fails the unit test. A nonzero minor below the rank cap gives only an independent family. I did not verify how the paper propagates trial families through every local web move.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. Open for eliminating redundant boundary intertwiners before contraction, with no direct gap implication. On a proposed finite block compare the candidate count with the independent invariant-tensor dimension, then set all positive-degree variables to zero and test the determinant. Singular specialization rejects that basis.
