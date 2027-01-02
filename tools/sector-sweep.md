---
name: Sectorwise tensor compression after a transport sweep
does: Preserve the causal order and dense local balance correction while compressing downstream storage.
use_when: Directions have incompatible upwind graphs and weak energy groups still affect the closure.
kind: other
field: Numerical transport
status: tested-only
checked: Codex checked the conditional local balance identity and the distinction between clipping and conservation. No benchmarks replayed.
source: https://arxiv.org/pdf/2612.35990v1 §§3.2–3.3, §4 Algorithm 1 and Eqs. (15)–(17), §5 numerical tests
found: 2026-12-26
---

## Statement

ARGUED, tested procedure. Consider a discrete ordinates sweep with sectors of directions each admitting one upwind order, solvable local systems $Au=r$ for each direction and energy group, and a separate uncompressed moment solve. At each element and sector expand incoming traces, solve all direction-group problems densely, correct negative entries, then compress the four indices (azimuth, polar direction, local degree of freedom, group) by successive tensor-train SVDs. Discard singular values below $\epsilon$ times the largest at each unfolding. Keep separate trains for different sectors.

Scale each nonzero group by dividing by its global Euclidean norm from the previous sweep and restore the scale on moment contraction. For initialization use the norm of the local source divided elementwise by the sum of mean opacity and time coefficient, omitting the common inverse mass matrix. Set identically zero groups to zero. Accumulate new norms before truncation and repeat with updated scales if the positive new-to-old ratios span more than a factor ten. Clip expanded inflow, time source and contracted group energies at zero. Solve the uncompressed balance equations. The tested relative temperature residual tolerance is $\max(10^{-6},0.1\epsilon)$.

## Why it works

CHECKED. With $w^\top=\mathbf1^\top A\ge0$ entrywise, $\mathbf1^\top r\ge0,\ w^\top u_+>0$, replacing $u$ by $u_+(\mathbf1^\top r)/(w^\top u_+)$ restores scalar balance with multiplier in $[0,1]$. This is a CITED fix applied before compression, when all entries are available. Group scaling protects weak channels from a single absolute threshold. The paper guards depth-three Anderson updates by positivity and a factor of 1.5 against both current and Picard temperatures, with Picard fallback.

## Limits

Truncation can reintroduce negatives. Clipping reads can add energy, so the separate moment balance matters. The scalar formula needs a nonzero denominator. Neither a global relative error per group, positivity of the compressed object nor nonlinear convergence follows from the singular-value rule. The authors report poor results from rescaling back to a noisy signed inflow.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested as exploratory storage for transfer contractions separated by representation. First compare the smallest sector contribution and the doubled log ratio against an exact small contraction. Entrywise clipping can destroy character cancellations or positivity as an operator. No certified error transfer.
