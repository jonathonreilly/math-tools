---
name: Partitioning shared wave packets by successive counts
does: Groups packets across many trees with comparable occupancy at every scale and no loss in the summed square-function energy.
use_when: Many sums reuse the same smaller sums and a separate large subset for each root would destroy compatibility.
kind: multiscale
field: Harmonic analysis
status: proved
checked: CHECKED by Codex the prefix restriction, intermediate-scale loss and energy comparison. The packet geometry and the final restriction estimate are separate.
source: https://arxiv.org/pdf/2612.41328 §4, Lemma 4.4, PDF pp. 17–19, (4.18)–(4.20)
found: 2026-12-26
---

## Statement

PROVED in the packet setting. CHECKED in the following discrete form. Take a finite layered diagram of binary sums of height \(D\ge1\). Every node of height \(d>0\) has two specified children of height \(d-1\). A child can be used by several parents. Leaves are empty or contain one packet. Count occurrences in the unfolded tree of each root. For applications requiring distinct packets within a root assume that each one occurs at most once there.

For integer \(1\le h\le D\) there is a partition at each root with the same label set of size at most \(M=(D+1)^{\lceil D/h\rceil}\). For each label and height, any two nonempty restrictions to nodes of that height, even under different roots, have packet counts within a factor \(2^{h+1}\). At the selected heights \(0,h,2h,\ldots,D\) (include \(D\) once) the factor is two. Restrictions with a given label reaching the same node are identical whenever nonempty.

For complex packet values \(f_j\), \(p\ge2\), at each root,
\[
 \sum_\alpha\Big(\sum_{j\in\alpha}|f_j|^2\Big)^{p/2}
 \le\Big(\sum_j |f_j|^2\Big)^{p/2},\qquad
 \Big|\sum_j f_j\Big|^p\le M^{p-1}\sum_\alpha\Big|\sum_{j\in\alpha} f_j\Big|^p .
\]
Both hold under any common nonnegative integration weight.

## Why it works

CHECKED. Start with the empty label at leaves. At each node sum all groups with identical labels from its children. Only at selected positive heights, append the integer part of the base-two logarithm of each positive count. There are at most \(D+1\) choices each time. All packets in a given node group travel together on any fixed path to the root. Thus the restriction of a final label down that path is either empty or the whole node group with the corresponding prefix. This also proves compatibility for shared nodes.

At an intermediate height there are between one and \(2^h\) nonempty pieces at the preceding selected height. Those pieces share a count bin, giving the claimed factor. Superadditivity of the power \(p/2\) on nonnegative numbers proves the first energy inequality. Hölder proves the second.

## Limits

The count concerns occupied slots. A canceled function sum may still have occupied slots. Unfolding arbitrary overlaps can count the same object several times. The second estimate loses a power of \(M\), which can preclude an endpoint bound. Choosing \(h\) proportional to \(D\) makes \(M\) polynomial in \(D\) at the cost of exponential variation in occupancy.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED untested for grouping connected block contributions shared by the two periodic volumes. First check that the same contribution receives compatible restrictions on both sides before absolute values are taken. If an uncanceled \(M^{p-1}\) grows with the number of scales, this fails the fixed-budget test.
- Fourier restriction conjecture (2026-12-26) — ARGUED open transfer to packet decompositions over higher-dimensional caps. First test whether the geometry gives unique descendant slots or controlled bounded overlap after unfolding.
