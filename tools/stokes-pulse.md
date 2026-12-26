---
name: Localizing a projected Stokes pulse
does: Match a whole-space projected heat response on an interior ball with a compact solenoidal field close to the no-slip response.
use_when: Several separated profiles share a nonlocal projection and constants must ignore the outer domain.
kind: comparison
field: Navier–Stokes equations
status: proved
checked: CHECKED by Codex on the tail, commutator powers and time convolution
source: https://hexagonmath.org/2612.08302v1 §2, second lemma, and §3, localized responses
found: 2026-12-26
---

## Statement

PROVED independently of the profile hypothesis. Let \(D\subset\mathbb R^3\) be smooth and bounded, \(\overline B_{4R}(y)\subset D,\ R\ge1\). Use viscosity one. Write \(P,P_D\) for the whole-space and Dirichlet-domain Helmholtz projections, \(S=e^{t\Delta}\), \(S_D=e^{-tA_D}\) for the no-slip Stokes semigroup (form \(\|\nabla v\|_2^2\) on the \(H^1_0\) closure of solenoidal test fields). Extend by zero with \(J\). For \(f\in L^{3/2}(B_R(y))^3,\ 0<t\le1\), a linear solenoidal \(V(t)f\) supported in \(B_{3R}(y)\) equals \(S(t)Pf\) on \(B_{2R}(y)\), and
\[
 \|\nabla(JV-S(t)Pf)\|_2+\|\nabla(V-S_D(t)P_Df)\|_{L^2(D)}
 \le C R^{-1/2}t^{-1/2}\|f\|_{3/2}.
\]
The domain-independent right side improves to \(CR^{-5/2}\|f\|_1\) including \(t=0\) for smooth compactly supported solenoidal input in the ball.

## Why it works

Cut off the potential \(A=\mathrm{curl}(-\Delta)^{-1}S(t)f\) before taking \(V=\mathrm{curl}(\chi_R A)\), using a smooth radial cutoff equal to one on \(B_{2R}\) and supported in \(B_{3R}\). The heat kernel integrated from \(t\) to infinity gives exterior derivatives of \(A\) of order \(m\le2\) bounded by \(C|x-y|^{-2-m}\|f\|_1\). The heat commutator lies in the annulus. Project the initial error and use Duhamel with the spectral gradient bound \(Ct^{-1/2}\). On disjoint balls this permits correcting the responses separately before adding them.

## Limits

CHECKED. Gradient tail \(r^{-4}\) gives \(L^2\) cost \(R^{-5/2}\), and annular forcing \(R^{-5}\) gives \(R^{-7/2}\). The initial \(L^2\) cost \(R^{-3/2}\) loses \(R\) on converting \(L^1\) to \(L^{3/2}\). The convolution against \((1-s)^{-1/2}\) grows logarithmically at time one. No exponentially small wall error. I did not verify the nonlinear inverse.

## Tried on

- Navier–Stokes existence and smoothness (2026-12-26) — This transfers local responses. Prescribed blowup in the paper is conditional on the profile, not established by this comparison.
- Yang–Mills — A covariant curl would introduce a curvature commutator. No control of that term at the needed scale.
