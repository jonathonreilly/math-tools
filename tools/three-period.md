---
name: Three-period dilation filter with mixed forces
does: Extract the signed departure from a bulk plus inverse-fourth-power energy law.
use_when: Three temporal sizes can be compared at exactly the same coupling and spatial mesh.
kind: comparison
field: Lattice field theory
status: proved
checked: 2511 B1–B3 rederived the identity, Lean checked scalar constants and cancellations
source: [Methods L410–431](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L410-L431), [check C108–115](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L108-L115) and [check C371–382](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L371-L382)
found: 2026-12-19
---

## Statement

On nondegenerate periodic SU(2) lattices $n^3\times m$ put $S=\sum_p(1-\mathrm{ReTr}U_p/2)$ over six plaquettes per site, $Z_m=\int e^{-\lambda S}dH$ for probability Haar, $e_m=E_\lambda S/(n^3m)$, $g_m=E_\lambda|\nabla S|^2/(n^3m)$ in unit sphere metrics. Put $x_m=(m/n)^3\log(Z_m(\beta)^2/Z_{2m}(\beta))$, $y_m=x_m/(1+x_m)$. Then $y_b-y_{2b}=2b^4\int_0^\beta(17e_{2b}-e_b-16e_{4b})d\lambda/[(1+x_b)(1+x_{2b})]$ and $12(6-e_m)=\lambda g_m$.

## Why it works

Differentiate log partitions from zero. Each trace is a degree-one spherical harmonic in four links, so integration by parts gives the second identity.

## Limits

Keep cross terms in the squared sum of forces. The filter annihilates both constants and $m^{-4}$. Five dimensions would require 32 in place of 16.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked as a diagnostic only. A positive radiative plateau passes with zero signal. Adjacent refinements cannot replace doubled periods and the integral crosses intermediate coupling.
