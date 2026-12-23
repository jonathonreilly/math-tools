---
name: A four-position character for detecting unequal orbit means
does: Detects orbit dependence of an entire family of adjacent-pattern statistics without enumerating orbits.
use_when: A zero-mean invariant sees the terminal positions and a single unmatched rank randomizes its sign.
kind: counting
field: Permutation statistics
status: proved
checked: CHECKED the extended statement by direct counting, with the last scalar inequality in Lean.
source: https://hexagonmath.org/2612.05759v2 §§2, 8 and 10, consecutive length four and open ranges. Hand extension in work/suffix-proof.md.
found: 2026-12-22
---

## Statement

PROVED by the paper for consecutive patterns of length four using insertion. CHECKED here by a different argument for the following larger class. For any $n\ge k\ge4$, fix a permutation pattern of length $k$ and require an arbitrary subset of its gaps to have adjacent positions, including the final three gaps. Other gaps are unrestricted. Count increasing position tuples with those adjacencies and that relative value order, without endpoint anchors. The count does not have the same mean on every orbit of Lehmer rotation.

## Why it works

CHECKED. Number positions from zero. The digit $L_i$ counts smaller values to the right. Rotation adds one modulo $n-i$ to each digit. The sign $(-1)^{L_{n-4}+L_{n-2}}$ is invariant because both moduli are even. It is balanced over all permutations by swapping the final two values. A nonzero mean of the count times this sign therefore rules out equal orbit means.

Any position tuple missing both final positions contributes zero by the same swap. A tuple ending at the last position contains the last four and contributes the same signed $1/k!$ for every such tuple. For a tuple ending one place earlier the first three values $A,B,C$ of the last four are selected. Conditional on an occurrence the final free value has $k+1$ equally likely insertion ranks. Moving it across $A$ flips the parity of the first digit while preserving the comparison with $C$. Both signs occur, so the magnitude is strictly below $1/k!$. Translating these tuples one place right injects them into those ending at the final position. At least one terminal tuple exists. Their total cannot cancel.

## Limits

ARGUED. A prescribed anchor can invalidate translation. With fewer final adjacencies the last four need not all be selected. The [extended proof](../work/2026-12-22/b05/suffix-proof.md) gives a different quadratic test for classical occurrences. Only scalar implications are in [Lean](../work/2026-12-22/b05/SuffixCheck.lean).

## Tried on

- Yang–Mills (2026-12-22). ARGUED. A conserved sign can distinguish sectors but has no energy scale. No direct use for the positive trace bound.
- Elder's Lehmer rotation question on higher patterns (2026-12-22). CHECKED by hand for the indicated single patterns, including every consecutive pattern of length at least four. General adjacency masks and linear combinations remain outside this argument.
