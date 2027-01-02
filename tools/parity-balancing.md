---
name: Balancing parity joins after a dual cut decomposition
does: Convert a prescribed aggregate of equal-parity edge sets into exact local degrees and decompose outerplanar capacitated demands.
use_when: A cut or parity relaxation fixes the degree sum and parity but individual colors may exceed capacity.
kind: construction
field: Graph theory
status: proved
checked: CHECKED by hand, parity after switching, odd spoke slack and cycle exchange
source: https://arxiv.org/pdf/2612.35796v1 Theorem 3(i), Claims 3.1–3.3, pp. 11–14
found: 2026-12-26
---

## Statement

PROVED ([§3](https://arxiv.org/pdf/2612.35796v1#page=11)). In any finite loopless multigraph, suppose \(k\ge2\) edge sets each have the same set \(T\) of odd-degree vertices. One can keep all aggregate edge multiplicities and the odd sets while making the degree spread at every vertex at most two. Thus any integral average degree of the required parity is realized in every set.

PROVED application. If the simple support is outerplanar, \(f\ge0\) is integral on vertices and \(P_f\) is the convex hull of edge subsets of degrees at most \(f\), every integral \(w\in kP_f\) is a sum of \(k\) such indicators.

## Why it works

CHECKED. Minimize total squared degrees. In two colors ignore shared edges and pair opposite incidences maximally at each vertex. Unpaired ends have one local majority color and even count. Contract alternating trails to edges between those ends. The resulting even multigraph decomposes into cycles including loops and digons. Swap along a cycle through a difference at least four. Each touched endpoint vertex transfers two degrees from majority to minority. The cost change \(-4(a-b-2)\) for degrees \(a\ge b+2\) is nonpositive everywhere and strictly negative somewhere.

For the application triangulate an outer polygon, padding to three vertices and giving extra edges zero demand. Add a hub and at each vertex a zero spoke and \(kf(v)-w(\delta v)\) unit spokes. Denote the extended demands by \(q\). Choose one parity join \(J\) for odd \(f\), adjusting hub parity. Switch \(q_e\) to \(k-q_e\) on \(J\). On each dual cycle the resulting sum is even since the primal cut at \(U\) away from the hub has parity \(kf(U)\) and \(J\) crosses with parity \(f(U)\). This gives membership in the homogeneous cut lattice by parity coloring and doubled single-edge vectors.

CITED planar cut inequalities and normality for this subdivided Halin dual give \(k\) cuts. For clarity, in an odd-set cycle inequality undo the switch. A selected zero spoke pays \(k\). With \(p\) selected unit spokes and selected original cut edges \(F\), the cost is \(b+p(k-2)\) with \(b=k(f(U)+|F|)-2w(E(U))-2w(F)\). For even \(p\), a blossom gives \(b\ge k\). For odd \(p\), \(b\) is even and at least \(p\) by summing nonnegative slack, hence at least two. Undo the switch on the cuts to obtain parity joins, balance them and discard the spokes.

## Limits

The balancing works generally. Existence of the initial joins with correct totals is essential. I did not rebuild the cited normality and treewidth arguments.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED worth a restricted test on half-integer representation parity. Before a switching estimate compare invariant-space dimensions at a four-valent vertex. Four spin halves have two singlets, a single pair has one. Parity alone loses multiplicities, so a weight-preserving swap already fails without recoupling data.
