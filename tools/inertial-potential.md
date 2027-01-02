---
name: Incremental energy for interpolated forces with irreversible damage
does: Convert a generalized-alpha displacement step and a damage stationarity equation to one energy compatible with distinct trial spaces.
use_when: Acceleration error magnifies displacement error and the internal forces are interpolated between time levels.
kind: construction
field: Computational mechanics
status: proved
checked: CHECKED by hand, effective load and distinction between projected and physical residual
source: https://arxiv.org/pdf/2612.35725v1 §§3.2–3.4, Eqs. 19–24 and 36–40, PDF pp. 9–15
found: 2026-12-26
---

## Statement

PROVED (algebra in [Eqs. 19–21](https://arxiv.org/pdf/2612.35725v1#page=9)). Use a fixed symmetric mass matrix \(M\), differentiable stored energy \(W(u,c)\) including fracture energy, old state \(u_n,v_n,A_n,c_n\), loads \(F_n,F_{n+1}\) and damage penalty \(P(c;c_n)\). Set \(q_n=W_u(u_n,c_n)-F_n\), \(h>0,\ \beta>0,\ \alpha_m,\alpha_f<1\), and
\[
 p=u_n+h v_n+h^2(1/2-\beta)A_n,\quad A=(u-p)/(\beta h^2).
\]
The weighted equation
\(M[(1-\alpha_m)A+\alpha_m A_n]+(1-\alpha_f)(W_u-F_{n+1})+\alpha_f q_n=0\)
and \(W_c+P_c=0\) are exactly stationarity of
\[
 W+P+\frac{1-\alpha_m}{2(1-\alpha_f)\beta h^2}(u-p)^tM(u-p)
 -u^t\left(F_{n+1}-\frac{\alpha_m MA_n+\alpha_f q_n}{1-\alpha_f}\right).
\]

## Why it works

CHECKED differentiate and multiply the displacement equation by \(1-\alpha_f\). The old residual must be retained even if all new variables are fitted afresh. The paper pulls the displacement Hessian \(H\) back to \(J^tHJ\) for the network Jacobian \(J\), adds positive damping and solves against \(-J^tR_u\). It alternates with a semismooth damage solve in spline coefficients. Monitor physical residuals separately. A residual in \(\ker J^t\) would escape parameter tests.

## Limits

ARGUED performance only. Force interpolation differs from evaluating a nonlinear force at an interpolated displacement. A finite penalty need not impose exact irreversibility. Acceleration errors scale as \(1/(\beta h^2)\) for fixed predictor. No benchmark, convergence or stability claim checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use seen. The positive quadratic term is imposed by time stepping and diverges as the time step vanishes. It cannot certify a physical mass.
