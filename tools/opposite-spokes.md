---
name: Exact integration of opposite quaternion spokes
does: Eliminate two pinned-star variables without losing their dependence on the pins.
use_when: Each remaining interaction is linear in a single unit quaternion and the two variables share no face.
kind: algebraic
field: Lattice gauge theory
status: proved
checked: Scan author checked the surviving-channel obstruction
source: [local Bessel comparison](https://github.com/wirkung-research/ym4d-all13/blob/326c0bf008ac64d67ca8c31b33cd79485013601d/paper/Wirkung_4D_Yang_Mills_Existence_And_Mass_Gap_All13_2026.tex#L613-L647) [2026-12-22 L133–135](../reports/arxiv-scan-2026-12-22-astra63.md#L133-L135)
found: 2026-12-22
---

## Statement

Let opposite SU(2) spokes $x,y$ have Haar reference and, after fixing all other links, weight $\exp(\beta(x\cdot J+y\cdot K))$, $J,K$ fixed quaternions. Their integrated weight is $b(\beta|J|)b(\beta|K|)$ for $b(t)=2I_1(t)/t,b(0)=1$.

## Why it works

Orient each field along the first coordinate. Its Haar marginal on $S^3$ is $(2/\pi)\sqrt{1-u^2}du$. Integrate its exponential and multiply the two independent factors.

## Limits

Any common plaquette generally destroys factorization. Vanishing first Haar moments do not kill products. A fundamental matrix entry has mean zero and mean squared modulus $1/2$.

## Tried on

- Yang–Mills mass gap (2026-12-22): Worked for the pinned star. The report found no derivation of the full invariant norm bound by $6(I_2/I_1)^4$. A second orthogonal channel is an immediate adverse test.
