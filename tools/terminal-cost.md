---
name: A local slack identity forcing terminal occupancy
does: Proves uniqueness of an extremal strip configuration and a two-unit loss when two terminal pairings are absent.
use_when: A repeating graph must force precise boundary states before small attachments can be checked separately.
kind: rigidity
field: Extremal graph theory
status: proved
checked: CHECKED by Codex — recounted incidences and checked the boundary case of one column.
source: https://hexagonmath.org/2612.09619v1 §4, core rigidity
found: 2026-12-28
---

## Statement

PROVED. Build $k\ge1$ columns, each with three row vertices and a hub. Subdivide once every hub-to-row edge and every horizontal edge connecting consecutive columns in the same row, using distinct new vertices. Optionally join one extra vertex directly to the three first-column row vertices. Among sets $T$ inducing degree at most one, the unique largest set selects all rows and all spoke subdivision vertices, of size $6k$. If at most one last-column row vertex lies on an induced edge of $T$, then $|T|\le6k-2$.

## Why it works

Write $B$ for hubs and rows, $c(v)$ for the number of selected neighbors, $e$ for the indicator of selecting the extra vertex. CHECKED by double counting,
$$2(6k-|T|)=e+\sum_{v\in B\cap T}(1-c(v))+\sum_{v\in B\setminus T}(3-c(v)).$$
All terms are nonnegative. At zero cost the extra is absent, the first rows cannot be omitted, and their hub cannot be selected because a selected spoke middle would then have two selected neighbors. The hub must see all three middles, excluding outgoing horizontal middles. Iterate. If two last terminals are unpaired and the budget is at most two, each costs one and all other terms vanish. The same propagation reaches the last column, where an omitted row would cost at least two. This also holds at $k=1$ since the extra is absent. All three rows are forced, and then all three pairings, a contradiction.

## Limits

The terminal condition counts edges inside the strip only. The optional vertex's extra incidence is essential to the identity. I did not check the attachment tables.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen beyond a possible model for local equality propagation. Wilson action minima include flat configurations, so forcing from one end cannot be assumed.
