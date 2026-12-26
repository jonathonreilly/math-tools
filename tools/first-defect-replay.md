---
name: Multiplying first-contact gains by replay on a product space
does: Bound many adaptive first defects without conditioning fresh coordinates on earlier avoidance.
use_when: Each rare test uses at most two new blocks, and conditioning on which test triggers next would bias the new variables.
kind: concentration
field: Kinetic limits and dependent histories
status: proved
checked: CHECKED by Codex by proving the product domination step and testing the shared-variable failure.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Boltzmann-Grad-limit-for-stable-radial-potentials-on-regular-kinetic-intervals-September-23-2026/paper.pdf §§6.4–6.5, chronological exposure and extensive defects (05-exposure.tex)
found: 2026-12-22
---

## Statement

PROVED, product-space step. Suppose a positive measure of configurations of interest is dominated in charts by $A\,d\lambda(\xi)\prod_{i=1}^k d\nu_i(\theta_i)$, with probability factors and $\lambda$ of mass at most one. Cover the event by at most $N$ ordered lists. Each list partitions all $k$ indices into successive blocks $B_m$ of size one or two. On the unrestricted product domain, every configuration of that list must pass tests $A_m$ depending only on $\xi,\theta_{B_1},\ldots,\theta_{B_m}$. For each fixed past assume $\int\mathbf1_{A_m}\,d\nu_{B_m}\le\rho\le1$ with the product law of that block. Then its total event mass over the lists is at most
$$
 AN\rho^{\lceil k/2\rceil}.
$$
One can take the product of distinct bounds on each list before summing.

## Why it works

The content is how to get these tests. Preselect the proposed list and replay only that list. Keep both outputs of a real hidden collision private, only the new output for a noninteracting passage. Unattached groups carry relative coordinates until an already visible anchor installs their common translation. On revelation insert current states and resume the actual equations. Extend this replay to arbitrary inputs, ignoring unlisted hits. Its agreement with the physical paths is needed only up to each listed first hit on that list's own event. Suppress earlier no-hit tests on unrevealed variables. For a two-tree hit fix one entire block first and test the other's free rotation.

CHECKED. Integrating in reverse order removes one test for $\rho$ each time. Earlier tests are independent of the variable being integrated. The source pays a list and chart factor $(pJ)^{Cp}$ for $p$ labels and $J$ fine cells against $\rho=p^C\varepsilon^c$.

## Limits

The separate one-test bound is substantive. If two hits are both the event $U<\rho$ on the same uniform coordinate, the cost is $\rho$, even though both marginals look small. The chart domination cannot hide a growing normalization. I did not check all geometric tube and early-hit gates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, worth trying. In a block description of a winding support hold the exterior fixed and reveal disjoint pairs of interior link sets in a predetermined order. Include every plaquette touching a hidden variable in the private data. Reject the bound if replay needs the hidden holonomy before its own test or if a shared plaquette couples two supposedly independent private sets. CHECKED. The [cap calculation](../work/openai/b24/box-test.md) works with private internal links. Three exterior faces can change the result even where every pair has zero effect. A Wilson-specific estimate with overlapping tests remains open.
