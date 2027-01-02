---
name: Two-endpoint displacement for a linearized transport equation
does: Replace velocity stretching by a one-sided curvature cost in the divergence-free displacement problem.
use_when: The flow has large shear but one may choose the initial velocity correction.
kind: bound
field: Compressible Euler equations
status: proved
checked: Codex checked the factorization, divergence transport and weighted coercivity by hand. No replay of the blowup proof.
source: https://arxiv.org/pdf/2612.36492v1 §4.5 pp. 35–37, (4.64)–(4.69), Appendix A.3 Lemma A.10
found: 2026-12-28
---

## Statement

PROVED step, stated with smooth coefficients. On \([0,T]\times\mathbb R^3\) take smooth bounded \(v,h,\rho\) with bounded derivatives through order two and \(\inf\rho>0\). Put \(D=\partial_t+v\cdot\nabla,\ A=\nabla v,\ m=(D\rho)/\rho+\mathrm{div}\,v,\ e=Dv+\nabla h,\ H=\nabla^2 h-\nabla e+mA\). Use the inner product weighted by \(\rho\,dx\,dt\). Let \(V\) be the fields with zero traces at both ends in flow coordinates, belonging there to \(H^1_0((0,T);L^2_x)\), and satisfying \(\mathrm{div}(\rho\xi)=0\). Suppose \(\mathrm{sym}\,H\le K I,\ K\ge0\), and put
\[
 c=(T/\pi)\exp(\|m\|_{L^1_t L^\infty_x}/2),\qquad Kc^2<1 .
\]
For each weighted \(L^2\) force \(F\) there is exactly one \(\xi\in V\) with
\[
 ((D+m)\xi,(D+m)\zeta)-(H\xi,\zeta)=-(F,\zeta)\quad(\zeta\in V).
\]
It satisfies \(\|(D+m)\xi\|\le c\|F\|/(1-Kc^2)\). For \(u=(D+m-A)\xi\) this solves the solenoidal weak part of \((D+A)u=F\) modulo gradients.

## Why it works

CHECKED \(DA+A^2=\nabla e-\nabla^2 h\), hence \((D+A)u=D((D+m)\xi)+H\xi\). Product differentiation gives \(\mathrm{div}(\rho u)=(D+\mathrm{div}\,v)\mathrm{div}(\rho\xi)\). Along each trajectory, mass times the flow Jacobian changes by \(w=\exp\int m\) relative to its initial value. Apply the Dirichlet interval inequality to \(w\xi\) with weight \(1/w\) bounded above and below. Their ratio costs at most \(\exp\int\|m\|_\infty\). Thus \(\|\xi\|\le c\|(D+m)\xi\|\), giving coercivity and the estimate by Lax–Milgram. The adjoint of \(D\) is \(-D-m\).

## Limits

This selects initial data. Prescribing \(u(0)\) as well generally overdetermines the problem. Recovering \(u\) costs \(1+c\|A\|_\infty\). The separate acoustic contraction, Gevrey estimates and limiting argument are outside this check.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. A time interval with pinned ends manufactures a Poincaré constant that is absent on periodic zero modes.
- Three-dimensional incompressible Euler regularity (2026-12-28) — ARGUED possible test for a proposed shear cascade. With \(m=0\) check \(T^2\sup\lambda_{\max}(\nabla^2 p)<\pi^2\) first, then check the pressure and initial constraints separately. Untested.
