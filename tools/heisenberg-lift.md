---
name: Reading a mod-two pairing by a central lift
does: Recognizes the symplectic pairing of surface characters by solvability of a lifting problem.
use_when: A coordinate-free invariant is needed and the group has a product-of-commutators relation.
kind: algebraic
field: Surface topology
status: proved
checked: Codex computed the lift obstruction and quaternion analogue by hand. Lean verified the binary swap in CutTests.lean.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dehn-lickorish-twist-generation.html §5, DR 2.4–2.6
found: 2026-12-28
---

## Statement

**PROVED** for parities of circle maps in [DR 2.5](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dehn-lickorish-twist-generation-background.html). Let $\Pi=\langle a_i,b_i\ (1\le i\le g)\mid\prod_i[a_i,b_i]=1\rangle$. Let $u,v:\Pi\to\mathbb F_2$ be homomorphisms. Define $H$ by the product
$$(x,y,z)(x',y',z')=(x+x',y+y',z+z'+xy')$$
on $\mathbb F_2^3$. The pair $(u,v)$ lifts through the first two coordinates of $H$ iff
$$B(u,v)=\sum_i(u(a_i)v(b_i)+u(b_i)v(a_i))=0.$$
Every automorphism of $\Pi$ therefore preserves the actual form.

## Why it works

**CHECKED** swapping factors changes only the central coordinate, by $xy'+x'y$. Hence central choices of lifts of generators never affect the relator and its value is exactly the displayed sum. When it vanishes, any lifts on generators define a homomorphism. Liftability is invariant under precomposition by an automorphism. Over the two-element field the zero set determines every value.

The same relator test works in $Q_8/\{\pm1\}$ with axes represented by $i,j$. Their commutator is $-1$, all central factors disappear and bilinearity gives the identical sign. The two covering groups need not be isomorphic.

## Limits

This uses the specific presentation. Extra power relations can see the squares of the chosen lifts. Over larger fields the vanishing test alone loses scalar information. I did not check the topological identification of circle maps with the stated coordinates.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, useful as a negative control.** On one two-torus, take the quaternion subgroup of SU(2). The central commutator distinguishes two noncommuting holonomies from the U(1) case. Test a proposed estimate on the untwisted commuting sector first. **CHECKED** $i,j$ give the negative sign, but $i,i$ and the entire diagonal torus give the positive sign. A sign alone misses continuous neutral modes and supplies no suppression of their trace. No claim about Wilson probabilities.
