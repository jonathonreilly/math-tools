---
name: Sharp negative curvature cost under a height cap
does: Computes the exact cost of forcing a positive logarithmic-derivative curvature on an interval.
use_when: A positive change of variable converts a signed observable into a second derivative divided by height.
kind: bound
field: Quantum fields on moving backgrounds
status: proved
checked: CHECKED comparison, strict endpoint and brake displacement by hand.
source: https://hexagonmath.org/2612.05740v1 §§2–3, flux comparison and smooth extension
found: 2026-12-22
---

## Statement

PROVED. Fix $R,a,d>0$, $\ell=e^{-R}, U=e^R$. Over smooth $y:\mathbb R\to[\ell,U]$ equal to one off a compact set with $y''\ge a^2y$ on $[-d,d]$, feasibility is equivalent to $\ell\cosh(ad)<U$. In that case
$$\inf\int_{\mathbb R}[-y''/y]_+\,du=2a\ell\sinh(ad)/U.$$
The infimum is unattained. For an increasing mirror map $p$ use $y=(p')^{-1/2}$ and multiply the cost by $\hbar/(12\pi)$ via the CITED Schwarzian flux law.

## Why it works

CHECKED. Variation of constants with the nonnegative hyperbolic sine kernel gives $y(s)+y(-s)\ge2\ell\cosh(as)$ for $0\le s\le d$. Equality of the feasibility threshold would force both endpoint slopes zero despite strictly increasing slope. The positive and negative integrals of $y''$ agree. Integrate the comparison on the plateau, then divide by $U$ where the negative curvature occurs. Equality would require $y=U$ on an open set of strictly negative curvature.

PROVED sharpness. Use the lower hyperbolic cosine profile, smoothly cut off its acceleration over time $\epsilon$, then coast with slope $q\to a\ell\sinh(ad)$. Brake using $y''=-q\rho(t/\epsilon)/\epsilon$ with a smooth probability bump inside $(0,1)$. Start $q\epsilon\int s\rho(s)\,ds$ below $U-\delta$. Integrating the velocity gives exactly this displacement. The cost tends to $q/U$ per side. A return to one stretched over time $M$ costs $O(1/M)$. Reflect the construction.

## Limits

ARGUED. No fixed switching time or acceleration budget. I did not check the thermal state identification.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. A positive transfer trace as a function of time is decreasing and convex. It lacks the returning slopes needed for the balance above. This direct use fails.
