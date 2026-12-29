---
name: Flux bounds from level-wise cubic dissipation
does: Convert a fixed mass flux and quadratic cooling on arbitrary shells into a sharp scalar energy budget.
use_when: Energy may enter at many heights but an integral of the level gradient is bounded independently of shape.
kind: bound
field: Fluid mechanics
status: proved
checked: Codex checked the three-factor inequality and integrated the comparison by hand
source: https://mathpreprints.org/HFJCG.WCVTH/v1.pdf §§2.1–2.3, Theorem 1, steps 1–6, pp. 6–10
found: 2026-12-26
---

## Statement

PROVED (level form). For a.e. \(s\in[0,H]\), \(H>0\), on a measured surface with density \(\rho\ge0\), outward normal speed \(u\ge0\) and \(g>0\) a.e., suppose all indicated integrals are finite and
\[
\int \rho u=m\ge0,\quad \int g\le G,\quad
\int\rho u^3\le2F(s),\qquad C(s)\ge\Lambda\int\rho^2/g .
\]
Take \(G,\Lambda,E>0,\ C\in L^1\). Require \(A(s)=E-ms-\int_0^s C(r)\,dr\ge F(s)\) a.e., \(A(H)\ge0\). Set \(y=mH/E,\ \Gamma=\Lambda E/(2GH^2)\). Then
\[
 y+\Gamma y^2\log(1+1/(\Gamma y^2))\le1,\qquad y+2\Gamma y^3\le1
\]
with zero log term by continuity at zero. In the application \(s\) is potential rise, \(g\) its gradient magnitude, \(G\) bounds the Gauss flux, and \(E\) includes all heating even if deposited later.

## Why it works

CHECKED. The product of \(\rho u^3,\rho^2/g,g\) equals \((\rho u)^3\). Hölder gives \(m^3\le2FCG/\Lambda\). For \(m>0\), \(-A'\ge m+b/A\) with \(b=\Lambda m^3/(2G)\). Integrate the derivative of a primitive of \(A/(mA+b)\) up to the endpoint, giving \(H\le E/m-(b/m^2)\log(1+mE/b)\). The log term in normalized variables is \(\int_0^1 z/(z+t)\,dt\) with \(z=\Gamma y^2\). Jensen at \(t=1/2\) gives the cubic directly.

## Limits

The cubic loses slack. Recirculation invalidates the unsigned cubic kinetic bound. The paper treats it with new hypotheses. Saturating the scalar ODE may require singular endpoint density. I did not check physical closure, empirical inputs or the claimed numerical accuracy of the cubic.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. There is no identified nonnegative conserved level flux for a Wilson free-energy difference and no dissipation bound of the required sign.
