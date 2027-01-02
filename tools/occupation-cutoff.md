---
name: Logarithmic capacity bound on occupation fluctuations
does: Turn a conditional logarithmic energy budget and low annular mass into a variance bound for a sharp count.
use_when: Conditioning fixes an integer charge, while the available energy controls only smoothed observables.
kind: concentration
field: One-dimensional log gas
status: proved
checked: CHECKED by Codex by recomputing the half-disk Dirichlet cost and the conditional error term
source: https://hexagonmath.org/2612.09489v1 Lemmas S5.5–S5.9 pp. 36–38
found: 2026-12-29
---

## Statement

PROVED in the paper with a free-energy budget. CHECKED form isolating the budget. For N random points on the circle write \(\rho\) for their expected counting measure, \(s(x)=|1-e^{ix}|/2\), \(0<r_1<t<r_2<1,\ \lambda=\log(r_2/r_1)\). Let J count \(s<t\), \(\rho_j\) be the expected counting measure conditional on \(J=j\), and \(\theta\ge\rho\{r_1<s<r_2\}\). If
\[
 E D(\rho_J-\rho)\le B,\quad
 D(\sigma)=\sum_{m\ge1}m^{-1}\left|\int e^{-imx}\,d\sigma(x)\right|^2 ,
 \qquad\text{then}\quad \operatorname{Var}J\le 2B/\lambda+8N\theta.
\]
For the paper's symmetric gas let \(F(P)\) be the free energy deficit (S5.5), \(0<\gamma<1\). The exact input needed is \(F(P)\ge\sum_j p_j F(P_j)+\sum_j p_j\log p_j+\gamma E D(\rho_J-\rho)\), where \(p_j=\Pr(J=j)\) and \(P_j\) are the positive-mass conditional laws. This follows in (S5.9) by dropping a nonnegative relative entropy. With \(F(P_j)\ge0\) (CITED companion theorem), take \(B=(F(P)+\log(N+1))/\gamma\).

## Why it works

Clip \(\log(r_2/s)/\lambda\) to [0,1] to get \(\phi\). Its harmonic extension minimizes disk energy. The same profile in \(|1-z|/2\) costs at most \(\pi/\lambda\) since the disk fills at most half an annulus about 1. Thus \(4\sum_{m>0}m|\widehat\phi_m|^2\le1/\lambda\) with normalized coefficients. Fourier Cauchy–Schwarz gives \(|\int\phi\,d\sigma|^2\le D(\sigma)/\lambda\) for zero mass. The sharp count error in \(\rho_j-\rho\) is bounded by the two annular masses added, at most \(2N\), with mean at most \(2\theta\). Squaring the sum costs the stated factors.

## Limits

A large logarithmic interval helps only when its mass is small. A second selection in S5.9 averages a cut with \(dt/(\lambda t)\). For radii ratio \(0<u<1\), the crossing probability times \(-\log(1-u)\) is at most \(1/\lambda\) since \(-\log u\cdot[-\log(1-u)]\le1\). This does not control a general signed interaction. I did not check the sharp deficit threshold.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Open as a test on coarse holonomy eigenangles. Keep N fixed by taking a physical loop, condition on an arc count and bound the weighted Fourier changes of the conditional eigenangle density. If a narrow peak follows the boundary, either the energy or the annular error may consume the gain. An angle-count bound alone cannot bound the full trace.
