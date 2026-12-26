---
name: Antipodal distance profiles
does: Embed a finite metric in a convex set with affine distances to its original points and exact outward as well as inward radial motion.
use_when: An argument costs shell widths by lengths of paths and needs to expand balls around fixed centers.
kind: comparison
field: Metric geometry
status: proved
checked: CHECKED by Codex by a coordinate calculation and the endpoint triangle cases.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-polynomial-time-construction-of-strong-thin-trees-September-23-2026/paper.pdf §2, doubled distance profiles and geometric transfer
found: 2026-12-26
---

## Statement

**PROVED.** For any nonempty finite metric \((S,d)\) and \(R>2\operatorname{diam}S\), there is a polytope \(Q\subset\ell_\infty^{2|S|}\) containing an isometric copy \(c_x\) of \(S\) and points \(c_x^-\) such that the two distances from \(q\in Q\) to \(c_x,c_x^-\) are affine in \(q\) and sum to \(R\). For any \(u\in[0,R]\) one can move from \(q\) to a point at radius \(u\) around \(c_x\) by a segment in \(Q\) of length exactly \(|u-\|q-c_x\||\).

## Why it works

Make two copies of \(S\) with same-copy distances \(d\) and opposite-copy distances \(R-d\). **CHECKED.** Two cross distances dominate a same-copy distance since the original perimeter is at most \(3\operatorname{diam}S<2R\). The other mixed inequalities reduce to the original triangle inequalities. Send each doubled point \(a\) to its vector \(c_a\) of distances to all doubled points. For \(q=\sum_b t_bc_b\) in the hull,
\[
 \|q-c_a\|_\infty=\sum_b t_b \widehat d(a,b)=q_a .
\]
Convexity gives the upper bound and coordinate \(a\) attains it. Opposite coordinates sum to \(R\). Interpolate toward the positive or negative copy according to the desired direction. The radius is affine with slope of absolute value one in arclength.

## Limits

Only designated centers have this property. The ambient norm need not preserve Euclidean spectral tests. For a pseudometric identify zero classes for the embedding while keeping all labels for counting. I did not check all subsequent applications to shells in the hierarchy.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** For a finite net of gauge orbits, interpolated profiles generally leave the set of realizable fields. Test a single radial interpolation against the group constraints before using it to transport measure.
