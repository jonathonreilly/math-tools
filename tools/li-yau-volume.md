---
name: Volume growth and same-ball Poincaré from kernel Li–Yau
does: Convert a pointwise logarithmic heat estimate into metric volume and oscillation bounds.
use_when: The heat kernel is accessible but an enlarged-ball Poincaré estimate would lose locality.
kind: local-to-global
field: Dirichlet forms
status: proved
checked: none
source: [arXiv 2612.09973](https://arxiv.org/abs/2612.09973) Assumption 1.1 and Thm A, [2026-12-08 L17–19](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-08-luna.md#L17-L19)
found: 2026-12-08
---

## Statement

Take a regular strongly local symmetric form on a connected locally compact separable metrizable space with at least two points and full-support Radon measure. Assume energy densities $\Gamma$ exist, the intrinsic metric is finite, complete and compatible, and the symmetric semigroup kernel is finite, positive, continuous and satisfies composition. If $\Gamma_y(\log p_t(x,y))\le\delta\partial_t\log p_t(x,y)+\Lambda+A/t$ a.e. in $y$ for all $x,t>0$ (all $x$, positive time), $\delta\ge1,\Lambda\ge0,A>0$, then $V_x(R)/V_x(r)\le C(R/r)^{2A/\delta}e^{\sqrt\Lambda R}$ for $0<r\le R$. On a radius $r$ ball $B$, $\|f-f_B\|_2\le Cr e^{C\sqrt\Lambda r}\|\sqrt{\Gamma(f)}\|_2$ with both norms on $B$, for real local form functions near its closure. Constants depend on $A,\delta$.

## Why it works

Integrate the differential inequality along space-time paths. Kernel comparison and local volume control let one chain oscillations inside the ball.

## Limits

A global diameter growing with dimension can destroy the constant.

## Tried on

- Yang–Mills mass gap (2026-12-08): Open. First test the kernel inequality uniformly past the intermediate-coupling curvature obstruction.
