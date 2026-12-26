---
name: Distinct crossing edges for ordered gaps
does: Bound the product of gap costs after interleaving connected paths without paying repeatedly for a long edge.
use_when: Products of ordered expansions are merged and a single interaction spans many new gaps.
kind: counting
field: Combinatorics and harmonic analysis
status: proved
checked: CHECKED here by an independent Hall argument, including ties and the disconnected obstruction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-quasipolynomial-time-trace-reconstruction-October-5-2026/uniform-trace-reconstruction.pdf §3 Interleavings and the cost of the inner gaps
found: 2026-12-22
---

## Statement

PROVED · On an ordered set of \(v\ge1\) distinct vertices, every connected multigraph admits an injection from its \(v-1\) consecutive gaps to edge occurrences crossing the corresponding gap. For edge dampings \(a_e>0\), put \(A_j=\sum_{e\ {\rm crossing}\ j}a_e\). Then
\[
 \prod_{j=1}^{v-1}(1+1/A_j)\le\prod_e(1+1/a_e).
\]
CHECKED · The same proof works with any nonincreasing function with values in \([1,\infty)\) in place of \(1+1/x\).

## Why it works

PROVED · Keep a spanning tree. Its edge-by-gap incidence matrix has trivial kernel, since cumulative sums of a kernel vector agree at every tree edge's endpoints. A nonzero determinant term gives the injection. Bound each factor by its assigned edge's factor and restore unassigned factors.

CHECKED · Alternatively, cut at any \(s\) selected gaps and contract the resulting \(s+1\) intervals. The quotient is connected and needs at least \(s\) distinct crossing edge occurrences. This is Hall's condition. Tied positions are contracted before ordering and loops can be dropped. For old ordered tuples, join their last vertices by a path to ensure connectivity. Multiplying exponential weights adds crossing dampings exactly, and summing positive gap lengths costs at most \(1+1/A_j\) per gap by geometric summation.

## Limits

A crossing at each gap does not suffice. On three vertices the single edge from first to last crosses both gaps but cannot pay twice. The interleaving count and any cost of adding links are separate.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Worth testing for estimates on connected insertions ordered by Euclidean time. After resolving equal times, charge each time sum to an actual decaying link. Kill if the available decay is only in lattice units with inverse rate diverging in the continuum normalization, or if connectedness is obtained by artificial links at uncontrolled price. Open as bookkeeping only.
