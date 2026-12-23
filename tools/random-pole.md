---
name: Gaussian random pole for a tilted sphere
does: Refresh angles while varying the radial quantity left unchanged by each update.
use_when: Rotations about a fixed field preserve an unwanted latitude.
kind: construction
field: Markov chains
status: proved
checked: Scan author checked the joint exponent and compressed projection
source: [C222 §1](https://github.com/nihilist-narwhal/yang-mills/blob/c0d05edffe0ab46c50701396e068e312d6e00c9f/codex/research/222-axes.md) [C223 §§1–4](https://github.com/nihilist-narwhal/yang-mills/blob/c0d05edffe0ab46c50701396e068e312d6e00c9f/codex/research/223-pole.md) [2026-12-21 L121–130](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L121-L130)
found: 2026-12-21
---

## Statement

For $x\in S^3$ with density proportional to $e^{h\cdot x}$, take $\tau=1+|h|$, standard Gaussian $G$ in four dimensions and $m=h+\tau x+\sqrt\tau G$. Keep $m$ and $x\cdot m/|m|$, resampling uniformly on that latitude. The kernel is a positive self-adjoint contraction preserving the tilt. On the resulting two-sphere the average of circle averages about two axes of absolute cosine $c$ loses at least $(1-c^2)/4$ times the full angular variance.

## Why it works

In the joint exponent only $m\cdot x$ depends on $x$. Compress the conditional projection. On degree $\ell\ge1$ the two zonal projections average to norm $(1+|P_\ell(c)|)/2$ with Legendre bound $|P_\ell(c)|\le(1+c^2)/2$.

## Limits

An unconditional angle average can miss variation concentrated on nearly parallel axes. Comparing heat-bath forms on fixed functions does not compare operator-generated spans.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. The pole removes the fixed staple latitude. A small comparison factor and the unknown original heat-bath bound still stand between this and a pairing estimate.
