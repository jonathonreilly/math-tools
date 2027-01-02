---
name: Geometric shrinkage from disjoint interior disks
does: Converts a comparison with disjoint disks into a geometric rate along a nested chain even without one-step contraction.
use_when: Only selected levels have good geometry and the number of intermediate levels is uncontrolled.
kind: multiscale
field: Complex dynamics
status: proved
checked: CHECKED by the reader for the relative area constants and the tail recurrence.
source: https://github.com/elliotglazer/mlc-audit/blob/242eef79a65955d26c7975f92cfb57486daa4030/manuscript/audit.pdf Volume I assessment §3 PDF p. 6 (printed p. 4), chapter 01 pp. 12–13
found: 2026-12-26
---

## Statement

PROVED (packing implication). Let nonempty compact planar sets $N_j$ be decreasing and suppose
\[
D(a_j,r_j/4)\subset N_j\subseteq\overline D(a_j,Cr_j)
\]
with $C>1/4$, positive $r_j$, and all inner disks pairwise disjoint. Put $d_j=\mathrm{diam}\,N_j$. Then for $l\ge0$
\[
d_{j+l}\le 8C(1-1/(64C^2))^{l/2}d_j .
\]
A countable family with the same comparisons and disjoint inner disks in a bounded region has null limsup even without nesting.

## Why it works

CHECKED. All future inner disks lie within distance $d_j$ of $a_j$, while $d_i\le2Cr_i$. Thus $S_j=\sum_{i\ge j}d_i^2\le64C^2d_j^2$. Subtract $d_j^2$ from this **tail** to contract it. In the nonnested case finite total disk area gives summable outer areas. In the audit the counted levels end in primitive letters. A fibre meeting the copy must first be shown to stay there by continuity of each finite strip test away from exceptional contacts. Inferring saturation from the desired global connectivity would be circular.

## Limits

The rate counts witnessed levels only. The uniform primitive comparison is input here. Neither that full proof nor the separate finite lower-bound certificates were verified. A few good numerical radii cannot supply a uniform upper comparison.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Open as a diagnostic only. A squared defect controlled by disjoint future dissipation would telescope this way. First check for the same charge being counted in many nested volumes. Wilson free energies supply no such disjoint budget here.
