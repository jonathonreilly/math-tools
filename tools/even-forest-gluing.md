---
name: Two-stage gluing on an even subgraph and a forest
does: Glue cyclic constraints with flexible types and leave at most one exact prescription per block.
use_when: A piece can realize a single imposed value after coarse types on other ports are fixed.
kind: construction
field: Graph decomposition
status: proved
checked: Codex checked the abstract relation version including loops and parallel links.
source: https://arxiv.org/abs/2612.40142 §§5–6, pp. 20–22, Lemmas 5.2 and 6.1
found: 2026-12-26
---

## Statement

PROVED for signed flows, CHECKED in relation form. Take finitely many blocks with disjoint finite sets of ports, each block specifying feasible tuples. Pair some ports by binary relations, allowing self-pairs of distinct ports in one block. Values split into even values and two odd types. Assume:

1. Every link transmits each even value from either end to some even value at the other end. On odd values the relation contains all pairs of a designated type pattern (same or different, per link).
2. For every subset of links of even degree at each block, one can assign types simultaneously to their ends meeting the patterns. With these types fixed and all other ports even, each block has a feasible tuple and can accommodate any subsequent exact even value on any **one** even port.

Then there is a global solution with every unpaired port even, allowing any one such port to be fixed in advance. In the paper the even values are $\pm2,\pm4$, odd types have magnitudes $3$ or $\{1,5\}$, and chains flip type once per piece.

## Why it works

CHECKED. Take an inclusion-maximal even subgraph. Its complement has no cycle, including loops or parallel pairs, since adding a whole cycle preserves even degrees. Choose the odd types on the even subgraph. Root each complementary tree at the block carrying the prescribed port if present. Realize the root, propagate each resulting even output to an admissible child input and recurse. Every child has just one demand. The remaining links accept both realized values by their type guarantees.

## Limits

The simultaneous choice must leave freedom for every subsequent even demand. Pairwise compatibility alone does not do this. Two prescribed ports in the same tree may conflict. I did not check the paper's verification of the block hypothesis in all cases.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Existence of compatible labels gives no lower bound on their total Wilson weight. First check a single intertwiner with fixed spin magnitudes and one incoming even spin too large for the others. Parity does not suffice.
