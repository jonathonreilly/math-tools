---
name: Extracting a holonomy quartic by winding and exchange
does: Compute the leading quartic after eliminating a massive winding mode and separate connected from exchange terms.
use_when: A mode becomes light, trace topology matters, and the first nontrivial coefficient mixes loop orders.
kind: computation-to-proof
field: Thermal gauge theory
status: conditional
checked: Codex checked the square completion and the connected expansion. The three-loop sums and regulator matching remain numerical inputs.
source: https://hexagonmath.org/pdf/2611.00175v1 §§5.1–5.4, (44)–(48), §§6.2–6.6 and §9
found: 2026-12-22
---

## Statement

**PROVED** (formal coefficient identity). Use action per $N^2$ at fixed holonomy $U$, $u_j=\operatorname{tr}(U^j)/N$, $u_{-j}=\bar u_j$. Assume the free quadratic cost for $u_2$ is $A_2|u_2|^2/2$ with $A_2>0$, and the only exchange into $|u_1|^4$ at order $g^4$ comes from $G c_3(u_1^2\bar u_2+\bar u_1^2 u_2)$, $G=2\beta g^2$, $c_3$ real. In the free twisted trace suppose the order-$g^2$ insertion is $2H$ and the order-$g^4$ insertion is $D_4$, preserving free energy levels, with no other contributing insertion at these orders. Let $Q_4,q_4$ be the $|u_1|^4$ coefficients of $(\langle H^2\rangle-\langle H\rangle^2)/N^2$ and $\langle D_4\rangle/N^2$. At the unconstrained saddle the coefficient through this order is
$$b=-G^2(Q_4/2+2c_3^2/A_2)+\beta g^4q_4.$$
The weak-coupling sign reported for large-$N$ supersymmetric theory on the three-sphere is **CITED**, numerically tested.

## Why it works

**CHECKED** Expanding minus log trace gives the negative second cumulant. Shift $u_2$ by $2Gc_3u_1^2/A_2$ to see the extra negative term. **ARGUED** The useful implementation detail is to retain four colour loops of windings $(1,1,-1,-1)$ before summing. For the two-loop operator keep the three-to-three tree and the double-trace forward loop. A single-letter self-energy cannot supply four loops. As a check, in time-ordered perturbation theory coalescing energies give derivatives of the exponential divided differences. Their quadratic power of inverse temperature must reproduce the connected square from the lower-order operator.

## Limits

Treat the saddle moments as independent only where feasible. No finite-N conclusion follows. The calculation uses the same cutoff line across species. Cancellation of a logarithm need not cancel the finite surface term. The loop tail from seventh order in the square-root fugacity uses a single engine (§6.6).

## Tried on

- Yang–Mills (2026-12-22) — CHECKED failure of literal transfer. For SU(2) the two eigenvalues give u₂ = 2u₁² − 1 exactly. The second variable is already constrained. Pure glue also lacks the boson–fermion cancellation. Do not import the sign.
- Large-N deconfinement (2026-12-22) — ARGUED. To connect the weak and strong first-order regimes, test whether another winding mass vanishes along the proposed continuation.
