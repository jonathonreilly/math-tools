---
name: Depth from reflected caps and integrated turning
does: Bound every initial half-plane area at the extinction point of a convex planar curve.
use_when: A moving convex set has a reflection principle and an exact curvature budget.
kind: bound
field: Curve shortening flow
status: proved
checked: Codex checked the reflected height range, time integration and area factor
source: https://arxiv.org/pdf/2612.40253v1 Theorem 1.2 and §3 pp. 6–7
found: 2026-12-26
---

## Statement

PROVED · For a smooth embedded closed convex plane curve evolving by inward normal speed equal to curvature, let \(K_t\) be its enclosed body and \(p\) its extinction point. Every closed half-plane containing \(p\) captures strictly more than \(1/16\) of the area of \(K_0\). The minimum fraction over directions is also strictly greater than \(1/16\).

## Why it works

Put \(p=0\), choose the vertical direction, let \(h=\max_{K_0}y\), and use the fixed strip \(|y|<h\). If turning inside it were below \(\pi/2\) at a positive time, the top arc over \(y=-h\) would be a graph since all its normals have positive vertical component. The whole body inside the strip would instead contribute \(2\pi\). With current maximum \(H<h\), choose \((H-h)/2<\eta<0\). CHECKED · Reflecting the cap above \(\eta\) gives heights at least \(2\eta-H>-h\) and strictly below the upper graph. CITED · Reflection comparison would force \(p_y\le\eta\), impossible.

CHECKED · Integrate the inward speed in that strip until extinction at \(T\). The area lost is at least \(\pi T/2\), strictly larger since eventually the whole curve is in the strip. The total is \(2\pi T\). Midpoints with an initial highest point map this initial strip piece into the positive cap with area factor \(1/4\). Compactness and continuity in direction preserve strictness.

## Limits

Reflection may fail for position-dependent speeds. I did not reprove comparison or the flattening-triangle upper example. The paper's conjectured sharp constant is 1/4.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use. Lattice reflection positivity does not supply a comparison principle for moving caps.
- Quarter-depth conjecture (2026-12-26) · ARGUED · Open in §1. The two factors of four identify where improvement is needed. Even a full strip estimate cannot beat 1/4 with this midpoint map.
