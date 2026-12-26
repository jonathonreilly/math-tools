---
name: Eliminating two logarithmic modes by reflection
does: Exclude an undetermined second-moment correction using annuli, one far-field bound and a reflected sign.
use_when: Local Gaussian identities leave two singular harmonic coefficients unconstrained.
kind: rigidity
field: Random fields
status: conditional
checked: Matrix sign argument and growth separation by hand (Codex)
source: https://hexagonmath.org/2612.08056v1 §§4.2–6, especially (15) and §§6.1–6.2, pp. 11–12
found: 2026-12-26
---

## Statement

PROVED in a conditional limit. CHECKED abstract step. On smooth compactly supported integral-zero tests in the plane away from $p\ne q$, let $L_a(g)=\int g(z)\log|z-a|\,d^2z$ and $L=(L_p,L_q)^t$. Assume a real field has raw second moments $K(g,h)+L(g)^t M L(h)$ with $M$ symmetric and $K$ a covariance. Suppose tests $g_i(t)$ have $L=t e_i$, $K(g_i,g_i)=o(t^2)$ for $i=1,2$ as $|t|\to\infty$, and $\mathbb E X(g_1)X(g_2)\ge0$. Suppose also $L(h_t)=t(1,1)^t+o(t)$ and $\mathbb E X(h_t)^2=o(t^2)$. Then $M=0$.

## Why it works

CHECKED. Divide the square of any linear combination by $t^2$ and pass to the limit. Covariance Cauchy–Schwarz makes $K$ negligible, so $M\succeq0$. The last test forces $(1,1)$ into its kernel since $K$ is positive. Therefore $M$ is a nonnegative multiple of the outer square of $(1,-1)$. The cross sign forces that multiple to vanish.

PROVED application. Subtract the angular differential fixed by the periods. Test concentric annular probability bumps minus a fixed outer bump, giving $t=\log(r/r_0)$ and $K=O(1+|t|)$. A distant translate supplies the sum direction. Reflection positivity gives the sign at a mirror pair. Once the variance is subquadratic, Cauchy–Schwarz also kills any remaining fixed mixed-moment error linear in $L$.

## Limits

The paper assumes a common plane vacuum limit and a Gaussian height limit, and proves a weighted result for arbitrary pairs. Dividing by the pair weight requires a lower comparison at that scale. I did not check the moment compactness or extension to all geometries.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Test for a proved finite-dimensional residual space before a mirror argument on two insertions. Reflection positivity alone permits a positive diagonal correction. No such residual classification for Wilson theory found.
