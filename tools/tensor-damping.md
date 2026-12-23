---
name: Moment matching with tensor-uniform damping
does: Compare many simultaneous propagators without a factor counting sites.
use_when: The local error vanishes cubically in the same loss that damps both multipliers.
kind: comparison
field: Harmonic analysis
status: proved
checked: Scan author checked noncompactness on gauge-invariant plaquette characters
source: Hexagon 2612.04500v2 [Buttigan, electric propagation, §7, Theorems 9–10](https://hexagonmath.org/pdf/2612.04500v2) [2026-12-19 L220–228](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L220-L228)
found: 2026-12-19
---

## Statement

In a common orthonormal eigenbasis assume $|a_i|,|b_i|\le e^{-cy_i}$ and $|a_i-b_i|\le Cy_i^3$, $y_i\ge0$, $c>0$. Uniformly in the finite label list, $|(\prod a_i)^m-(\prod b_i)^m|\le CmY^3 e^{-c(m-1)Y}=O(m^{-2})$ for $m\ge2$, $Y=\sum y_i$. In SU(3) set $\delta=E_W(1-\Re\operatorname{tr}g/3)$ for normalized Wilson convolution. A jump with probability $p=4/5$ to a uniform conjugate of $\operatorname{diag}(1,e^{2ix},e^{-2ix})$, $\sin^2x=3\delta/(4p)$, otherwise identity, gives error $O(\delta^2)$ at $\lfloor t/\delta\rfloor$ for fixed $t>0$.

## Why it works

Match the second loss $\delta^2/p$ to the Wilson leading $5\delta^2/4$. Telescope over links then time, keeping $m-1$ full damped factors. Maximize in $Y$.

## Limits

Other fixed jump probabilities give first-order error. Interactions require uniform control of representation bandwidth. Norm approximation gives no trace bound.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for traces. High regular-class character ratios vanish so four-link eigenvalues approach $(1/5)^{4m}$ at fixed mesh. The physical operator remains noncompact even with invertible magnetic weights.
