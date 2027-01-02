---
name: Terminal contacts by parity descent
does: Assign every lattice point a specific violated facet of a lattice-free polyhedron with the maximum parity count.
use_when: There are exactly as many singly incident lattice contacts as parity classes.
kind: rigidity
field: Geometry of numbers
status: proved
checked: CHECKED the parity induction, termination and extension to general dimension by hand.
source: https://hexagonmath.org/2612.09673v1 §6.2, parity argument for lattice contacts
found: 2026-12-29
---

## Statement

PROVED for eight contacts in dimension three. CHECKED dimension-free version. Let $\Lambda$ be a full lattice in $\mathbb R^d$. Let $C=\{x:f_i(x)\le b_i,\ 1\le i\le 2^d\}$ for nonzero linear forms. Assume no lattice point satisfies every inequality strictly and each row has $a_i\in\Lambda$ attaining equality there and strict on all other rows. Then $C\cap\Lambda$ consists precisely of these contacts. Starting at any $x\in\Lambda$, repeatedly take the midpoint with the contact of the same parity modulo $2\Lambda$ until reaching $a_j$. This terminates and $f_j(x)\ge b_j$ for the original point. For an integral affine height taking just 0 and 1 on the contacts, the terminal height is one exactly when the starting height is positive.

## Why it works

Two distinct contacts of the same parity would give a strictly feasible midpoint, so each class occurs once. For $x\in C$ the first midpoint with $a_i$ is strict except possibly at row $i$, where equality is forced. Its parity must still be that of $a_i$, since pairing with any other contact would be strictly feasible. Hence $x-a_i$ lies in every $2^k\Lambda$.

For general starts the distance to the compact convex hull of the contacts at least halves on each step. Discreteness gives eventual membership, and strict inequalities persist. Each step replaces the height $n$ by $\lceil n/2\rceil$.

## Limits

A missing parity class makes the map partial. Strictness on all other rows is essential to the midpoint contradiction.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No use apparent. Binary center charge has only parity information, without a convex lattice-free system realizing every class as a contact.
- Flatness problem (2026-12-29) · Test a proposed extremal body with maximal facet count by tracking simultaneous two-level heights. The lemma gives no width bound by itself.
