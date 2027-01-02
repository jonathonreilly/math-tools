---
name: Principal divisors with a protected simple zero
does: Kill a divisor class with a correspondence polynomial while retaining multiplicity one at an outer point.
use_when: Divisors lie in a correspondence orbit that looks locally like a tree and the Jacobian obstructs principality.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: I checked the extreme vertex argument including coincident places.
source: https://arxiv.org/pdf/2612.35850v1 §3.1–3.2, pp. 7–9, Lemmas 3.2 and 3.5
found: 2026-12-26
---

## Statement

**PROVED** (abstracted from the Hecke-orbit case). Let \(X\) be a smooth projective geometrically integral curve over a number field. Let \(T,U\) be integral correspondences defined there acting on divisors and their classes, with \(T\) multiplying degrees by \(d\), \(U\) preserving degree zero, and monic \(\chi\in\mathbb Z[t]\) of degree \(s\ge0\) annihilating the action of \(U\) on the Jacobian. Let \(P\) be a closed point. Assume an orbit meeting its geometric support is a product of two infinite locally finite trees without leaves, with \(T,U\) the unit-weight adjacencies in respective coordinates. Alternatively they are the same adjacency on a single such tree. No other orbit feeds this one. Then
\[
 \chi(U)(T-d)P
\]
is a principal divisor over the base field with a geometric point of coefficient \(+1\).

## Why it works

**CHECKED.** First remove degree, then the Jacobian class. A rational divisor with trivial class has a defining function over the base by descent (equivalently use the space of sections of the trivial degree-zero class). Root the trees. Among the finitely many geometric conjugates in this orbit maximize depths lexicographically. Move one step outward in the first tree and \(s\) steps outward in the second. Any contribution must first achieve both depth bounds, then follow the unique ancestral path in reverse. Only \(U^sT\) reaches it, once. In the coincident case use \(s+1\) outward steps from a deepest point.

## Limits

**ARGUED.** Monicity, no edge weights and no quotient identifications are critical. A simple zero gives no sign condition at a real place by itself. The paper's real involution, CM equidistribution and reduction arguments need extra arithmetic hypotheses and were not rederived.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. Wilson loop moves can commute around diamonds, defeating uniqueness of the outer path.
- **ARGUED · Lang–Trotter questions (2026-12-26).** Potential auxiliary functions for supersingular-prime problems on positive-genus parameter curves. First test for stabilizers that multiply outer coefficients. No asymptotic count follows.
