---
name: Polynomiality from a finite charge budget
does: Bound polynomial degree by the number of differences that can retain a witness.
use_when: A count must respect degeneration on every face and corner.
kind: rigidity
field: Four-manifold topology
status: proved
checked: none
source: [M13:38–47](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/main.tex#L38-L47) and [Methods L300–304](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L300-L304) (D-faces 346–360)
found: 2026-12-19
---

## Statement

For a function on $\mathbb N^r$ into a characteristic-zero vector space, suppose a nonzero term in a mixed forward difference of order $k$ requires at most $s$ free witness tags and every remaining difference spends at least $\delta>0$ of a total budget $B$. With additive charges on every term, degree is at most $s+\lfloor B/\delta\rfloor$ in the binomial basis.

## Why it works

Higher mixed differences vanish termwise. Expand by repeated Newton interpolation. The source keeps up to four negativity witnesses, one for each of three coordinates and their sum.

## Limits

Endpoint counting alone cannot control bubbling. Tags must agree on shared corners. Eventual periodicity contradicts a nonconstant polynomial on a ray.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Finite order helps organize counterterm histories. No analogous conserved budget is known for neutral thermal returns.
