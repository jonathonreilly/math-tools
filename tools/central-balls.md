---
name: Simultaneous ball domination at graph centers
does: Certifies a lower bound for every decreasing distance score at the same vertex and identifies equality for strict scores.
use_when: Different kernels are being optimized over the same connected graph.
kind: comparison
field: Extremal graph theory
status: proved
checked: CHECKED by Codex for the center move, the two-branch case and the rung counts.
source: https://hexagonmath.org/2612.07646v2 §4, Theorem 4.2, pp. 9–10
found: 2026-12-28
---

## Statement

**PROVED.** For a connected simple graph on \(n\ge3\) vertices and any vertex \(u\) minimizing eccentricity, at least \(\min(2j,n-1)\) other vertices lie within distance \(j\) for every integer \(j\ge1\). Thus for every nonincreasing \(f:\{1,\ldots,n-1\}\to\mathbb R\),
\[
\sum_{v\ne u} f(d(u,v))\ge\sum_{i=1}^{n-1} f(\lceil i/2\rceil).
\]
For strictly decreasing \(f\) the maximum score over vertices equals this bound iff the graph is a path or cycle.

## Why it works

**CHECKED.** A singleton level \(i\) strictly between the center and radius \(r\) would force every farther shortest path through its sole vertex. Moving one step toward it decreases the far distances and makes nearer ones at most \(i\le r-1\), impossible. Sum the resulting ball bounds against the nonnegative first differences of \(f\).

In equality the center has two vertices per level through \(m=\lfloor(n-1)/2\rfloor\), plus one last vertex if \(n\) is even. Write \(A,B\) for vertices reached on shortest paths through the two first neighbors. If the first double level contained in one branch, say \(A\), is \(j\), then all later vertices are in \(A\) and each earlier double level contains exactly one in \(A\). Moving to its first neighbor keeps the ball bounds and gains one at radius \(j-1\) by counting the first \(j-2\) levels, one vertex at \(j-1\) and two at \(j\), exchanging the neighbor for the old center.

Otherwise there are two disjoint arms with only same-level rungs possible, and any last singleton is attached to one or both ends. A rung at \(i<r\) gives a cycle through the center of size \(2i+1\). From the rung endpoint on the longer continued arm count at least
\(\min(2j,2i)+\min(j,r-i)+\min(j-1,m-i)\)
other vertices. This meets the bound for every \(j\) and beats it at radius one. Only paths and cycles remain, and both meet the maximum.

## Limits

**CHECKED.** The move uses unit edges and minimum eccentricity. For non-strict scores equality need not determine the graph. The score inequality allows negative values.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct use. Ball counts alone would treat a massless model on the same lattice identically.
