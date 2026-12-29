---
name: Three-layer crossing tests and a second-generation witness
does: Locate exceptional new segment crossings by rays and certify another iteration with a symmetry orbit.
use_when: Segment endpoints occupy three parallel planes and projected line crossings may be skew in space.
kind: construction
field: Discrete geometry
status: proved
checked: Codex checked the ray parametrization, orbit witness and circle branch by hand.
source: https://doi.org/10.5281/zenodo.25646535 §§1–3, pp. 1–3, Theorem 1 and Lemmas 1–2
found: 2026-12-26
---

## Statement

PROVED. For finite \(P\subset\mathbb R^3\), let \(T(P)\) contain proper interior crossings of nonparallel segments spanned by \(P\), with all currently occupied points removed. Suppose heights are \(1,0,-1\). For a full segment from upper point \(A\) to lower \(C\) and a partial segment from upper \(B\) to middle \(M\), use planar coordinates and \(G=(A+C)/2\). A proper crossing in the upper open slab occurs exactly for
\[
 A\ne B,\qquad M=G+t(A-B),\quad t>0.
\]
If \(P\) is invariant under quarter turn \(R\) about the vertical axis and reflection across the middle, any \((p,h)\in T(P)\) with \(p\ne0,\ 0<h<1\) gives four points in \(T^2(P)\) provided \(((p+Rp)/2,0)\notin T(P)\).

For the eight cube corners \((\pm1,\pm1,\pm1)\) and middle orbit of \((x,y)\), \(x\ge y\ge0,\ x>0\), survival through two steps is equivalent to at least one of
\(y=0,\ x=y,\ x=1,\ y=1,\ x-y=1,\) or \((x-1)^2+y^2=1\) with \(x>1\).

## Why it works

CHECKED. At equal height \(h\), equate \(hA+(1-h)G\) and \(hB+(1-h)M\), giving \(t=h/(1-h)\). For the witness cross the segments from \((p,\pm h)\) to \((Rp,\mp h)\). Their midpoint is shared and unoccupied. Rotate it.

In the cube case the first middle crossings lie in \(\{-1,0,1\}^2\). With \(A=(1,1)\) the ray fixes one coordinate at 0 or 1, or increases both equally. Two partials require parallel projected differences. The remaining way to add a grid corner is a side chord, with equation \((x-y)X+(x+y)Y=x^2+y^2\). At a corner strict interior requires \(x^2+y^2>2\), excluding \(2y\) as the right side and leaving \(2x\). Away from all branches the remaining octahedron and its occupied center have no new crossings.

On the axis or diagonal the first upper crossing projections can be taken as \((b,b)\) or \((2c,0)\), with \(b=x/(2+x),c=x/(1+x)\). On the other linear branches take \(p=(1,h)\) using the ray. All give off-grid midpoints. On the arc, in the middle plane of \(T(P)\), join \((1,1)\) to \((-1,0)\) and \((0,1)\) to \((0,-1)\). They cross at \((0,1/2)\).

## Limits

Only two steps. Old points can return after a generation. No tolerance for near misses and no numerical sample replay.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use. This is a finite incidence problem with an exact occupancy exclusion.
