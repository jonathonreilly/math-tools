---
name: Charge common supports to intervening crossings
does: Bounds pairs of exposed bends by the number of intersections of their graphs.
use_when: A dual sweep turns a crossing into two distinct contacts of one affine majorant.
kind: counting
field: Discrete geometry
status: proved
checked: CHECKED by Codex by interpolation. Lean 4.37.1 checked the eight-point counterexample's genericity, supports and active lines. Source attachment inspected only.
source: https://doi.org/10.5281/zenodo.25653382 §§3, 6 pp. 4–7 and attached Lean file lines 2728–2741, 2875–2878, 3775–3780
found: 2026-12-26
---

## Statement

PROVED in the source attachment for the halving sweep. CHECKED here in the following generality. Take finitely many labeled continuous real graphs on an interval, with finitely many intersections for each pair. Count unordered pairs of points on **different** graphs at distinct abscissae for which one affine function majorizes both graphs and meets each only at its assigned point. Their number is at most
\[
\sum_{i<j}\#\{x:f_i(x)=f_j(x)\}.
\]
Count a multiple intersection once for each participating pair. No differentiability is needed.

## Why it works

CHECKED. At the two contacts the difference of the graphs has opposite strict signs. Charge an intersection strictly between them. For two candidate lines on the same graph pair, the first is below or equal to the second at both ends of its own contact interval, hence throughout it. The reverse holds on the other interval. Overlap of interiors forces equality on an interval, hence identical lines and, by strict contact, identical contacts. So a charge cannot recur.

PROVED in the attachment with bound \(\binom n2\). For \(n=2k\) points in general position with distinct abscissae and pair slopes, sweep the dual lines \(t\mapsto p_x t-p_y\). Follow the lowest \(k\) lines straight through internal swaps. Switch to the incoming line at the rank boundary. Each switch decreases slope and records a halving edge. At a proper crossing of two such edges the dual of their intersection has slope strictly between both pairs of one-sided slopes. Thus it supports both chains strictly at their bends. A single chain cannot have two such contacts. Each intervening chain intersection spends one distinct arrangement vertex. The crossing lemma then gives \(O(n^{4/3})\) edges.

## Limits

CHECKED. The one-per-chain-pair claim in the PDF, Prop. 6.2, fails for chains with strictly dropping slopes, even in the sweep. Literal strict concavity on every interval would exclude all linear pieces. Take the eight primal points
\[
 (5,-15),(-1,3),(-9,-5),\quad (7,-7),(-3,3),(-11,-21),\quad (1,60),(3,101).
\]
The first and second triples have lower envelopes
\[
 f(t)=\min(5t+15,-t-3,-9t+5),\qquad
 g(t)=\min(7t+7,-3t-3,-11t+21).
\]
On \([-4,4]\) the last two lines are below both envelopes. In each triple the two remaining lines are above the other minimum, so the two envelopes give the other two active tracks. At a bend the tied outgoing and incoming lines straddle rank four. At a mutual intersection both tracks continue straight. The supports \(0,-4t\) touch \((f,g)\) strictly at \((-3,-1)\) and \((1,3)\), respectively, in the same graph order. In primal coordinates the two proper crossings are \((0,0)\) and \((-4,0)\). The chain intersections charged lie at \(-5/4\) and \(4/3\), in disjoint intervals.

[Lean](../work/Tangents.lean) checks all 28 pair slopes are finite and distinct, both strict supports, the competing line inequalities and the two low lines. [Log](../work/Tangents.log). The interpretation as the same two sweep tracks follows by hand from the straight-through rule. Beyond the displayed interval slope drops preserve strict support. This refutes the proposed uniqueness argument. The sharper global count in the PDF could still have a different proof. No replay of the author's Lean or audit of the generic-position reduction.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, failed as a pressure argument. Two extensive convex log partitions have no supplied bound on the number of switches, and the charge would control a count, not the size of their difference.
- Planar k-set problem (2026-12-26), ARGUED, open. Restrict the charge to vertices below the relevant level. A family spending a constant fraction of these vertices rules out a saving by that count alone.
