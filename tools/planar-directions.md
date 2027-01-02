---
name: Finite directions and two laminations for a planar hull
does: Replace a continuum of allowed directions by boundary and data lines or by two rounds of segments after a boundary hull.
use_when: A planar constraint is convex only along a union of lines and sectors.
kind: local-to-global
field: Directional convexity
status: proved
checked: CHECKED by hand, separating quadratic and necessity of a second step
source: https://arxiv.org/pdf/2612.35748v1 Theorems 1.1 and 1.3, §§3–5, especially pp. 9–11 and 19–21
found: 2026-12-26
---

## Statement

PROVED ([Theorems 1.1, 1.3](https://arxiv.org/pdf/2612.35748v1#page=1)). For a closed origin-symmetric semialgebraic cone \(D\subset\mathbb R^2\) spanning the plane, define \(H_D(A)\) by all inequalities \(f(x)\le\max_A f\) for real functions convex on lines in directions \(D\). For nonempty finite \(A\) and proper \(D\), form \(E\) from the boundary lines and the lines spanned by all nonzero differences in \(D\) of points in \(A\). Write \(L(S)\) for the union of closed segments with endpoints in \(S\) and difference in \(D\), including singletons. Then
\[
 H_D(A)=H_E(A)=L(L(H_{\partial D}(A))).
\]
For nonempty compact \(A\), each point of \(H_D(A)\) is witnessed by a subset of size at most three when the complement has at most two components, five otherwise. Both universal numbers are sharp in their respective cases.

## Why it works

PROVED. Cut the finite line arrangement until all convex corners are data points. A CITED finite-direction characterization identifies the remaining polygon. For a connected hull the first lamination connects the boundary hull components. In the forbidden split case two groups would sit in opposite forbidden sectors with signed coordinates \(u,v\) both positive on one and both negative on the other. CHECKED \((\delta-uv)_+\) is directionally convex since \(u'(d)v'(d)\le0\) on allowed lines. For small positive \(\delta\) its zero set separates the groups, impossible. One more round fills a connected compact set's finite-direction hull. The witness bound separately deletes points unnecessary for both surrounding the target and retaining connectivity.

## Limits

Start with the functional boundary hull, not raw data. CHECKED for \(D=\{xy\ge0\}\), the points \((0,0),(1,2),(2,1)\) give only two slanted segments in the first round from the data, but the vertical between \((1,1/2)\) and \((1,2)\) appears next. I did not recheck all permutation cases or the compact approximation.

## Tried on

- Morrey's rank-one convexity problem (2026-12-26) — ARGUED use as a filter on planar matrix slices. A witness of size at most five for hull membership need not be a gradient Young measure. Check the latter condition separately.
- Yang–Mills (2026-12-26) — ARGUED no identified two-parameter inequality with the requisite direction cone. A difference of convex log partitions need not have it.
