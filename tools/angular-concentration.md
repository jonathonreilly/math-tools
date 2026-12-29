---
name: Angular cost of a thin collisionless shell
does: Exclude concentration in an annulus using one mass profile and the angular distribution alone.
use_when: Particle crossings make individual trajectories unreliable but a radial mass constraint survives.
kind: bound
field: Mathematical relativity
status: proved
checked: CHECKED by Codex. Matched the indexed proof to the retitled text and integrated the radial bound by hand.
source: https://hexagonmath.org/pdf/2612.09648v1#page=11 p. 11, Prop. 3, also https://hexagonmath.org/2612.10650v1 §6.1.
found: 2026-12-28
---

## Statement

PROVED. On a single ingoing cone with spherical symmetry, vacuum center and unit-mass particles, suppose the entire nonnegative rest-mass measure $dN=4\pi^2 f(r,p,\lambda)\,dr\,dp\,d\lambda$ is supported in $r_1\le r\le r_2$ with $r_1>2M$, $p>0$, $\lambda\ge0$ the squared angular momentum. Assume regular data so the integrals below exist and the enclosed mass is absolutely continuous with endpoints $0,M$ and
\[
m'(r)=4\pi^2\!\int \tfrac12[(1-2m/r)p+(1+\lambda/r^2)/p]f\,dp\,d\lambda.
\]
For the $\lambda$ marginal $\nu$ of $N$,
\[
\int\sqrt{1+\lambda/r_2^2}\,d\nu
\le r_1(1-\sqrt{1-2M/r_1}).
\]

## Why it works

CHECKED. The linear ODE has nonnegative forcing at zero and at $M$. Its integrating factor gives $m\ge0$ from the inner endpoint and $m\le M$ from the outer endpoint. The two positive summands in the integrand have half sum at least $\sqrt{1-2m/r_1}\sqrt{1+\lambda/r_2^2}$. Divide out the first factor and integrate $dm/\sqrt{1-2m/r_1}$ exactly. No particle is followed in time.

## Limits

ARGUED. This is necessary for the specified shell, not a collapse prediction. At or inside the horizon division needs separate treatment. A missing rest-mass component or nonvacuum core changes the endpoints. The old version is withdrawn. I read its indexed proof, without the full original file or verification archive.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no use seen. The key input is a positive first-order radial constraint with total mass endpoints.
- Spherical Einstein–Vlasov collapse (2026-12-28) — PROVED use in both texts. Test a proposed angular distribution at the outer radius against the inner capacity before trying to build trajectories.
