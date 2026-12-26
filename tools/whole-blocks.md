---
name: Whole integral summands from two-variable operators
does: Prevents a reverse move from cancelling pieces of different isomorphic summands.
use_when: A series of additions and removals has extra bilinear observables with a locally detectable exceptional factor.
kind: rigidity
field: Birational geometry and Gromov–Witten theory
status: proved
checked: Codex checked the oriented contraction and integral cancellation. The geometric reconstruction and uniform Sarkisov bounds were not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Irrational-cubic-fourfolds-with-geometric-K3-categories-September-24-2026/Irrational-cubic-fourfolds-with-geometric-K3-categories-September-24-2026.pdf §3, tree lemma, exceptional line and whole blocks, §7 irrationality criterion
found: 2026-12-26
---

## Statement

**CHECKED** algebraic form of the **PROVED** cancellation lemma. Start with zero. At each stage keep an integral lattice with a nondegenerate rational pairing and an intrinsic rational operator algebra on its rationalization (unital on nonzero spaces). Allow isomorphisms preserving both, and moves in either direction
\[
 (L,A)\longleftrightarrow (L\perp E,\ A\times\mathbb Q\,1_E)
\]
for nonzero integral $E$, an actual orthogonal direct sum over $\mathbb Z$, with the two algebra factors acting independently. Other structures to be tracked must restrict under these splittings. Each removal deletes exactly one entire earlier surviving summand, up to the intervening identifications. Net counts by integral isometry class are intrinsic to the final pair.

## Why it works

Rationally the current algebra is a product of copies of $\mathbb Q$. Primitive central idempotents are exactly its coordinate projectors. A reverse move selects one of these, even if several lattices are isometric. Each summand equals its rational span intersected with the integral lattice, since the complementary lattice gives a torsion-free quotient. This recovers the integral form.

The source constructs operators from two transcendental inputs in genus-zero invariants, all other insertions diagonal. On a tree, remove branches with diagonal output. On the oriented path between inputs, contracting $q(Au,x)$ with $q(By,v)$ by the inverse pairing gives $q(BAu,v)$. Mixed old/new tensors vanish and new/new tensors are scalar by the required local rules. For a surface blowup the exceptional line pairing is the **negative** of the new cup form and vanishes on old inputs. It therefore gives the missing projector. Recovery of the old algebra by relative reconstruction is a separate essential step.

## Limits

Block diagonal containment alone allows the same scalar on two blocks, losing both individual projectors. Rational orthogonality alone allows integral gluing. In the paper weak factorization is **CITED** and the operator and link arguments are substantial manuscript claims. This check certifies neither the geometric hypotheses nor the irrationality conclusion.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, limited.** A two-insertion tree expansion could preserve a specified channel under contraction. Test a cycle with a second representation running around it. The unique path argument then fails, and even exact sector separation gives no upper bound on the surviving trace.
- Rationality of cubic fourfolds outside the large-discriminant range (2026-12-26) — **ARGUED, open.** Test whether a second computation of the divisor count still vanishes. The uniform large-degree argument cannot simply be dropped.

