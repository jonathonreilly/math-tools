---
name: Selecting overlapping branches by a fresh digit
does: Turn noninjective planar updates into exact incompressible particle motion with all fixed derivatives square-integrable in time.
use_when: Different input rectangles share images and adding a full reversible machine would be costly.
kind: construction
field: Fluid computation
status: proved
checked: Codex checked the congruence, the Hamiltonian paths and derivative summability.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Fixed-Particle-Test-for-Computation-in-a-Forced-Viscous-Flow-September-27-2026/manuscript.pdf §§3–5, branch paths, recorder pulses and derivative bounds
found: 2026-12-26
---

## Statement

**PROVED** (gate construction). On the unit three-torus start at history \(z=0\). Let \(R_j,\ 1\le j\le J\) be disjoint closed planar rectangles with smooth disjoint cutoff collars, leaving an open set for a mean correction. For each prescribe a smooth time-dependent Hamiltonian motion \(V_j(s,P)\) on the planar torus for \(0\le s\le1\), with endpoint \(F_j\). At each step starting in \(R_j\), the selected planar update can be \(F_j\) even with overlapping target rectangles. Continue as long as the planar endpoints stay in the rule domain. The realizing smooth velocity and its Navier–Stokes residual for fixed \(\nu>0\) have all mixed derivatives in \(L_t^\infty L_x^\infty\cap L_t^2 L_x^\infty\).

## Why it works

Set \(\Lambda=J+1\). At step \(n\ge0\), first add \(G(P)/\Lambda^{n+1}\) to \(z\) by a vertical pulse, where \(G=j\) near \(R_j\) and has mean zero by correction off the rectangles. Then freeze \(z\) and run \(\sum b_j(\Lambda^n z)V_j(s,P)\) with disjoint smooth periodic masks equal to one near \(j/\Lambda\). Past digits now contribute integers, so exactly the newest branch acts. Both phases preserve divergence and mean. For a reciprocal rectangle map interpolate centers linearly and use scales \(g=1-s+s\lambda,\ 1/g\). The first coordinate interpolates exactly, the second half-width is bounded by the endpoint interpolation by convexity. The velocity is translation plus a traceless diagonal field, localized by cutting off its Hamiltonian.

**CHECKED** Give each phase length \(S_n=2^{n^2}\) with smooth reparametrization flat near endpoints. With \(h\) time and \(k\) vertical derivatives the squared time integral is bounded by a constant times \(\sum_n2^{-(1+2h)n^2}\Lambda^{2nk}\). Horizontal derivatives only change constants. In each product in the residual use one bounded and one square-integrable factor.

## Limits

Tracks exact positions. A fixed history error is magnified by \(\Lambda^n\). No uniform precision margin, finite total runtime, or rapid decay in physical time follows. I did not check the optional solenoidal projection here.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. The growing read frequency fails a fixed-resolution test. For robust fluid computation the first obstruction is one fixed perturbation of the history before a long run.
