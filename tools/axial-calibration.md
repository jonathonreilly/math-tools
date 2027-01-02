---
name: Transverse quadratic correction to an axial calibration
does: Certify that short diameters through the center of a rough radial conformal metric minimize length.
use_when: A primitive is sharp on an axis but picks up a small transverse gradient off it.
kind: rigidity
field: Metric geometry
status: proved
checked: Codex checked the cancellation, the escape radius and the logarithmic detour estimate by hand.
source: https://arxiv.org/pdf/2612.37428v1 Theorem 3.2 and §3.3, PDF pp. 4–7
found: 2026-12-29
---

## Statement

PROVED · In \(\mathbb R^n,\ n\ge2\), let length be \(\int \phi(|x|)|dx|\) for a positive \(C^1\) radial profile satisfying \(|\phi'(s)|\le Cs^\alpha\) near zero, \(0<\alpha\le1\). Every sufficiently short segment centered at zero minimizes, uniformly in direction. The diameter of each sufficiently small metric ball is twice the radius, locally uniformly in the center. Away from zero the diameter conclusion needs only positivity and continuity.

## Why it works

CHECKED · In \(x=te+z,\ z\perp e,\ |e|=1\), use
\[
u(x)=\int_0^t\phi(\sqrt{s^2+|z|^2})\,ds-t|z|^2.
\]
The axial derivative is \(\phi-|z|^2\). The transverse gradient has length at most \(|z|(C|t|^\alpha/\alpha+2|t|)\). On a ball of radius \(\delta\) this gives \(|\nabla u|\le\phi\) whenever \(\delta^2+(C\delta^\alpha/\alpha+2\delta)^2\le2\min_{[0,\delta]}\phi\). Equality holds on the axis. With \(\Phi=\int_0^{\,\cdot}\phi\), choose \(2\Phi(R)=\Phi(\delta)\). Even competitors exiting the ball pay at least \(2(\Phi(\delta)-\Phi(R))\) between opposite ends of radius \(R\). Subsegments give the result for nearby centers. Farther out, take two points on the same ray using the coordinate \(\Phi\). For open balls approach radius from below.

## Limits

PROVED · \(C^1\) alone fails. For a profile equal near zero to \(1-t/\ell(t)\), \(\ell(t)=\log(1/t)\) up to a constant shift, bending through a perpendicular displacement \(\eta\) costs at most \(\eta^2/(2R)\) per half and saves at least \((\eta^2/12)\log(\ell(\eta)/\ell(R/2))\). CHECKED · The radius increase on \([\eta,R/2]\) is at least \(\eta^2/(12t)\), giving the divergent factor by integration.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No direct use seen. A scalar calibration along one orbit omits transverse entropy in the partition integral.
