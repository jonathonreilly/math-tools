---
name: Sibling recovery from level sums
does: Recover the off-path subtrees of a binary tree from one selected group sum per depth and known expansion rules.
use_when: Only one root-to-leaf path stays unknown, and every revealed node determines all its descendants.
kind: construction
field: Combinatorics of trees
status: proved
checked: CHECKED by Codex by triangular elimination and a two-path obstruction. No implementation replay.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000008-threshold-mpc-in-the-head/README.md#tables Tables | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000008-threshold-mpc-in-the-head/lean/README.md#L128 correlated-tree statements | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000006-faest/README.md#potluck related preprocessing
found: 2026-12-22
---

## Statement

**PROVED** in the correlated-tree case of 000008. In a full binary tree of height \(h\), labels belong to an abelian group and a node's label and public position determine its two child labels. Suppose the total \(w_d\) at each depth \(1\le d\le h\) is known. Store \(L_d\), the sum of all left child labels at that depth. For any chosen leaf, supply only the sum on its sibling's side at each depth, \(L_d\) or \(w_d-L_d\). These \(h\) values and the path determine every sibling label. Conversely the sibling labels give those selected sums. When all \(w_d=w\), the full precomputed table needs only \(h+1\) group elements.

## Why it works

**CHECKED.** At depth one the selected sum is the sibling. At depth \(d\) every parent except the path parent lies in a recovered subtree. Expand each to its selected child and subtract their sum. Only the new sibling remains. Conversely expand the earlier siblings and add their selected children to the current one. No linearity of the expansion functions is needed.

## Limits

The bijection is between feasible lists of selected sums and sibling labels, for a fixed path. It does not reconstruct arbitrary hidden labels or guarantee small decoding time. If two parents are still unknown a single side sum can be unchanged by opposite label changes. For labels lacking deterministic expansion even an off-path parent may be insufficient.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed for ordinary blocking.** Coarse link products do not determine their factors. Insert \(g,g^{-1}\) between two factors. This preserves the product while changing possible finer sums. The expansion hypothesis fails before any estimate.
