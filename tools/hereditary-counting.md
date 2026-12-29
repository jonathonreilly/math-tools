---
name: Counting transfer through hereditary supports
does: Lift finite-variable counting equivalence of atoms to all finite ranks of uniformly supported objects.
use_when: Recursive structures have bounded supports for a subgroup and no rank bound.
kind: logic
field: Finite model theory
status: proved
checked: CHECKED by Codex by deriving the four-tuple equality test, equal-fiber count and variable budgets. Grid homogeneity and full computation encodings were not reverified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Choiceless-polynomial-time-with-counting-does-not-capture-polynomial-time-September-23-2026/paper.pdf §5, transfer theorem and extension bijection (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Choiceless-polynomial-time-with-counting-does-not-capture-polynomial-time-September-23-2026/build/sections/05-hf-transfer.tex#L26-L359) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Witnessed-symmetric-choice-is-strictly-stronger-than-choiceless-polynomial-time-with-counting-September-24-2026/paper.pdf §8, transfer and §9, direct evaluation (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Witnessed-symmetric-choice-is-strictly-stronger-than-choiceless-polynomial-time-with-counting-September-24-2026/build/sections/07-hf-transfer.tex#L53-L90)
found: 2026-12-28
---

## Statement

PROVED. Let $A_i$ for $i=0,1$ be nonempty finite structures in the same binary relational vocabulary, $K_i\le\operatorname{Aut}(A_i)$. Write $C^M$ for first-order logic with counting using at most $M$ variable names. Fix positive integers $s,m,M$ with $M\ge s\max(4,m+1)$. Assume the bases agree on $C^M$ sentences and in each base equal $C^M$ types of tuples of length at most $s\max(2,m)$ imply membership in the same $K_i$ orbit.

Form hereditarily finite sets over the atoms, including atoms as urelements. Retain objects for which the object itself and **every** recursive constituent are each fixed by the pointwise stabilizer in $K_i$ of some at most $s$ atoms. The supports may differ. In the resulting domains with membership, atom predicate and base relations false off atoms, all $C^m$ sentences agree.

## Why it works

PROVED. Pad supports to length $s$. A form on tuple $\alpha$ either returns a coordinate or, from a finite set of pairs $(\psi,\rho)$ of earlier forms and joint types, returns all $\psi(\beta)$ with $(\beta,\alpha)$ of type $\rho$. Equivariance and homogeneity on $2s$ places make these forms exact. For each element of a supported set, recording its form and support type adds only elements from its orbit fixing the parent support.

CHECKED. Over any matching prefix, counts of extensions of a given type agree up to width $M$. Isolate a type on the two finite bases by a finite conjunction, then count one coordinate at a time. Comparing two set values uses two support tuples, a member witness and its match, hence $4s$. Induct on form depths to transfer equality, then membership.

Retain $r<m$ supports $P$. Label an extension by its form and the type of $(P,\gamma)$. Its possible values form one orbit fixing $P$, so nonempty labels either coincide as sets of values or are disjoint. Testing overlap uses two candidate tuples, at most $(m+1)s$ places. Count candidate tuples and divide by the common fiber size, determined by summing extension counts for a second tuple giving the same value. This avoids counting a multiply represented value twice. Match the equal-sized finite orbits label class by label class to get one bijection for the next counting move.

## Limits

Short supports only at the top do not suffice. The homogeneity subgroup must be the one used for the supports. No uniform definability of the matching bijection is asserted. The papers use this after bounding a whole invariant family containing a computation.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED · no direct use. Agreement on bounded-variable formulas does not supply small errors for real-valued partition sums.
- A logic capturing polynomial time on unordered finite structures (2026-12-28) · ARGUED · open as a lower-bound test. Check first whether the computation’s invariant family has polynomial size after closing under membership and including all possible calls.
