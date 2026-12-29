---
name: Boundary measures certify the limit of holomorphic corrections
does: Computes the best uniform improvement by a polynomial multiplier and restricts where a dual obstruction can live.
use_when: The free coefficient is holomorphic in one disk variable while the constraints also depend on a direction.
kind: comparison
field: Geometric analysis and convex duality
status: proved
checked: CHECKED by Codex — finite separation and support alternative by hand
source: https://hexagonmath.org/2612.09710v1 §9 What the holomorphic tests can detect
found: 2026-12-28
---

## Statement

PROVED. Let $D$ be a closed complex disk of positive radius and $V$ a nonempty compact metric space. Let $\Phi$ real and $d$ complex be continuous on $D\times V$, respectively harmonic and holomorphic in the interior disk variable. Then
$$\sup_{f\in\mathbb C[z]}\min_{D\times V}(\Phi+\Re(fd))
=\min_{\nu}\int\Phi\,d\nu,$$
where $\nu$ runs over boundary-product probability laws on $\partial D\times V$ with $\int z^k d(z,v)\,d\nu=0$ for every $k\ge0$. An empty feasible set gives $+\infty$. The projection of the complex measure $d\,\nu$ to the circle is zero or supported on the entire circle.

## Why it works

CHECKED. The harmonic minimum principle and integration give the upper bound. Below the right side, compactness already excludes the sublevel with finitely many moment conditions. Separate the convex hull of those real and imaginary moments and the objective from the downward ray at zero moments. The objective coefficient is nonnegative. If zero, perturb upward using compactness, then normalize. The separating coefficients are the desired polynomial. For the support test expand the Cauchy transform at infinity. A proper closed subset of a circle has connected complement and area zero, so the transform vanishes almost everywhere and distributional differentiation gives the zero measure.

## Limits

Exact duality needs the whole family of moment constraints. A truncated dual gives an upper bound only on the corresponding degree-limited primal. Full support does not imply positivity of the projected complex measure. The numerical minimization in the source was not checked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open for a proposed disk of source deformations. First test harmonicity of the actual margin and find a boundary mixture annihilating the multiplier at each position. Such a law obstructs even unlimited degree. A logarithm across a partition zero fails the harmonicity test.
- Filling area conjecture (2026-12-28). ARGUED, open. If contact positions miss an arc, test cancellation separately over each position before increasing the degree.
