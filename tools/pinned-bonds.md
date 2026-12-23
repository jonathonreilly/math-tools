---
name: Pin-uniform concentration by tilting bonds
does: Control a supremum over boundary spins by adding curvature at surface-order entropy cost.
use_when: A disorder symmetry removes a fixed boundary from the sampled bond law.
kind: concentration
field: Edwards–Anderson model
status: proved
checked: CHECKED by Codex — checked the density after changing all incident bonds and balanced the two entropy costs.
source: https://hexagonmath.org/2612.05716v1 — §4, Concentration with arbitrary exterior pins
found: 2026-12-22
---

## Statement

PROVED. Let $P$ be a side-$R$ cube in $\mathbb Z^d$, $d\ge2$. On all nearest-neighbor edges meeting it, including crossing edges, draw iid real bonds with an even log-concave density $p$. At finite inverse temperature $\beta>0$ sample Ising spins inside with weights $\exp(\beta\sum J_{xy}\sigma_x\sigma_y)$ and exterior spins $\tau$ fixed. Put $K_{xy}=J_{xy}\sigma_x\sigma_y$. For any bounded Euclidean $D$-Lipschitz function $H$ of internal $K$, some deterministic $h$ independent of $\tau$ satisfies
$$E_J\max_\tau E_{\sigma|J,\tau}|H(K)-h|\le C_{p,d} D R^{d/2-1/4}.$$

## Why it works

Tilt each bond by $e^{-\epsilon x^2/2}$ with $\epsilon=R^{-1/2}$, calling the product law $Q$. CHECKED. Changing **all** incident signs by the sample turns the partition denominator into the all-plus pinned one. The joint sample marginal of $K$ is proportional to $\prod p_\epsilon(K_e)e^{\beta\sum K_e}/Z^+(K)$. Convexity of $\log Z^+$ gives curvature $\epsilon$. Center at its expectation of $H$. Strong log-concavity via Prékopa–Leindler (CITED) costs $t^2D^2/(2\epsilon)$ in the log moment. Sum both signs over pins for cost $O(R^{d-1})$. Returning to the original law costs at most $|B|\epsilon^2 E J_e^4/8$ in relative entropy for incident edges $B$, by the quadratic exponential upper bound on the negative half-line. Divide by $t$ and optimize.

## Limits

The maximum is inside the disorder average. This gives a mean control and allows a growing unnormalized error. I did not reprove the integral inequality.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct application. Gauge rotations of fixed Wilson bonds do not create iid even log-concave disorder. Averaging over gauges leaves every invariant observable unchanged.
