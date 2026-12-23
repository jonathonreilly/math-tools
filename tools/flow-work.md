---
name: Conditional flow reweighting for coarse actions
does: Estimate an unnormalized coarse density using conditional transports and invariant updates.
use_when: A blocking map leaves a hard integral over hidden coordinates.
kind: construction
field: Statistical computing
status: tested-only
checked: Dec 7 scan describes statistical fits
source: [arXiv 2612.06428](https://arxiv.org/abs/2612.06428) §§2–4, [2026-12-07 L43–49](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-07-luna.md#L43-L49)
found: 2026-12-07
---

## Statement

At fixed coarse $y$ take positive integrable densities $p_j(z;y)$ with $p_0$ normalized and $p_m$ the joint target including coordinate Jacobians. Start at $p_0$. At step $j$ apply a differentiable bijection $T_j$ with differentiable inverse, multiply the weight by $p_j(T_j z;y)|\det DT_j(z)|/p_{j-1}(z;y)$, then apply a kernel preserving normalized $p_j$. The expected product is $\int p_m(z;y)dz$.

## Why it works

Weighted pushforward produces $p_j$ before every invariant update. Regress the coarse action only after this correction.

## Limits

Taking the logarithm loses unbiasedness. Rare paths can dominate the mean.

## Tried on

- Yang–Mills mass gap (2026-12-07): Untested. The scan found statistical guidance in a sigma model. Check uniform two-sided action errors and gauge covariance before using a fit.
