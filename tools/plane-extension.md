---
name: Hall extension by almost blocking sets
does: Extend a coloring across a finite projective plane despite pointwise forbidden colors.
use_when: Distinct assignments are needed on incident objects and a failed matching would force disjoint large transversals.
kind: construction
field: Extremal combinatorics
status: proved
checked: CHECKED the deficiency arithmetic and the smallest allowed order by hand.
source: https://arxiv.org/pdf/2612.39835v1 §6.1 Lemma 6.1 and §6.3
found: 2026-12-26
---

## Statement

PROVED. On a projective plane of order $k-1$, $k\ge4$, each point forbids at most one of $k^2-1$ colors. There is an injective assignment of colors to lines such that no incident point forbids the assigned color.

## Why it works

Write $\nu=k(k-1)+1$ for both counts. Each line has at least $\nu-2$ choices. CITED Hall's theorem implies failure requires at least $\nu-1$ lines with at least $k-1$ colors blocked on every one. Their blocking point sets are disjoint. With $k-1$ points one hits at most $k+(k-2)(k-1)<\nu-1$ lines. With $k$ noncollinear points, choose a line containing $2\le m\le k-1$ of them. One hits at most $1+m(k-1)+(k-m)^2=\nu-(m-1)(k-m)<\nu-1$ lines. Thus each set needs $k$ points, with equality forcing a line. Only one point remains beyond the minimum, so at least $k-2$ disjoint sets are lines. Two lines must meet.

## Limits

CHECKED at $k=4$. Thirteen points, fifteen colors, at least three disjoint sets of size four or more, at least two lines. At $k=3$ the strict noncollinear estimate breaks. Multiple exclusions per point destroy disjointness.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. No direct use. Plaquette incidence does not impose unique intersection or one forbidden label per vertex.
- Erdős–Faber–Lovász coloring problem (2026-12-26) — ARGUED. For finite exceptional orders, test whether a dense intersecting subsystem can be removed with one forbidden color per point. Several outside edges at a point can break that premise.
