---
name: Angular exclusion for heavy product boxes
does: Bound the mass of anchors admitting a second heavy orientation by a power of the angular separation.
use_when: Two vector observations obey one joint anisotropic bound and the preferred axis may depend on the observations.
kind: concentration
field: Geometric measure theory
status: proved
checked: Codex checked the angle estimate, shell summation and power including the logarithm.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026.pdf) §2, hairbrush estimate [TeX lines 374–490](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elliptic-capacity-propagation-and-Fourier-restriction-to-the-sphere-September-24-2026/build/sections/01-geometric.tex#L374-L490)
found: 2026-12-22
---

## Statement

PROVED. Let a subprobability measure have two planar observables. A box tests each in a possibly different translate of the same rectangle of half-lengths $l\ge b$ in the same orientation. Assume every box has mass $\le H l^{1+\kappa}b^{1-\kappa}$, $0<\kappa<1/10$. It suffices to test radii between $w$ and $L$ up to constant factors. A fixed time bin may be part of every test.

Fix a box $C_0$ of radii $L,w$ and write $A=HL^{1+\kappa}w^{1-\kappa}>0$. For every particle $z$ in a measurable subset $S$ of this box, measurably assign another such box $C_z$ containing it, of mass at least $A/\Lambda$, $\Lambda\ge1$. Suppose the acute angle with the original long axis belongs to $[\theta,2\theta]$, $\theta\ge w/L$. Then
$$
 \mu(S)\lesssim \Lambda^2 A (w/(L\theta))^{2\kappa}(1+\log(L/w)).
$$
Ellipses work as well by bounded coverings.

## Why it works

CHECKED. Write $\eta=w/(L\theta)$, $m=\mu(S)$. Measure separation $dL$ by the larger of the two longitudinal differences in the original frame. Anchors within $dL$ of a fixed anchor cost $O(A d^{1+\kappa})$ for $d\gtrsim\eta$. If the assigned boxes meet, projection of the difference onto a normal of the first assigned axis gives $dL\theta\lesssim w+L\gamma$, where $\gamma$ is the angle between assigned axes. Use the component realizing the separation. For $d\gg\eta$, each intersection fits in a box with radii $O(L\eta/d),O(w)$ along the first assigned axis. Its mass is $O(A(\eta/d)^{1+\kappa})$.

Thus each dyadic shell costs $O(A^2\eta^{1+\kappa})$ per anchor, including the innermost by the trivial box bound. For $f=\int_S1_{C_z}\,d\mu(z)$ this bounds $\int f^2$ by $O(mA^2\eta^{1+\kappa}(1+\log(L/w)))$. The enclosing box has width $O(\theta L)$, so its mass is $O(A\eta^{-(1-\kappa)})$. Apply Cauchy–Schwarz to $mA/\Lambda\le\int f$. The difference of powers gives $2\kappa$.

## Limits

The assigned anchor need not be central. Separate marginal bounds may have the wrong exponents. At $\kappa=0$ this comparison has no angular gain. A power loss in heaviness is paid twice. I did not check the full selection of axes at successive lags.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Independent upper bounds on individual holonomies do not supply a joint rectangle law after conditioning on the exterior.
- Higher-dimensional Kakeya maximal estimates — ARGUED, untested. Try joint two-plane projections, checking whether one component witnessing separation controls the other intersection too.
