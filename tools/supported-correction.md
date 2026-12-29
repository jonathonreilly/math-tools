---
name: Confining an effectivity correction to a prescribed divisor
does: Integrability of one distinguished section bounds a signed resolution divisor and fixes the allowed correction before any perturbation.
use_when: The frame density is singular and poles can be removed only above a known locus.
kind: construction
field: Birational geometry
status: proved
checked: CHECKED by Codex for the strict local threshold, divisor identity and quantifier order
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integrable-metrics-and-effectivity-with-controlled-boundary-September-26-2026/build/source/sections/approximation.tex#L35-L122 (§ on weighted resolution) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integrable-metrics-and-effectivity-with-controlled-boundary-September-26-2026/build/source/sections/effectivity.tex#L13-L95 (§ on prescribed support)
found: 2026-12-26
---

## Statement

**PROVED.** Let $Y$ be smooth projective complex of positive dimension, $C$ effective integral. Assume $-K_Y+C$ has a singular metric with curvature dominating a Kähler form and multiplier ideal containing $\mathcal O(-C)$. There exists an effective rational divisor $F$ supported on $C$ such that for every pseudoeffective rational divisor $M$ some rational $t>0$ makes $F+tM$ rationally linearly equivalent to an effective rational divisor. The correction for $M$ itself is $F/t$.

## Why it works

**PROVED.** Subtract a small ample rational $A$ while retaining strict positivity, putting $B=-K_Y+C-A$. For large divisible $r>1$, Nadel vanishing and regularity give $\mathfrak b(|rB|)\supseteq\mathcal J(r\phi)$. Resolve the base ideal and $C$ by $\sigma$ and split the system into fixed $G$ and free part. Weighted point extension (**CITED**) gives local functions in the ideal of bounded weighted norm taking squared value $e^{r\phi(z)}$ at $z$. Dividing their pullbacks by the fixed equation and applying Cauchy estimates gives $\phi\circ\sigma\le(a/r)\log|x|^2+O(1)$ at a general point of a prime of multiplicity $a$ in $G$.

**CHECKED.** With boundary and Jacobian orders $j,k$, integrability forces $j+k-a/r>-1$ by radial integration. Hence $\Psi=G/r-\sigma^*C-K_{Y'/Y}$ has coefficients strictly below one and $F=\sigma_*\Psi^-$ has the claimed support. This choice precedes $M$. Take $t$ so $A+tM$ remains ample. Add a general small-coefficient representative pulled back from that class and a general free member divided by $r$ to $\Psi^+$. The resulting big effective klt boundary $\Delta$ satisfies $K_{Y'}+\Delta\sim_\mathbb Q\Psi^-+t\sigma^*M$. Big-boundary nonvanishing (**CITED**, BCHM) gives real linear effectivity. Solve the finitely many rational coefficient inequalities for the principal corrections over the rationals and push down.

## Limits

Locally $|z^j|^2|z|^{-2a}$ permits $a<j+1$, whereas the frame requires $a<1$. Equality gives logarithmic divergence. No bound on $1/t$ is supplied. I did not verify the analytic extension or BCHM inputs.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No direct use. Controlling where a correction is supported does not control its total size on the growing interface.
