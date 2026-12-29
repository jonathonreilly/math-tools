---
name: Reciprocal Jacobi decay at singular ends
does: Prevent a bounded numerator divided by a positive Jacobi field from attaining a positive supremum at a singularity.
use_when: A maximum principle is obstructed by a singular minimizing hypersurface with possibly nonunique tangent cones.
kind: rigidity
field: Minimal hypersurfaces
status: proved
checked: Codex checked the reciprocal inequality, radial monotonicity and necessity of nonflatness.
source: OpenAI math [260.11 §4, Jacobi fields near the singular locus](https://github.com/openai/math/blob/25d68c071b/preprints/Equality-and-rigidity-in-the-spacetime-Penrose-inequality-September-27-2026/paper.pdf) and [260.02 §8, positive Jacobi fields at singular ends](https://github.com/openai/math/blob/25d68c071b/preprints/A-Charged-Reduction-of-the-Spacetime-Penrose-Inequality-in-Spatial-Dimensions-at-Least-Four-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Let $\Gamma$ be the compact support of the perimeter of a set in a smooth Riemannian $(k+1)$-manifold, locally perimeter minimizing in an open neighborhood of the whole support, without an obstacle there. Let $\Sigma$ be a connected regular component. Every smooth positive solution
\[
 \Delta_\Sigma\varphi+(|A_\Sigma|^2+\operatorname{Ric}(\nu,\nu))\varphi=0
\]
has $\inf_\Sigma\varphi>0$ and tends to $+\infty$ on every sequence approaching $\operatorname{sing}\Gamma$. The cone lemma used here says that a bounded smooth nonnegative $z$ on the regular part of a nonflat multiplicity-one perimeter-minimizing boundary cone in $\mathbb R^{k+1}$ satisfying $\Delta_Cz\ge |A_C|^2z$ vanishes.

## Why it works

**PROVED** Apply a scale-uniform submean estimate to $(1-\varphi/\delta)_+$, zero on other regular components. Its Laplacian is bounded below by minus a Ricci bound. Choose the ball radius first and then use dominated convergence on a finite cover as $\delta\downarrow0$. This bounds $z=1/\varphi$. Dilate about a fixed singular limit point at four times the distance of a bad sequence to that point. The Ricci error scales away. Regular-patch limits vanish by the cone lemma. Small measure of the omitted singular neighborhood gives $L^2$ convergence, then the submean estimate reaches the bad points.

**CHECKED** $\Delta z=(|A|^2+\operatorname{Ric}(\nu,\nu))z+2|\nabla\varphi|^2/\varphi^3$. In log radius $s$, the integral $q$ of a cone limit over the link satisfies $q''+(k-2)q'\ge0$ after removing capacity cutoffs. For $k\ge7$ a negative derivative after mollification would grow exponentially backwards in magnitude, contradicting boundedness. Thus positive link mass persists. Averaging $s$ on $[T,2T]$ with a smooth normalized weight costs $O(1/T)$ in the equation. Testing the limiting link inequality forces any positive component to be flat. The paper's flat-link argument excludes this.

## Limits

**CITED** Regularity, density bounds and multiplicity-one compactness for minimizing boundaries. I did not reprove capacity removal, the submean estimate or the flat-link argument. A plane admits $z=1$. A stationary varifold alone need not supply the required compactness. No quantitative rate is obtained.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Applied to a critical rescaling, a single nonzero bounded mode of the limiting operator would kill the Liouville step. A scalar positivity theorem for that operator is missing.
- **ARGUED** High-dimensional Penrose equality with singular competitors (2026-12-28) — Worked in the manuscripts for bounding the focusing quotient on a regular component. The obstacle must already be absent there.
