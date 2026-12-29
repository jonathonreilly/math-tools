---
name: Simultaneous rearrangement and curvature adjustment
does: Decides local bounce feasibility at fixed phase-volume profile by attaining two moment bounds on one metric.
use_when: A common distribution must optimize several increasing radial costs while another variable must satisfy an equality constraint.
kind: construction
field: Einstein–Vlasov equations
status: conditional
checked: CHECKED by Codex by hand for the rearrangement, curvature range and strict endpoint. Local evolution assumed.
source: https://doi.org/10.5281/zenodo.25644407 §§2–5 pp. 2–4, Theorem 1
found: 2026-12-28
---

## Statement

**PROVED** under the regularity hypothesis below. For homogeneous Bianchi IX Einstein–Vlasov data at volume $V=2\pi^2a^3$, $a>0$, take $m\ge0$, $\kappa>0$, cosmological constant $\Lambda$, and nonnegative phase density with prescribed superlevel volumes $M(z)$ in canonical measure $dV_h\,d^3q$, $q$ orthonormal momentum. Assume $0<\int_0^\infty M<\infty$, finite moments and that the rearrangement below supports regular local homogeneous evolution. Define $R_z=(3M(z)/(4\pi V))^{1/3}$ and $I(W)=4\pi\int_0^\infty\int_0^{R_z} W(r)r^2dr\,dz$. With $E=\sqrt{m^2+r^2}$, $\rho_*=I(E)$ and $A_*=I(E+r^2/E)$ (continuous at zero), some such data give a nondegenerate volume minimum iff
$$\kappa\rho_*+\Lambda\le 3/a^2,\qquad \kappa A_*<2\Lambda.$$

## Why it works

**CHECKED.** Fill momentum balls at every level. Both costs increase, so subtracting the boundary value of either cost proves simultaneous minimization. Set $K=0$ and take $f_*=\int 1_{|q|<R_z}\,dz$, giving zero current. For metric coefficients $a^2(x,y,z)$ in the unit-round invariant frame with $xyz=1$, $a^2R/2=4yz-(x-y-z)^2$. Taking $x$ largest bounds the expression at infinity by $4/x$. At an interior maximum subtract logarithmic derivatives to force two equal variables. On $(u,u,u^{-2})$ the expression $4/u-u^{-4}$ takes every value up to three. Choose $R=2(\kappa\rho_*+\Lambda)$. Conversely the constraint at zero expansion and $\dot\theta=\Lambda-\kappa(\rho+S)/2-|K|^2$ give both bounds, with $S$ the spatial stress trace.

## Limits

**ARGUED.** Equimeasurability does not show that the optimizer lies on a specified evolution. At equality in the second bound a strict positive acceleration is impossible.

## Tried on

- Yang–Mills (2026-12-28). **ARGUED.** No common radial ordering is visible for plaquettes with noncommuting loop constraints.
