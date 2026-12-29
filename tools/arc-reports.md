---
name: Identifiability and sharp error from cyclic interval reports
does: Converts incomplete arc masses into graph distances and a sharp total variation modulus.
use_when: Every observation is the mass of a contiguous arc on the same cyclic partition.
kind: comparison
field: Discrete choice and inverse problems
status: proved
checked: CHECKED by Codex — checked both extremizers by differencing potentials and restoring probability mass.
source: https://hexagonmath.org/2612.09632v1 §§2–5, identification and error theorems
found: 2026-12-28
---

## Statement

PROVED. For arbitrary probability vectors on $N\ge2$ cyclic cells, observe the mass of selected proper arcs $[u,v)$. Join each pair of boundary indices in an undirected graph $G$, retaining orientations for reconstruction. With $c$ components the fibre through a strictly positive law has dimension $c-1$. When connected, coordinatewise report error at most $\epsilon$ between two laws implies arc error at most $\epsilon d_G(u,v)$, attained for sufficiently small $\epsilon$. The worst total variation is exactly $\min(1,\epsilon C)$, where
$$2C=\max_{U_0=0,\; |U_u-U_v|\le1\ (uv\in G)}\sum_{i\bmod N}|U_{i+1}-U_i|.$$

## Why it works

CHECKED. Integrate a zero-sum difference to $U$ with cyclic boundary. Each report difference is an edge difference. Component constants give all invisible directions. Scaled distance from the desired start saturates the path bound after differencing about an interior law. For TV take a maximizing potential, scale by $\min(\epsilon,1/C)$, then pad the positive and negative parts of its cyclic differences with identical mass. In a disconnected graph any nonconstant component assignment gives disjoint equal-report laws after normalization.

## Limits

Arbitrary cell laws matter for sharpness. In the planar ranking application, strict projections of distinct points give sectors bounded by tie rays. Each nonempty winner event is the intersection of open semicircles through a common direction, so two extreme competitors suffice. I did not audit all minimum menu constructions.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. A spectral bin model would need actual interval masses, whereas transfer traces give smooth moments.
