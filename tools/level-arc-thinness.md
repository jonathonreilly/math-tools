---
name: Thin sides from an ambient inradius bound
does: Turns a bound on distance to the boundary of a polygonal disk into a bound on distance to its other sides.
use_when: A curvature count controls deep points but the closest boundary point could be on the starting side.
kind: decay-and-gaps
field: Metric geometry
status: proved
checked: Codex verified the level-set pairing and obtained the factor three by allowing arbitrary interpolation accuracy.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/a-torsion-free-hyperbolic-group-that-is-not-residually-finite-September-23-2026/paper.pdf §4.1, uniform thinness of reduced diagrams and §3, angular count
found: 2026-12-28
---

## Statement

**PROVED** in the paper’s diagrams with bound $10(A+1)$. **CHECKED** sharper standalone version. Let a finite triangulated closed topological disk lie in a metric space with continuous inclusion. Its boundary is the union of a geodesic $[a,b]$ in the ambient distance $d$ and a complementary arc $Q$ meeting it only at the endpoints. Assume the given side is polygonal in the triangulation (allow subdivision) and every point of the disk has ambient distance $\le A$ to its boundary. Then $d(p,Q)\le3A$ for every $p\in[a,b]$.

## Why it works

**CHECKED.** Suppose $R=d(p,Q)>3A$. Subdivide with $p$ a vertex. Approximate distance from $p$ uniformly by linear interpolation within $\varepsilon<(R-3A)/3$, exactly on the geodesic side using arclength there (or choose boundary parameters by arclength before triangulating). Choose a nonvertex level $2A+\varepsilon<t<R-A-\varepsilon$. It meets the boundary exactly twice, straddling $p$. Linear segments pair across internal edges, so a single arc joins those points. Every point $y$ on it has $d(p,y)>2A$ and $d(y,Q)>A$. Thus it is within $A$ of the geodesic side. Somewhere on the arc $d(a,y)=d(a,p)$ by continuity. A closest point $z$ on the side then satisfies
\[
 d(z,p)=|d(a,z)-d(a,p)|\le d(z,y)\le A,
\]
a contradiction. A boundary reparameterization extends over the disk by radial extension in a disk chart.

**PROVED** input in §4.1. For a simple Euclidean diagram polygon with at most three ambient geodesic sides, interior angles around vertices at least $2\pi$, and excess at least $\eta>0$ at marked interior vertices, Gauss–Bonnet bounds their count by $\pi/\eta$. If every point deeper than $M$ lies within $M$ of one of those vertices, the distance-to-boundary function covers an interval starting at zero. Each such ball covers length at most $2M$ of the interval, giving $A=M+2M\pi/\eta$.

## Limits

A disk and the same distance in both hypotheses matter. A general metric graph may have only its boundary cycle with no filling. For intersecting triangle sides isolate a simple subdisk first. I did not check every diagram surgery or the passage from intrinsic diagrams to a Cayley graph.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** A planar Wilson surface can have arbitrarily wide flat interiors with no angular excess. The required inradius hypothesis already fails there.
- **ARGUED · Quantitative hyperbolicity (2026-12-28), untested.** Test whether a filling controls ambient distance to its entire boundary on each simple subtriangle before estimating individual sides.
