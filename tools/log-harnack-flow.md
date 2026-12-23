---
name: "Log-Harnack comparison by the linearized flow"
does: "Bound the directed relative entropy of two transition laws by the time integral of a mean-square tangent estimate."
use_when: "The reference Gaussian law becomes singular in the limit or worst case curvature diverges."
kind: "comparison"
field: "Stochastic quantization"
status: "proved"
checked: "Scan author checked the interpolation, time factor and direction in the finite-dimensional statement."
source: "Peroni and Weber, https://arxiv.org/pdf/2612.37339#page=23, Proposition 3.1, equations (3.2)–(3.6)."
found: 2026-12-23
---

## Statement

In a finite-dimensional Euclidean space take a conservative smooth diffusion with semigroup $P_t$, generator $L=\Delta+b\cdot\nabla$ and differentiable flow $X_t^z$ with derivative $J_t^z$. Assume the backward equation and differentiation under expectation hold for smooth bounded tests that are bounded away from zero and have bounded derivatives, and that these tests determine the entropy variational formula. Let $T>0$, $h=x-y$, $z_t=y+th/T$, and assume the displayed integral is finite. Then
$$D(P_T(x,\cdot)\Vert P_T(y,\cdot))\le (4T^2)^{-1}\int_0^T E|J_t^{z_t}h|^2\,dt.$$
A supremum over the whole segment inside the integral also works. The source specializes to the finite lattice scalar field with its mesh inner product.

## Why it works

Set $g_t=P_{T-t}e^\psi$. Differentiate $P_t\log g_t(z_t)$. The generator contributes $-P_t|\nabla\log g_t|^2$, the moving point contributes $E\langle\nabla\log g_t(X_t),J_t h/T\rangle$. Complete a square. Integrating leaves $P_T\psi(x)-\log P_T e^\psi(y)$. Take its supremum.

## Limits

The factor uses noise $\sqrt2$. For $L=\Delta/2+b\cdot\nabla$ double it. A bad short-time derivative estimate or a volume-sized input displacement can destroy the bound. Nothing here compares different generators automatically.

## Tried on

- Yang–Mills mass gap (2026-12-23). Open for the November two-resolution comparison. Test a common observation semigroup and differentiate only a change of initialization. Reject a path with an uncompensated four-volume cost or unequal generators with no bound on the drift error.
