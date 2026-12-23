---
name: Sequential forcing in a common order
does: Remove all disjoint-path correlations from a witness second moment and price intersections alone.
use_when: Many overlapping positive events are being summed under an attractive dependent law.
kind: comparison
field: Dependent percolation
status: proved
checked: CHECKED by Codex — verified the disjoint identity without monotonicity, the intersection comparison and the likelihood cost.
source: https://hexagonmath.org/2612.05723v1 — §3, Sequential forcing and The price of forcing, §5, Summing the collisions
found: 2026-12-22
---

## Statement

PROVED. Let $\mu$ have full support on finitely many ordered binary spins, with prefix probabilities $q_i=\mu(X_i=+\mid X_{<i})$ increasing in the past. For $A$ define $U_A=\prod_{i\in A}1_{\{X_i=+\}}/q_i$. Then $P_A=U_A\mu$ is a law. With $I=A\cap B$ and $R_I=\mu(\cdot\mid I+)$,
$$E U_AU_B=E_{P_{A\cup B}} U_I\le E U_I^2=
\frac{E_{R_I}(dP_I/dR_I)^2}{\mu(I+)}.$$
For disjoint sets the left side is exactly one even without monotonicity. If $u_i=R_I(X_i=+\mid X_{<i})$ and $|\log(u_i(1-q_i)/(q_i(1-u_i)))|\le2h_i$ off the pins for every compatible past, the numerator is at most $\exp(\sum_{i\notin I}h_i^2)$.

## Why it works

CHECKED. Replacing just the pinned conditional kernels by deterministic plus draws gives the density. Multiply two products and cancel the shared factors once. Common uniforms couple the union-forced sample above the intersection-forced one, and on the forced event $U_I$ decreases. For the likelihood, the off-pin conditional squared cost is $q_i^2/u_i+(1-q_i)^2/(1-u_i)$, at most $\cosh^2 h_i\le e^{h_i^2}$. Integrate from last to first. In the application expand the excess weights $W-1$ only at collisions, and sum intervening free runs by a Green kernel.

## Limits

Different reveal orders lose the product identity. A large tilt can overwhelm transience. The six-dimensional numerical contraction was not verified.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Open. Force coarse events of positive Haar probability, in the same link order for both witnesses. The disjoint identity survives. First check a single common pin after two different preceding forced sets. If inverse conditional probabilities increase, the attractive bound fails and one needs a new overlap estimate. Exact group elements cannot be pinned by these densities.
