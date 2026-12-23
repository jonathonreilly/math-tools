---
name: Exit set of incompatible rulings
does: Rule out a cylindrical disagreement region by forcing its exits into a negligible projection.
use_when: Rigidity holds only off a rectifiable singular set and every disagreement ruling ends there.
kind: rigidity
field: Lorentzian convex geometry
status: proved
checked: CHECKED by Codex — checked the area-formula contradiction and the smooth-frame sign, not the singular BV decomposition.
source: https://hexagonmath.org/2612.05734v1 — §§4–5, Positivity of the measure and Elimination of disjoint Gauss images, steps 1–5
found: 2026-12-22
---

## Statement

PROVED (exit argument with geometric inputs exposed). In Minkowski three-space of signature $(-,+,+)$ fix a spacelike unit $e$ and a linear coordinate $x$ killing $e$. On a metric surface take two locally Lipschitz parametrizations $\varphi_i$ and a countably rectifiable curve set $J$. Suppose a Borel set of exits $E$ in a compact patch lies in $J$ up to a length-null set. At almost every such exit the two derivatives along the same unit tangent to $J$ coincide, and the common tangent image is orthogonal to two distinct future unit timelike normals $n_1,n_2\in e^\perp$. Then $(x\circ\varphi_1)(E)$ has length zero. Thus no strip of parallel rulings in direction $e$ with an interval of transverse coordinates can have all its exits there.

## Why it works

CHECKED. The normals span the Lorentzian plane $e^\perp$. The common tangent image is parallel to $e$, so the tangential derivative of the coordinate vanishes. The one-dimensional area formula (CITED) kills its image, including the null remainder by local Lipschitz continuity. In the paper a null support plane forces each ruling to exit in finite distance. Some bounded-length subfamily has a positive measure of transverse coordinates by countable exhaustion. The limiting normals persist at the exit. Once the Gauss images meet, at least one surface has multiple normals there.

The preceding smooth divergence calculation exploits that the cross pairing of orthonormal frames has singular values $\cosh\delta,1$ at normal separation $\delta$. Subtracting the weighted trace from $\cosh\delta$ times the sum of nonnegative principal curvatures gives a nonnegative density.

## Limits

The equality of tangents across jump sets and the exclusion of a Cantor contribution are substantive earlier steps. I did not verify the complete BV blow-up or the final translation-rigidity argument.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No use seen for the Wilson pressure. The proof needs a common ruling direction and one-dimensional rectifiable exits.
