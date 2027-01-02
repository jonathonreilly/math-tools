---
name: Cube prefixes for certifying comparison networks
does: Reduce the verification domain of a suffix to a product of monotone Boolean cubes.
use_when: A long fixed network has repeated disjoint blocks and a short expensive suffix.
kind: computation-to-proof
field: Sorting networks
status: proved
checked: Codex checked the image by induction, enumerated the middle images, and kernel-checked the printed network masks and corrected example.
source: https://doi.org/10.5281/zenodo.25653543 (pp. 5–6, Table 2, Props. 4.4 and 4.6, Example 4.7)
found: 2026-12-26
---

## Statement

PROVED for the stated blocks. CITED general cube fact, CHECKED by induction. On a block of \(2^d\) wires indexed by \(d\) bits, for each bit in turn compare every pair differing in that bit, sending the minimum toward zero. On binary data the image is exactly the set of order-preserving maps \(\{0,1\}^d\to\{0,1\}\), in the coordinate order. For disjoint blocks the image is the Cartesian product. To prove that a subsequent fixed list of compare-exchanges sorts inputs over every linear order, it suffices to check that product and retain just the distinct outputs at any intermediate cut.

## Why it works

CHECKED. Process the last bit after the two smaller cubes. Pointwise minimum and maximum preserve all earlier inequalities and order corresponding entries across the two halves. Every target labeling is already fixed. Enumerate by starting with both one-bit values on a singleton, then forming ordered pairs of smaller maps \(u\le v\). Thresholding at any value commutes with each comparator and detects any strict output inversion. Permutations of the input multiset are automatic.

CHECKED. On blocks of 8, 4 and 1 wires this gives \(20\cdot6\cdot2=240\) states. Applying the next 13 gates of Table 2 leaves 63 distinct outputs. The last 16 gates suffice. The scan's [second implementation](../work/2026-12-26/b19/Network.lean) uses one integer per wire. With \(N=8192\), mask \((2^N-1)/(2^{2^i}+1)\) alternates runs of \(2^i\) ones and zeros from the low end, by geometric summation. Thus the rows run over all complemented 13-bit indices. AND and OR implement the gates. Lean checked adjacent inclusions after all 45 gates. The interpretation of masks and the threshold argument here are by hand.

## Limits

CHECKED. The paper's example has equal adjacent sorted pairs on its first block, so the second layer keeps 0101. [Direct computation](../work/2026-12-26/b19/Stages.lean) leaves a descent at wires 7 and 8 after stage B. The final result stands. Dedekind numbers grow too quickly to make large single blocks cheap. Supersets of the true intermediate image are safe for inclusion proofs, subsets are not.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A coarse spin threshold would have to commute with every integration or update. Averaging two unequal values already fails the threshold identity.
- Minimum sorting-network size (2026-12-26). ARGUED. Useful for verifying new upper bounds with fixed prefixes. A lower bound would require covering all relevant prefixes. This check makes no optimality claim.
