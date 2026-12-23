---
name: Shared auxiliary vertex and lock release
does: Lower bound an interaction by splitting two bonds to change the dual lattice.
use_when: A correlation is monotone in a ferromagnetic lock and the redirected branches share a vertex.
kind: comparison
field: Statistical mechanics
status: proved
checked: none
source: Hexagon 2612.03540v1 [Leon Hostetler, §§2.3–2.5 and §3](https://hexagonmath.org/pdf/2612.03540v1) [2026-12-19 L261–274](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L261-L274)
found: 2026-12-19
---

## Statement

For the zero-field planar square-lattice XY model with nonnegative cosine couplings $b=a+c$, keep strength $c$ on both outgoing coordinate bonds at each site. Attach the two $a$ parts to a common new vertex coupled to that site by $J$. For cosine differences at original sites the $J=0$ correlation is a lower bound for the original. In planar height duality the two edge types after merging have weights $I_k(c)$ and $I_k(a)^2$, $I_k$ the modified Bessel coefficient at height difference $k$.

## Why it works

Infinite locking returns the original integral. Ginibre monotonicity permits release. Integrating the detached vertex forces equal through-current on both legs of the new path.

## Limits

For the honeycomb excitation test one needs both $I_1(c)/I_0(c)\ge1/2$ and $(I_1(a)/I_0(a))^2\ge1/2$. The scan did not certify the full clock-model interval arithmetic.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Check covariance with the locking trace for the chosen marked cut before relying on this comparison. A negative leading coefficient kills it. Gauge consistency and normalization still need proof.
