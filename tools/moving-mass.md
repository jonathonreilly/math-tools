---
name: Summable diffusion loss in moving boxes
does: Keep a fixed fraction of a passive scalar near an indefinitely long prescribed path using expanding plateaus.
use_when: Advection is exact on a moving region and integrated leakage matters more than pointwise errors.
kind: bound
field: Advection–diffusion
status: proved
checked: Codex rederived the moving test, jump inequality and scaling condition by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Velocity-Field-Detection-of-Computation-in-Forced-Navier-Stokes-Flows-September-27-2026/manuscript.pdf §§5.2 and 5.4, expanding gates and moving test
found: 2026-12-26
---

## Statement

**PROVED** (moving test). Let smooth nonnegative \(\rho\) on \(\mathbb R^2\) solve \(\rho_t+W\cdot\nabla\rho=\nu\Delta\rho+g\) from zero with smooth divergence-free \(W\), \(\nu>0\), nonnegative integrable injection \(g\), mass \(\mathcal M(t)=\int_0^t\int g\le1\). On successive time intervals of lengths \(T_n\) covering the time of interest let \(c\) be continuous, piecewise smooth, \(W=\dot c\) on the sup square of radius \(R_n\) about \(c(t)\), and \(g\) supported in its inner half. If \(R_{n+1}\ge2R_n\), then at each time the current square contains at least
\[
 \mathcal M(t)-3000\nu\sum_{j\le n}T_j/R_j^2
\]
mass. An initial loading interval at the same first radius may be included separately at its own cost.

## Why it works

**CHECKED** Use the product of two one-dimensional cutoffs of \(x_i-c_i\) equal to one up to \(R/2\), zero past \(R\), joined by \(10s^3-15s^4+6s^5\) on a rescaled half interval. Its second derivative in \(s\) is bounded by 360. Thus the Laplacian costs at most \(2880/R^2\). Transport cancels exactly against the time derivative. The new test dominates the old one at a radius change. Integrate the remaining diffusion loss using positivity.

**PROVED** For address counts \(K_n=K_0D^n,\ D\ge1\), take \(R_n=R_0(4D)^n\) and \(T_n=16R_{n+1}(K_{n+1}+2)\). The series is \(O_{K_0,D}(1/R_0)\). Route by distinct source columns, private rows and injective target columns spaced at least \(16R_n\). Cut off the translating stream functions at radius \(3R_n\). Bounded speed is compatible with the indicated durations. I did not audit the effective evaluation of the resulting scalar.

## Limits

Requires room for expanding plateaus and source positivity. A fixed torus has no such room. This controls mass, with no lower bound on pointwise height.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), open only as a leakage diagnostic for positive auxiliary diffusions. Test \(\sum T_j/R_j^2\) at physical blocking scales. At diffusive times \(T_j\asymp R_j^2\) each term costs order one, so the direct proposal fails.
