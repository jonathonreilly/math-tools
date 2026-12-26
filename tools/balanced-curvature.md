---
name: Weighted curvature extension on a moving mesh
does: Suppress unreliable bulk curvature and cancel the constant-curvature momentum residual on a staggered grid.
use_when: A diffuse interface changes topology while the mesh and steady-state Jacobian must remain usable.
kind: construction
field: Numerical fluid mechanics
status: tested-only
checked: CHECKED by scan author by substituting the pressure into the discrete force and checking the clipping endpoints. No simulation.
source: https://arxiv.org/pdf/2612.40469v1 §§2.2–2.5 pp. 5–9, (13), (18)–(19), §3.4 and Appendix A
found: 2026-12-26
---

## Statement

ARGUED and tested numerically. For a smooth nonsingular axisymmetric moving mesh, phase field $C$ on nodes, regularized normal $n$, compute $\kappa=-\partial_z n_z-r^{-1}\partial_r(rn_r)$ using the regular axis limit. With grid spacings $\Delta_i$ in the two computational directions solve at nodes, with homogeneous Neumann boundary conditions,
\[
 (10^{-3}+4s_+(C))(\bar\kappa-\kappa)
 -\sum_i(0.35\Delta_i)^2\partial_i^2\bar\kappa=0,\quad
 s_+(C)=(s+\sqrt{s^2+10^{-6}})/2,\quad s=C(1-C).
\]
At each cell average the four nodal values of $C$ to $c$. Set $b(t)=(t+\sqrt{t^2+10^{-6}})/2$, $u=1-b(1-b(c))$, $\Psi=3u^2-2u^3$. Apply the same linear cell-to-node gradient $G$ to pressure and $\Psi$. For Weber number $W>0$ the residual $Gp-\bar\kappa G\Psi/W$ vanishes at $\bar\kappa=\kappa_0$ constant and $p=\kappa_0\Psi/W$.

## Why it works

ARGUED. The reaction coefficient tracks raw curvature mainly where the phase gradient is meaningful. Diffusion extends it into the bulk. The grid follows a smoothed monitor driven by $4s_+$ rather than coinciding with the moving zero contour. Treat the grid, flow, phase and curvature together in Newton's equations. The pointwise definitions of the auxiliary fields have a permutation Jacobian block and can be eliminated.

CHECKED. Identical gradients give the displayed cancellation for any common mesh. With the actual smoothed clip $b(0)>0$ and $b(1)>1$, the phase endpoints do not yield an exact unit step. The pressure jump is $\kappa_0\Delta\Psi/W$.

## Limits

The cancellation is only in momentum. The mixed fourth-order pressure stabilization in continuity need not vanish. Mesh regularity through breakup is empirical, and transient runs also use a separate volume correction. No convergence or stability theorem or independent run.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. Equal discrete operators can preserve a known cancellation but supply no smallness of a Wilson pressure defect.
