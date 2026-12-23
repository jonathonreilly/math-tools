---
name: Contract free clusters before counting winding errors
does: Convert a minimum-cost decoding error into a winding cycle counted only by paid steps.
use_when: Free edges form random clusters of high internal complexity.
kind: counting
field: Percolation
status: proved
checked: none
source: Hexagon 2612.05712v1 [Pei, toric-code erasures, Lemmas 3.3 and 4.2](https://hexagonmath.org/pdf/2612.05712v1#page=5) [2026-12-22 L376–381](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L376-L381)
found: 2026-12-22
---

## Statement

On the square torus of side $L$ with independent erasures of probability $p<1/2$, exclude winding cycles entirely in erasures. For binary chains with a prescribed syndrome let a minimum-paid-edge correction differ from the true chain by nontrivial winding. After contracting erased components a simple cycle with nontrivial lift has at least half its paid edges in error. For a prescribed signed winding coordinate the expected candidate count of length $m$ on the good event is bounded by $L^2e^{-sL}(4e^s\chi_s)^m$ with $\chi_s$ the sum of free-connection probabilities weighted by exponential displacement in that direction, $s>0$ with finite susceptibility.

## Why it works

Decompose the difference into cycles. Flipping a cheaper correction would contradict minimality. Free connections on a simple contracted cycle use disjoint clusters, allowing a disjoint-occurrence product bound. Tilt the lifted displacement and count four choices per paid step.

## Limits

Handle all-free winding separately, and sum over signed directions for unrestricted winding. A contracted graph alone gives no independence.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Wilson sheets can share Haar variables after contraction. Even full control of charged winding leaves two equiprobable neutral states compatible with $h=\log2$.
