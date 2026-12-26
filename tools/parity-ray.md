---
name: Parity exchange by cancelling a Mellin pole
does: Converts two signed Gaussian moments into exact multiples along a complex deformation.
use_when: Taylor coefficients split into odd incidence patterns and the fractional powers at two endpoints are complementary.
kind: comparison
field: Hodge theory and period integrals
status: proved
checked: Codex checked the quadratic factorization, contour orientation and gamma ratio
source: https://hexagonmath.org/2612.08093v1 §3, integral representation and lemma on complementary weights
found: 2026-12-26
---

## Statement

**PROVED.** Let $v=(x,y,z)$, $\nu_X,\nu_Y,\nu_Z>0$, $\nu_X+\nu_Z=1$. For sufficiently small complex $a$ let $s=\sqrt{1-2a}$ near 1 and $b=-ia/s$. For a pair $P$ write $p_j=1_{j\in P}$. Define
$$I_P=\frac{\int_{\mathbb R^3}e^{-|v|^2-2axy-2b(yz+xz)}
\prod_j|v_j|^{\nu_j-1}\operatorname{sgn}(v_j)^{p_j}\,dv}
{\prod_j\Gamma((\nu_j+p_j)/2)}.$$
Then $I_{YZ}=-iI_{XY}$. Interchange $X,Y$ for the other complementary pair.

## Why it works

**CHECKED.** Start with small real $a>0$. Expand only the terms involving $y$ in the exponential. Odd powers $n$ survive. With $z=tx$, the Jacobian cancels the fractional power of $x$. Integrating $x$ leaves
$$R(t)=(a+bt)^n/[(t+is)(t-i/s)]^{(n+1)/2}.$$
Since $bis=a$, the lower pole cancels. Write $J_\pm=\int_0^\infty t^{\nu_Z-1}R(\pm t)\,dt$. Clockwise rotation gives $J_+=e^{-i\pi\nu_Z}J_-$, so the signed difference is $-i\tan(\pi\nu_Z/2)$ times the sum. Reflection of the gamma factors contributes the reciprocal tangent. Local Gaussian domination permits expansion and analytic continuation.

## Limits

**CHECKED.** The arc bounds are $O(\epsilon^{\nu_Z})$ and $O(R^{\nu_Z-1})$ at the two ends. Independent perturbation of $b$ can restore a pole. The flux table, period normalization and rank claim were not checked. Restricting the period alone loses normal derivatives.

## Tried on

- **Yang–Mills (2026-12-26), failed directly.** Real nonzero couplings give real signed moments and cannot satisfy this imaginary ratio unless both vanish. A complex contour would require separate positivity and uniform tail arguments.
