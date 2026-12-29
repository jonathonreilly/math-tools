---
name: Choice-free transfer of linear-system obstructions
does: Carry a hard unordered pair of linear systems to any template that primitively positively constructs addition with one.
use_when: A symmetry-sensitive reduction cannot choose variable orders or representatives.
kind: logic
field: Finite model theory
status: proved
checked: Empty equations, tuple count and witness consistency by Codex
source: https://hexagonmath.org/2612.07676v1 §§3–5, Two reductions and Proofs
found: 2026-12-26
---

## Statement

PROVED reduction. Fix an integer $p\ge2$. Encode systems over $\mathbb Z/p$ by disjoint equation and unknown elements, right-side predicates on equations and labeled nonzero incidences. Assume at most six nonzero entries per row and at most $d$ rows per unknown. There is a first-order check $\chi$ and a first-order interpretation into the template of all nonzero-coefficient affine equations of arities 1 through 6 over this ring. Solvability is equivalent to $\chi$ and a homomorphism to the template. Each unknown lies in at most $720d$ tuples.

For any fixed finite template $\Gamma$ for which a power with existential conjunctions of atomic relations and equalities is homomorphically equivalent to addition with the constant one on this ring, choiceless polynomial time (CPT) for its constraint satisfaction problem would decide these systems in CPT.

## Why it works

Emit every ordering of a row's distinct support, with coefficients permuted together. CHECKED. Duplicate equations change no solution, there are at most $6!$ orderings and $\chi$ rejects exactly the inconsistent empty rows. Addition defines zero by $x+x=x$ and fixed multiples by repeated sums. Replace each tuple by a copy of its defining conjunction. Tag free coordinates by variable and coordinate, witnesses by tuple, relation and witness number. Take entire equivalence classes of generated equalities. A solution is constant on classes, and any assignment on classes gives all the required witnesses.

## Limits

The degree bound precedes the gadget quotient. CITED inputs for the full dichotomy include the exponential active-object lower bound on the hard pairs and the bounded-width classification. Neither was checked here.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A lower bound against symmetry-restricted programs does not bound a physical transfer spectrum.
