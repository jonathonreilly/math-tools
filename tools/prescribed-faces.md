---
name: Exact simplicial faces by a strict perspective penalty
does: Realize a compact hereditary family on a line as the entire positive-dimensional proper face list.
use_when: Moment-curve supports expose desired simplices but undesired chords must also be ruled out.
kind: construction
field: Convex geometry
status: proved
checked: Codex checked the strictness argument, feasibility and the active constraint at a relative interior point.
source: https://hexagonmath.org/2612.09427v1 §2 strict penalty and moment-curve construction, lines 354–489. Also https://hexagonmath.org/2612.09428v1 lines 1146–1179 for edges
found: 2026-12-29
---

## Statement

**PROVED.** Let \(X\subset\mathbb R\) be nonempty compact, k≥2, and let S be a Hausdorff-closed family of nonempty subsets of X of size ≤k, containing all singletons and closed under nonempty subsets. There is a full-dimensional compact convex body in \(\mathbb R^{2k}\) with X embedded among its extreme points. Its nonempty proper faces are precisely the simplices on S and additional singleton extreme points. Every such face is exposed.

## Why it works

**CHECKED.** Scale X into [0,1/4]. Put d=2k, \(v(t)=(t,\ldots,t^d)\), L=d². In the unit ball impose for each k-tuple a with support in S, allowing repetitions,
\[
 p_a(x)+\frac{\mathrm{dist}(x,A_a)^d}{2L^d(2-\|x\|^2)^{d-1}}\le0,\quad
 A_a=\mathrm{conv}\{v(a_i)\},\quad p_a(v(t))=-\prod_i(t-a_i)^2 .
\]
The last identity defines an affine functional by expansion. At distance m in parameter from the nearest root, the penalty costs at most \(m^d/2\) on the curve for \(t\in[0,1]\) inside the ball. The point t=1/3 has uniform slack. Each simplex is exposed by \(p_a\).

The perspective \(r^d/u^{d-1}\) is convex and strictly decreasing in u for r>0. Strict concavity of \(2-\|x\|^2\) forces strict inequality on any open chord unless both ends belong to \(A_a\). A relative interior point of a nonsingleton face has an active constraint by compactness. Extend each chord through it to see the face lies in that simplex. Heredity handles all subfaces. Outside the union a support of an active individual sublevel set has a unique contact by strictness, as does a ball support.

## Limits

Closedness prevents a missing limiting constraint. Extra isolated-from-edges extreme points are allowed. The dimension is worst-case sharp by Radon on 2k+1 marked points with all supports allowed. I did not verify the effective inverse estimates.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. Realizing arbitrary incidence does not preserve reflection positivity or a transfer spectrum.
