---
name: Absorbing arbitrary powers on a partial cut system
does: Turn one boundary multitwist into a positive factorization even after prescribing two negative twist powers.
use_when: Long positive words for a central element contain repeated twists with a connected cut complement.
kind: construction
field: Mapping class groups
status: proved
checked: Codex checked the ordered extraction, length accounting and independence after capping.
source: [Positive factorizations of braid lifts and the covering degree](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.64/braid-lifts.pdf) · §3, pp. 5–7, Lemmas 3.1–3.3 and equation (7)
found: 2026-12-29
---

## Statement

PROVED. On a compact connected oriented genus $g$ surface with $b$ boundary circles fixed pointwise, suppose $g\ge4$ and $1\le b\le2g-4$, or $(g,b)=(3,1)$. Let $Z$ be the product of the right twists parallel to all boundary circles. For one or two disjoint simple closed curves $a_i$ whose simultaneous cut leaves a connected surface, and arbitrary integers $p_i\ge0$, $Z\prod_i t_{a_i}^{-p_i}$ has arbitrarily long words of positive nonseparating twists.

## Why it works

CITED positive relations furnish, inside words for $Z$, arbitrarily many repetitions of $(t_1t_2t_3)^2t_2t_1t_3t_2$ on an initial chain of four curves. For one boundary start with $(t_1\cdots t_{2g})^{4g+2}$, select the first five in each of six passes and the fourth in pass seven. The odd-chain relation gives the two boundaries of a genus-two piece followed by $t_4$, enabling (7). For more boundaries the input is the many-boundary relation cited in Lemma 3.3 followed by capping.

CHECKED. Maintain prefix $RP$ with $P$ the selected factors. Move a skipped twist past $P$ by $Pt_x=t_{P(x)}P$. The desired subword stays intact on the right. Curves 1 and 3 pair with 2 and 4 by a triangular matrix with unit diagonal up to signs, so no separating relation is possible even after capping. Select $p_i$ occurrences from $j\ge\max p_i$ repetitions, carry the resulting cut system to the target by identifying the cut surfaces, then cancel on the right. At least $10j-\sum p_i$ factors remain.

## Limits

Total length alone gives no prescribed subword. Separating curves and larger systems require new input. I did not verify the imported positive relations or all small-cover cases.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. Conjugation preserves a twist class, but long factorizations have no corresponding bound on amplitudes.
