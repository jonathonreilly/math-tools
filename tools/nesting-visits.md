---
name: Positive nesting expansion of a phased visit
does: Convert a signed vertex insertion into a monotone sum of nested polygons in a finite domain.
use_when: A path observable changes sign after domain deletion and returns close a simple loop.
kind: local-to-global
field: Planar statistical mechanics
status: proved
checked: Codex checked the two repeat phases, the missing vertex weight and the terminal ratios. No continuum interpretation was checked.
source: 237.09 finite visit recursion https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-vacuum-representations-and-bridge-mass-for-honeycomb-walks-September-26-2026/build/sections/visit-recursion.tex#L1-L122 · 237.08 visits in filled sets https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Disk-transfer-representations-and-confined-bridge-mass-September-26-2026/build/sections/visits.tex#L1-L149
found: 2026-12-22
---

## Statement

**PROVED** Let \(D\) be a finite set of honeycomb vertices containing every vertex strictly inside any simple polygon of its induced graph, \(v\in D\). Ports bisect edges leaving \(D\). Sum over simple paths joining ordered distinct ports through \(v\), counting each visited vertex once, with signed total turn \(W\) including endpoint turns. Set \(x=(2\cos(\pi/8))^{-1}\), \(s=3/8\), \(T_D(v)=\sum x^{|\gamma|}e^{isW}\). For unoriented simple cycles \(P\) in \(D\), write \(P^\circ\) for strict interior vertices and \(\tau_v\) for the counterclockwise turn at \(v\). Then
\[
 T_D(v)=3+\sum_{P\ni v}2x^{|P|-1}[-\cos(s(2\pi-\tau_v))]
        +\sum_{v\in P^\circ}2x^{|P|}T_{P^\circ}(v).
\]
Thus \(T_D\) is real, positive, increasing under filled inclusions and comparable to \(\sum_{f\sim v}Z_D(f)\), over the three incident faces. Here \(Z_D(f)\) counts vertex-disjoint collections of cycles enclosing the face center with product weight \(2x^{|P|}\) per cycle, including the empty collection.

## Why it works

**CHECKED** The two turn weights sum to one. Stop at the first repeated vertex before paying for it twice. From a boundary port a stem must attach from outside by filling. The two loop orientations cancel since \(\cos(4\pi s/3)=0\), even after marking a visit. Reverse first-arrival prefixes. Starting instead on the three edges at \(v\) gives total three. A direct return lacks the original turn and weight at \(v\). A repeat enclosing the starting point attaches from inside and has phases \(e^{\pm8\pi i s/3}=-1\). Move these terms across the identity. Iteration orders enclosing cycles from outside in. At most one cycle touches \(v\), with \(m=1,2\) incident centers inside. Its ratio to the corresponding face count is \(-\cos(5\pi/8)/(xm)\) for \(m=1\) or \(-\cos(7\pi/8)/(xm)\) for \(m=2\). Both are fixed positive constants.

## Limits

In convex domains on admissible lattice cuts one has \(|W|\le\pi\), so the positive path mass \(A\) satisfies \(\cos(3\pi/8)A\le T_D\le A\). Filling alone ensures positivity of the sum. It gives no termwise phase bound and does not force a particular terminal wall.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. The first-repeat decomposition requires both a trivalent continuation and planar separation. At a four-dimensional intersection the inside and outside cases have no such meaning.
- Convergence of critical self-avoiding walks to SLE₈⁄₃ (2026-12-22) — ARGUED, open. A possible route to estimates of the occupation measure, provided one can control marked visits with prescribed ends.
