---
name: Replicating a forest obstruction within a fixed nullity budget
does: Turn small multigraph obstructions into simple graphs by sharing split roots and charging cycles after identification.
use_when: A forbidden colouring lives in a multigraph and the simple-graph constraint destroys parallel classes.
kind: counterexample
field: Graphic matroids
status: proved
checked: CHECKED by Codex by component counting, parity and the two nullity budgets
source: https://doi.org/10.5281/zenodo.25656139 §§2–3, Lemma 2 and Proposition 3 pp. 1–3, §5 Lemma 6 p. 4
found: 2026-12-26
---

## Statement

PROVED. Fix integers k≥2 and t>3k(k−1)/2. Two simple graphs with the same 3kt edge labels can require exactly k+1 common forests in a partition. Here is the construction. Use k shared roots in each graph. In each of t blocks, use a private triangle with vertices 1,2,3 in G, and join vertex i to every root except the one indexed by (1,2,1)_i. Put its k−1 spokes and the opposite edge in group i. In H give each group one private vertex and distribute its k labels bijectively over edges from that vertex to the roots. A common forest is acyclic in both labellings.

## Why it works

CHECKED. Identify the roots. Each colour that was a forest gains nullity k−p≤k−1 where p counts old components meeting roots, including isolated roots. Indeed k−1 vertices and p−1 components disappear. Nullity adds over blocks glued at the identified vertex 4.

In G a block now has the six K₄ edge types, with multiplicities one on the triangle and k−1 elsewhere. In H each opposite pair is a parallel class. A common tree must be a star, since a path uses opposite ends. A k-colouring in G can have at most k(k−1) blocks defective after identification. In every other block each colour is a tree by counting. All stars would give centre counts x₁+x₂=x₁+x₃=x₂+x₃=1, impossible. Exactly one path is impossible because k−1 stars leave one label in each group. At least two paths charge H at least two units per such block. Its budget is also k(k−1), yielding the threshold. For the upper bound provide one star at each triangle vertex and k−2 at 4, placing each edge copy in a distinct available star at an endpoint. Splitting preserves forests.

## Limits

To obtain two labellings of one 2-connected graph, place G,H on opposite sides and swap them in the second labelling with disjoint label sets for the two sides. Connect corresponding distinct terminals by two disjoint length-two paths with common fresh labels. Any crossing cycle uses all new edges. Split them between colours. The paper also balances common trees for a strict fractional gap. That schedule is separate from this integral argument.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen unless gluing incurs bounded total loss independent of the number of blocks. A cost per interface invalidates the amplification.
- Aharoni–Berger common covering bound, ARGUED. Seek obstructions charging both matroids after bounded-rank identifications. This example saturates the plus-one bound and does not disprove it.
