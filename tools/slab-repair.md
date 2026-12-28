---
name: Comparing repaired fluxes across a slab
does: Converts a bound on prescribed defect edges into exponential agreement of two flux readings, even with noise and a truncated repair.
use_when: A mod-two plaquette array has loop defects and the plane sum is spoiled by many small loops.
kind: local-to-global
field: Lattice gauge theory
status: proved
checked: Hand derivation by Codex, including the two-end crossing case and the free-boundary strip. No kernel run.
source: Inspired by the local surface subtraction in https://github.com/marikgoldstein/qed3-mass-gap/tree/9157b41/polyakov §12.7. The short-chain comparison is in astra63-polyakov.md §§18.1 and 23.1.
found: 2026-12-28
---

## Statement

On a four-dimensional cubical torus with sides at least four, let $b$ be a random face cochain over $\mathbb F_2$ and $D=db$ its dual defect edges. For every set $A$ suppose $\Pr(D\supset A)\le e^{-\lambda |A|}$. On one spatial time slice add any face error $E$ with $\Pr(E\supset F)\le e^{-\lambda |F|}$ for every $F$. Independence is unnecessary. In each of two slices take the given array $c$ there and add a shortest spatial face array $R$ with $d_s R=d_s c$. Read the three periods of $c+R$. Use errors only on the first slice.

For $\lambda$ larger than an absolute constant the probability of disagreement is at most $CV e^{-c_0\lambda\min(h,L)}$, with $V$ the torus volume, $L$ the shortest spatial side and $h$ the thickness of **either** slab joining the slices. For a single plane on the first slice one may instead minimize on the dual edges meeting the strip of vertices at distance at most $w$ from that plane, enforcing the boundary only there. For $2\le w\le L/4$ replace $L$ by $w$ in the estimate.

## Why it works

Join the defects to both end repairs and the error edges. A winding component hitting only one end has at most as many repair edges as defect and error edges, by projection onto the end and minimality. A component reaching both ends contains a crossing path of defects. A disagreement with the strip minimum gives a path from the plane to the exterior, at least half paid by the full repair. Attach its incident components before counting connected sets. Specified defects and errors together cost at least half the sum of the two exponents.

## Limits

The bound gives no lower bound on the weight of a period. The repair can be nonlocal along the plane. A point charge gas lacks the closed dual graph used in the projection.

## Tried on

- Unconstrained SO(3) plaquette weights (2026-12-28). Worked in (97) and (122), including independent Wilson sign averaging. The line construction (124) gives a converse cost on comparable tori.

The file astra63-polyakov.md is at https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-polyakov.md
