---
name: Bounding label errors under an additive packing allowance
does: Convert a bounded number of extra bins into a per-label bound on mismatched anchors independent of the number of jobs.
use_when: Full bins satisfy prioritized integer constraints but feasible imports from earlier labels remain possible.
kind: counting
field: Discrete optimization
status: proved
checked: CHECKED by Codex — verified both score scales and derived the per-label estimate by counting crossings of a prefix. No exhaustive enumeration.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Additive-hardness-and-unbounded-configuration-gaps-in-bin-packing-September-24-2026/Additive-hardness-and-unbounded-configuration-gaps-in-bin-packing-September-24-2026.pdf §3, scalar encoding and good anchors lemmas, §6 for the prefix application
found: 2026-12-26
---

## Statement

**PROVED, abstracted from the five-item construction.** Pack \(5B\) items of size greater than \(1/6\) into at most \(B+c\) bins of capacity 1, \(B,c\) nonnegative integers. Give each item an integer score of absolute value at most \(P\) with inventory sum zero. Suppose each feasible full (five-item) bin has nonpositive score, and every full bin of score zero contains exactly one item of each role \(X,D,A\) plus two other items. Labels \(1,\ldots,n\) on these three roles have equal inventories per role at each label. In each such zero bin require
\[
 3^{v_X}+3^{v_D}-2\cdot3^{v_A}\le0 .
\]
Put \(K=25c(1+5P)\). At most \(K\) items are outside full zero bins. For each label at most \(3K\) anchors (role \(A\)) are outside such bins or matched to at least one different label.

## Why it works

**CHECKED.** There are at most \(5c\) unfilled positions, hence at most \(25c\) items in nonfull bins. Their scores can pay for at most \(25cP\) strictly negative full bins by integrality. This proves the first bound. A larger label in either role would alone exceed twice the anchor's power of three. Thus for each prefix \(S\) every zero-bin anchor in \(S\) consumes an \(X\) and a \(D\) from \(S\). For either role \(r\), the number of exports from \(S\) equals \(O_A(S)-O_r(S)\), with \(O\) counting items outside full zero bins. Use just the prefix ending immediately below the label under study. Each role loses at most \(K\) anchors, with another \(K\) outside.

**PROVED implementation.** In the source, the size is \(1/5+\gamma p+\mu q+\nu w\). Take \(P=100^{11},\ \gamma=1/(1000P),\ \mu=\gamma/(1000\cdot3^n),\ \nu=\mu/1000\), with \(|w|\le6\), secondary scores \(q=3^v,3^v,-2\cdot3^v\) on the three roles and zero otherwise. The integer \(p\) aggregates ten homogeneous count equations in radix 100. Each five-item equation total has magnitude below 100, so vanishing reads off all equations successively. Lower-order contributions cannot pay for one positive unit at either integer scale.

## Limits

The per-label result can cost \(3nK\) globally. A chain of one-step imports can cross many prefixes with only one missing endpoint. No distinctness of encoded real sizes is required, but the original labeled copies must be available for the argument.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** Spin recoupling allows both upward and downward moves, so a conserved net label flux does not bound the number of crossings.
- **ARGUED — Quantitative configuration LP gaps (2026-12-26), untested beyond the source.** To lower-bound growth in the number of items, first control the size of the [competing trees](competing-trees.md) as a function of the allowance.
