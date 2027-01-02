---
name: Eliminating an induced source by a transport primitive
does: Separate the forced auxiliary response from the homogeneous data that can still source the main equation.
use_when: A quadratic gauge identity uses a first derivative along a nonvanishing characteristic.
kind: algebraic
field: Higher-spin geometry
status: proved
checked: Assistant checked the local elimination and closed-orbit obstruction
source: https://arxiv.org/pdf/2612.36981 §§7.1–7.3 pp. 43–47, (212), (218)–(223), Appendix H
found: 2026-12-29
---

## Statement

PROVED (local step in abstract notation). On a flow box for a smooth nowhere-zero vector field \(B\), let \(P\) be a linear differential operator from scalars to auxiliary fields. Let \(Y(h,k),D(h,k)\) be linear differential expressions on pairs of a scalar and an auxiliary field. Suppose both annihilate \((B\epsilon,-P\epsilon)\) for all smooth local \(\epsilon\). For arbitrary smooth \(h\), every solution of \(D(h,k)=0\) is
\[
 k=-P\psi+C,\qquad B\psi=h,\qquad D(0,C)=0,\quad Y(h,k)=Y(0,C).
\]
In (220) \(P\) is the transverse trace-free momentum Hessian and the homogeneous equation is \(B^2(B^2+4\kappa)C=0\) for constant curvature parameter \(\kappa\), with transport on tensors. Only the extra quadratic block obeys this elimination.

## Why it works

CHECKED. With flow coordinate \(t\) take \(\psi(t,q)=\int_{t_0}^t h(s,q)\,ds\). Subtract the null pair. Changing the primitive by \(c\) with \(Bc=0\) adds \(Pc\) to \(C\), which has no effect on either expression. An identity on test parameters realizing every required finite jet suffices. This local calculation does not require that the primitive be an allowed global gauge transformation.

## Limits

CHECKED. On a periodic orbit one needs \(\oint h\,dt=0\) for a single-valued primitive. Boundary flux, homogeneous modes and loss of polynomial dependence can survive. I did not check the paper's complete curvature expansion, continuation or spin decomposition.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, open as a test of longitudinal cancellation. For a covariant derivative on a periodic line, transport the forcing back to a basepoint and project its integral onto the holonomy-fixed subspace. A nonzero projection obstructs exact elimination. A Cartan direction already survives for generic SU(2) holonomy, so this cannot alone separate U(1).
