---
name: Matrix-weighted transport estimate for isotropic measures
does: Avoid a dimension-dependent maximal metric eigenvalue in a Poincaré estimate.
use_when: The measure is Euclidean log-concave and the large metric directions vary with position.
kind: bound
field: Convex analysis
status: proved
checked: none
source: 2612.30976 [Emanuel Milman, Theorem 1, Proposition 2, Lemma 5 and §5](https://arxiv.org/pdf/2612.30976#page=2) [2026-12-21 L204–217](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L204-L217)
found: 2026-12-21
---

## Statement

For an isotropic log-concave probability $\mu$ on finite-dimensional Euclidean space (mean zero, covariance identity) and smooth square-integrable $f$ with finite gradient energy, $\operatorname{Var}_\mu f\le161\int|\nabla f|^2d\mu$.

## Why it works

Use a convex potential whose gradient pushes $e^{-\phi}dz$ to $\mu$ and $\tau=D^2\phi$. In smooth approximation bound $E\operatorname{tr}(\tau F^2)$ by $80(\mathcal E(F)+E\|F\|_{\rm HS}^2/8)$ for symmetric fields with metric Dirichlet energy $\mathcal E$. Stationarity symmetrizes multiplication by $\tau$ and transport cancels metric derivatives. Testing on the mean yields $\lambda/8-1\le\sqrt\lambda$ for the optimal constant. Apply matrix Kato to the square root of summed derivative squares and Bochner, then vector embedding and duality cost $2\cdot80+1$.

## Limits

Taking the maximum eigenvalue first may cost order $\log n$ even for product exponentials. The metric cancellation needs the transport identity.

## Tried on

- Yang–Mills mass gap (2026-12-21): Failed as direct input on Wilson products. The log tilt along a great circle is $H\cos t$ with changing curvature. Directional bookkeeping survives in [conditional differences](mixed-redraw.md).
