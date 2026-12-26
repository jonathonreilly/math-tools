---
name: Selective spin rotations with zero total pulse on each axis
does: Realize a common transverse rotation on a finite ensemble while cancelling both signed pulse totals.
use_when: Commutators matter but the linear response of each control must vanish.
kind: construction
field: Quantum control and spin glasses
status: proved
checked: CHECKED here by the bracket interpolation and finite-product reachability argument
source: [Family 281, §5, selective rotations with zero clocks](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/QAOA-attains-the-SK-ground-state-energy-in-the-thermodynamic-first-limit-September-25-2026/QAOA-attains-the-SK-ground-state-energy-in-the-thermodynamic-first-limit-September-25-2026.pdf)
found: 2026-12-22
---

## Statement

PROVED. Given finitely many nonzero vectors $h_j$ in the plane of Pauli $Z,Y$, choose orthonormal axes $P_1,P_2$ there (identified with their Pauli matrices), and let $c_{ja}=h_j\cdot P_a$. Axes can be chosen once so that for each real $\theta$ some finite list $(a_k,\tau_k)$ with $a_k\in\{1,2\}$ and real signed times satisfies
\[
 \sum_{k:a_k=a}\tau_k=0\quad(a=1,2),\qquad
 \prod_k\exp(-i\tau_k c_{j,a_k}P_{a_k})=\exp(-i\theta X)
\]
simultaneously for all $j$, later pulses on the left.

## Why it works

CHECKED. Avoid the finite set of axis angles giving zero coordinates or coincident pairs of squares for inputs other than equal or opposite ones. Adjoin two additive real coordinates recording total times to the product of spin groups. Every bracket has both totals zero. The first bracket gives the $iX$ direction times $c_{j1}c_{j2}$. Double brackets multiply by either squared coordinate up to a common nonzero factor. Interpolate its reciprocal prefactor on the finite list of squared pairs. Opposite inputs require the same value. This produces the desired Lie algebra element. Conjugates of the original generators by reachable words span the generated Lie algebra by differentiation. A finite basis of these conjugates gives a product chart near identity in the connected analytic subgroup. Subdivide the desired one-parameter path to get an actual word.

## Limits

Signed times are necessary for nontrivial zero totals. A vanishing vector makes a nonidentity target impossible. No length or conditioning estimate uniform in a continuous ensemble. I did not verify the paper's moving-packet approximation or circuit-depth costs.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. This separates a nonabelian response exactly from the abelian control, where both zero totals force identity. On a blocked loop, test if a fixed bounded word achieves a uniform response over the local colour distribution. Coefficients approaching zero already kill a pointwise uniform target by continuity. A word identity alone gives no Gibbs or trace comparison.
