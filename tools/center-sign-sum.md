---
name: Exact center sum on a planar base
does: Integrate shared signs to obtain independent conditional fluxes and a loop bound.
use_when: Each edge carries a common binary ambiguity across several layers.
kind: algebraic
field: Lattice gauge theory
status: proved
checked: none
source: [arXiv 2612.00849](https://arxiv.org/abs/2612.00849) §IV.2 (35)–(40), [2026-12-02 L26–31](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-02-luna.md#L26-L31)
found: 2026-12-02
---

## Statement

On an open rectangular grid let edge signs be uniform independent before weighting by $\exp(\beta\sum_p h_p\eta_p)$ with $\eta_p$ the boundary product, $|h_p|\le M$, $\beta\ge0$ and fixed remaining fields. The normalizer is $\prod_p\cosh(\beta h_p)$. A simple loop sign has conditional mean $\prod_{p\ {\rm inside}}\tanh(\beta h_p)$, hence absolute expectation at most $\tanh(\beta M)^{\rm area}$ even after multiplication by any sign-independent factor of modulus at most one.

## Why it works

Fix horizontal and left boundary signs, then solve for successive vertical signs. Every flux pattern has equal multiplicity. Interior edge factors cancel.

## Limits

Periodic faces can obey a product constraint. Averaging over the other fields restores dependence.

## Tried on

- Yang–Mills mass gap (2026-12-02): Open. Misumi has $M=N^2$ from compact fibers. Test $N\to\infty$ first. The rate tends to zero. Flux gives a fixed-size kinematic gap in the separate clustering argument.
