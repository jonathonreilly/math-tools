---
name: Certifying two end replacements in a grid merger
does: Reduces the verification of two local circuit edits to partitions of small total size.
use_when: The unchanged prefix is a known grid merger body with independent terminal subcircuits.
kind: computation-to-proof
field: Sorting networks
status: proved
checked: CHECKED the complete reduction by conservation of zeros at both ends.
source: https://hexagonmath.org/2612.05751v1 §§2–3, diagram and end replacement lemmas
found: 2026-12-22
---

## Statement

PROVED. A Boolean diagram is an $H$ by $m$ array of zero prefixes in its rows with lengths $m\ge z_1\ge\cdots\ge z_H\ge0$. Suppose a comparator merger sorts all these inputs in a layout in which reflection with bit complementation preserves the diagram class and interchanges the ends. Its body is followed by disjoint end lists on the first and last $w$ wires, $2w\le Hm$. Replace either or both by comparator lists confined to the same respective wires. Correctness is equivalent to agreement with the original on the first $w$ outputs for every diagram with $\sum z_i<w$ and the corresponding last-output check on diagrams with fewer than $w$ ones.

## Why it works

CHECKED. If there are at least $w$ zeros, all the first $w$ outputs of the correct network are zero. That end list preserves its zero count, so its inputs were already all zero and any new end list works. The same argument applies to ones at the other end. Untouched outputs are identical. Enumerate just partitions of integers below $w$ into at most $H$ parts bounded by $m$, padding with zeros. Reflect and complement the inputs for the second test, evaluating the actual high circuit. The Boolean reduction extends to ordered keys by thresholding.

## Limits

ARGUED. Verify the common body and isolation of the lists, including commutations in a backwards scan. A change that crosses an end boundary loses the argument. I did not replay the many individual comparator lists or the two-lane recurrence.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. A sector with fixed total charge need not saturate any local boundary states.
- Minimum sorting network size (2026-12-22). PROVED use in §3. Test terminal edits after fixing the interior exactly.
