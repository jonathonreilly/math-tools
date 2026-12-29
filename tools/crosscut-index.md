---
name: Exclude extra crossings by an unstable minimizing crosscut
does: Force exactly two equator crossings before solving a geodesic closing problem.
use_when: A symmetry line cuts a Jordan disc and a height function vanishes at all possible connector ends.
kind: rigidity
field: Minimal hypersurfaces
status: proved
checked: Codex checked the weighted index identity, one-sided variation and tree argument by hand.
source: https://doi.org/10.5281/zenodo.25646753 §§2–4, pp. 4–6, Theorem 3.1
found: 2026-12-26
---

## Statement

PROVED. On the part \(A,B>0\) of the round sphere \(A^2+B^2+z^2=1\), give the surface metric \(L^2 g_{\rm round}\) with \(L=AB\). Any simple closed geodesic meets \(z=0\) exactly twice. No reflection symmetry of the curve is assumed.

## Why it works

CHECKED. With \(F=\log L\), round arclength \(l\) and round unit normal \(n\) within the sphere, \(z''+F'z'=-3z\) along a geodesic. Integrate \((Lz')'=-3Lz\) to force both signs. Tangency to the geodesic equator would force coincidence. The equatorial crosscuts of the Jordan interior split it into pieces with tree adjacency. Two or more crosscuts force a piece bordering two of them. Join these disjoint compact segments by a shortest path in its closure.

The sides are geodesic and the transverse corners have angle below \(\pi\). Local convexity by uniqueness of short segments makes the minimizer geodesic, either interior or following one profile side. Take \(z>0\) inside by reflection. For round normal speed \(\chi z\), integration by parts in the index form gives
\[
 I=\int Lz^2\left[(\chi')^2-\chi^2\{(nA/A)^2+(nB/B)^2+(nF)^2\}\right]dl.
\]
Indeed the conformal curvature is \(L^{-2}(3+A^{-2}+B^{-2})\). Expanding \(((L\chi z)')^2/L\) and using the height equation leaves \(F''+A^{-2}+B^{-2}\) as the potential, equal to the displayed squares by spherical coordinate identities. They cannot all vanish where \(z>0\). Cut off over length \(d\) at each end. Since \(z=O(d)\) there, the cost is \(O(d)\). Negative index contradicts minimality even on a side by varying inward.

## Limits

This only reduces the closure problem to two excursions. The global uniqueness claim uses Computational Lemma 10.2. Neither program nor its cell records were replayed.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. No direct use. The planar adjacency tree and a signed height equation have no evident counterpart on the gauge orbit space.
- Classification of embedded minimal hypersurfaces in spheres (2026-12-26) ARGUED. For another orbit weight, compute the residual index potential before building a return map. A sign change breaks this argument.
