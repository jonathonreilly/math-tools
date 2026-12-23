---
name: Separator bound for a partition cross-ratio
does: Control the interaction of two changes of boundary data by transport of separator marginals.
use_when: Four partition functions admit a common cut and taking their logarithms directly loses the bulk cancellation.
kind: comparison
field: Random-field Ising model
status: proved
checked: CHECKED by Codex — derived the exact relative-entropy remainder and checked the sign of both Jensen terms.
source: https://hexagonmath.org/2612.05710v1 — §3, A single rectangle test, separator argument
found: 2026-12-22
---

## Statement

PROVED (factorization step, in general notation). Let $Z_{ij}=\int U_i(s)V_j(s)\,d\mu(s)$ be finite positive for $i,j\in\{+,-\}$, factors strictly positive, and $\nu_{ij}$ the corresponding normalized laws. Put $f=\beta^{-1}\log(V_+/V_-)$, $\beta>0$, integrable under both diagonal laws. Then
$$\beta^{-1}\log\frac{Z_{++}Z_{--}}{Z_{+-}Z_{-+}}
\le \nu_{++} f-\nu_{--} f\le E_\gamma |f(S)-f(T)|$$
for any coupling $\gamma$ of $\nu_{++},\nu_{--}$. For a finite product separator with single-coordinate oscillations $c_i$, the last cost is at most $\sum_i c_i\,\gamma(S_i\ne T_i)$.

## Why it works

CHECKED. The mixed-to-diagonal ratios are $\nu_{++}(e^{-\beta f})$ and $\nu_{--}(e^{\beta f})$. Substitution of densities shows the slack in the first bound is exactly
$$[D(\nu_{++}\Vert\nu_{+-})+D(\nu_{--}\Vert\nu_{-+})]/\beta.$$
In the paper, changing one separator spin costs at most four times the total incident bond strength. Monotone coupling makes disagreement equal half the magnetization difference. A replica swap turns the exponential of minus the interaction into a disconnection probability.

## Limits

Only the factor inequality is order-free. The swap needs sign-constant disagreement components (CITED). No check of the full lifted graph construction. Gauge constraints may cause singular supports. An area times a uniform error can be useless.

## Tried on

- Yang–Mills (2026-12-22) · CHECKED. The [four slab gluings](../coverage.md#the-four-doublings) give the required ratio via a hyperbolic secant. ARGUED. Open. Keep the entropy remainder and couple gauge orbits. Test a flat holonomy sector. A cost proportional to $D^3$ at fixed physical width kills the estimate.
