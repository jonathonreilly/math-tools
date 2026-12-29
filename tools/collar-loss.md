---
name: Quadratic collar loss on a regular inverse sheet
does: Replace a singular pointwise Green penalty by a square integral away from the pole.
use_when: An inverse branch extends across a value which is singular on other sheets.
kind: bound
field: Holomorphic dynamics
status: proved
checked: CHECKED by Codex on the subharmonic transform and cutoff estimate. Boundary exhaustion and the global no-line-field argument not independently certified.
source: https://hexagonmath.org/2612.07518v1 — Return theorem section, estimates (A1) and (A2) · [TeX 24](../work/24.txt) lines 705, 734
found: 2026-12-27
---

## Statement

PROVED in the draft. Use curvature \(-1\) hyperbolic densities and Green functions with singularity \(-\log|z-p|\). Let \(D\) be a Greenian hyperbolic domain contained in a fixed hyperbolic open subset of a compact Riemann surface for which universal disc covers of subdomains form a normal family. Let \(f\) be a holomorphic finite-type map (a covering away from a finite singular set, with no removable isolated domain punctures), \(V\) a hyperbolic component of \(f^{-1}D\). In a fixed unit coordinate disc about a singular value assume an inverse on the whole disc through \(x\in V\), with \(y=f(x)\), \(|y|\le1/4\). Extend \(G_D\) by zero outside \(D\). With a uniform constant depending on the fixed geometry,
\[
0\le\log\frac{\lambda_V(x)}{|f'(x)|\lambda_D(y)}
 \le C\int_{1/2<|v|<7/8}G_D(y,v)^2\,dA(v).
\]

## Why it works

Schwarz–Pick reduces the upper bound to \(u=\log(\lambda_E/\lambda_D)\) at \(y\), \(E\) the component of \(D\cap\{|v|<3/4\}\) through \(y\). Set \(b=\operatorname{arcosh} e^u\). The centered disc lift \(g\) of the inclusion has \(a=|g'(0)|=e^{-u}\). Schwarz–Pick on \(g(z)/z\) gives \(|g''(0)|\le2(1-a^2)\), hence \(|\nabla b|\le\lambda_E\sinh b\). CHECKED. In \(\Delta\log\cosh b=\lambda_E^2\tanh^2 b\) this bounds the gradient term by the entire right side. Thus \(b\) is subharmonic, with equality case handled by Schwarz rigidity.

The paper uses normality for a uniform bound on the inner \(5/8\) disc and decay at actual boundary points. Cut off \((b-\epsilon)_+\) between radii \(17/32,19/32\). Green's formula and integration by parts bound its value at \(y\) by a constant times the collar \(L^2\) norms of \(G_E,\nabla G_E\). A wider cutoff tested against the harmonic Green function controls the gradient by the larger \(L^2\) norm. Use \(G_E\le G_D,\ u\le b^2/2\).

## Limits

This prices an entire regular step. At a genuinely ramified hit the derivative denominator can vanish. Away from singular values the separate puncture estimate uses \(\sum_s\min(G_D(y,s),G_D(y,s)^2/6)\).

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. A putative complex-coupling analogue must first exhibit a univalent inverse across the relevant disc. Fisher zeros can invalidate that step.
- Density of hyperbolicity (2026-12-27) · PROVED as a local step in the draft's proposed argument. Global proof unverified here.
