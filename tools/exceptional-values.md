---
name: Sobolev recovery from countable exceptional level sets
does: Extend finite energy through a closed set by controlling the multiplicity of exceptional values.
use_when: The size of an exceptional set is inaccessible but the image under a limiting map has finite length.
kind: local-to-global
field: Geometric function theory
status: proved
checked: Codex checked the two Fubini steps and the oscillation estimate by hand.
source: https://hexagonmath.org/2612.07524v1 §5, Lemmas 5.1 and 5.3, pp. 11–12
found: 2026-12-27
---

## Statement

**PROVED** Let W be an open axis-parallel rectangle in the plane, E relatively closed, u continuous and real on W, locally W^{1,2} on W∖E with ∫_{W∖E}|Du|² < ∞. If E ∩ u⁻¹(y) is countable for almost every real y, then u is locally W^{1,2} throughout W and Du = 0 almost everywhere on E.

## Why it works

**CHECKED** Inside any compact subrectangle R consider the compact image of E ∩ R by (x,y) ↦ (y,u(x,y)). Almost every section at fixed value of u is countable. Fubini twice gives a null set of exceptional u-values on almost every horizontal line. On such a line use absolute continuity away from E and integrability of the derivative. For any compact interval I the interval u(I) is covered by the null image and the images of countably many complementary intervals. Hence its length is at most ∫_{I∖E}|∂₁u|. Summing over disjoint intervals gives absolute continuity, and differentiation gives zero derivative on E almost everywhere. Repeat vertically and apply the Sobolev characterization by lines.

**PROVED** To supply the hypothesis for a coordinate of a map on a compact exceptional set, finite length of the map's image and only countably many multiple image points suffice. Covers with uniformly bounded sum of diameters give an integrable lower limit of slice counts by Fatou. Discard the coordinates of the multiple points.

## Limits

**CHECKED** A Cantor staircase constant in the second coordinate defeats the conclusion if countability is dropped. The paper’s connected-fibre analysis providing countability was not independently checked.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. A trace on a cut has many variables. Even a scalar projection of the exceptional configurations can have uncountable level sets throughout an interval.
