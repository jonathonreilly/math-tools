---
name: Six-state curvature blocks for transpositions
does: Lower-bound entropic Ricci curvature by grouping noncommuting exchanges.
use_when: Most pairs of moves commute and the remaining overlaps generate small orbits.
kind: local-to-global
field: Discrete optimal transport
status: proved
checked: none
source: [arXiv 2612.25400](https://arxiv.org/abs/2612.25400) §§3–4 Thm 4.1, [2026-12-16 L23–26](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-16-luna.md#L23-L26)
found: 2026-12-16
---

## Statement

For $n\ge2$ take the continuous-time uniform random transposition walk on $S_n$ at total rate one, reversible for uniform measure. Entropic Ricci curvature, the geodesic convexity constant of relative entropy for the discrete transport metric with logarithmic mean mobility, is at least $2/[10368 n(1+\log(n-1))]$.

## Why it works

Disjoint pairs contribute nonnegatively. Group distinct overlapping pairs by their three sites and hence six permutations. Keep repeated moves exact before optimizing over densities.

## Limits

Rescaling the generator rescales the constant. A repeated move cannot be spent in full in every triple.

## Tried on

- Yang–Mills mass gap (2026-12-16): Open. Check whether local gauge moves close on controlled orbits and whether their diagonal budget survives summation.
