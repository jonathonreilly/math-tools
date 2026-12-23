---
name: Matched residual powers in two sublevel volumes
does: Bound a partition ratio when common residual powers cancel.
use_when: Two actions share many transverse constraints but have different exceptional sets.
kind: bound
field: Geometric analysis
status: proved
checked: Scan author checked layer-cake exponent. No replay of formal files
source: [sublevel bounds](https://github.com/tonnestate/YM-001-research/blob/577f0bc70287100bd497bdf9499bd467ef6b0a71/formal/YM001/YM_TONN_SU2BoxVol.lean#L252-L295) [trajectory file](https://github.com/tonnestate/YM-001-research/blob/577f0bc70287100bd497bdf9499bd467ef6b0a71/formal/YM001/YM_TONN_SU2BoxHG.lean#L225-L294) [Tonn's IVT note](https://github.com/tonnestate/YM-001-research/blob/577f0bc70287100bd497bdf9499bd467ef6b0a71/formal/YM001/YM_TONN_IVTTrajectory.lean#L5-L16) [2026-12-19 L471](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L471)
found: 2026-12-19
---

## Statement

At fixed side $L$, take finite measures and nonnegative actions with sublevel masses $F_1(t)\le K_Lt^{9/2+3m/2}$ near zero and $F_0(1/\beta)\ge b_L\beta^{-3-3m/2}$ eventually for the same $m\ge0$, $b_L>0$. Then $Z_1/Z_0=O_L(\beta^{-3/2})$ for $Z_i=\int e^{-\beta S_i}$.

## Why it works

Integrate $F_1$ against $\beta e^{-\beta t}dt$ and bound the tail exponentially. The denominator pays at most a factor $e$ on its small sublevel. Only the difference of powers remains.

## Limits

Constants and the onset of the bounds may depend on side. An intermediate-value crossing gives no running law.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked at fixed SU(2) box for the cited twisted and untwisted powers. A trajectory reaching a prescribed defect at each side need not diverge or match the prescribed sequence.
