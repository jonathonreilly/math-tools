---
name: Spherical contraction for a ferromagnetic pair interaction
does: Guarantee nonvanishing of an anisotropic pair-rotor partition function in complex fields.
use_when: One coordinate dominates every transverse coupling in operator norm.
kind: algebraic
field: Statistical mechanics
status: proved
checked: Scan author checked the failure of the four-link extension
source: Hexagon 2612.05780v1 [Ian D'Ambrosio, Theorems 1.1–1.2, 3.1 and 4.1](https://hexagonmath.org/pdf/2612.05780v1#page=4) [frozen definitions and Theorems 1.1–1.2](https://github.com/Nth-Research-Collective/research/blob/dfa6e75a8e058a08624c706681a2a497bde68a53/projects/lee-yang-rotors/lean/LeeYang/Challenge.lean#L142-L166) [2026-12-22 L311–316](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L311-L316)
found: 2026-12-22
---

## Statement

On a finite graph integrate independent uniform spins $s_x\in S^{D-1}$, $D\ge2$, with weight $\exp(\sum_x h_x\cdot s_x+\sum_{x<y}[J_{xy}s_{x1}s_{y1}+s_{x\perp}^{\top}K_{xy}s_{y\perp}])$. Require real $J_{xy}=J_{yx}\ge0$ and real matrices $K_{yx}=K_{xy}^\top$ with $\|K_{xy}\|\le J_{xy}$. The integral is nonzero whenever $\Re h_{x1}>\|\Im h_{x\perp}\|$ at every vertex.

## Why it works

Homogenize the stereographic polynomial to include the pole of the chart. Heat evolution preserves stability in the Lie ball. Its constant harmonic is the spherical average, whose vanishing would expose a zero from the leading nonconstant harmonic. Contract the pair approximants one spin at a time.

## Limits

Ignoring the chart boundary breaks the implication even for the circle. Pairwise dominance is essential to this construction.

## Tried on

- Yang–Mills mass gap (2026-12-22): Failed for the direct plaquette extension. The [complex circle witness](rotor-zero.md) produces a zero before integration. This gives no corresponding partition-function zero.
