---
name: "Partial cancellation of odd faces"
does: "Convert fractional dual join loads into a weighted fractional coloring while leaving chosen face defects."
use_when: "Eliminating all odd faces overloads a small set of primal vertices."
kind: comparison
field: "Planar graph coloring"
status: proved
checked: "CHECKED by Codex. Checked the odd-face count after gluing and the expected coverage bound."
source: "https://hexagonmath.org/2612.07417v1 §§4–5, fractional covers and partial cancellation theorems"
found: 2026-12-28
---

## Statement

**PROVED**, ordinary case. In a connected finite loopless plane graph \(G\) let \(T\) be its odd faces, \(R\) any even set of faces, \(s=|R|\), \(Q=T\triangle R\). Give edges nonnegative \(x_e\) with \(x(\delta_{G^*}S)\ge1\) whenever \(|S\cap Q|\) is odd. Split each \(x_e\) nonnegatively between primal endpoints and let \(b_v\) be the sum received. If nonnegative demands satisfy \(w_v\le w'_v(1-b_v)_+\), there is a weighting of independent sets covering each \(v\) to mass at least \(w_v\) with cost at most
\[
 \max\left\{\max_v w'_v,\max_{uv\in E}(w'_u+w'_v),
 \max_{C\ {\rm odd\ cycle}}\frac{2\sum_{v\in C}w'_v}{|C|-2+2/s}\right\}.
\]
Omit empty maxima and the cycle term for \(s=0\).

## Why it works

**CITED** Edmonds–Johnson gives a random edge set in the dual of odd-degree set \(Q\) with marginals at most \(x\). Remove cycles to make it a forest. Delete the corresponding primal edges. **CHECKED.** No cut is deleted in full. Each merged face corresponds to a forest component with an even number of \(Q\)-vertices. Its length is odd only when it contains an odd number of \(R\)-faces, hence at most \(s\) such faces remain. Apply the paper's §4 cover bound to the new graph with \(w'\). Mark one end per deleted edge at probabilities proportional to its split, remove all marked vertices from all sets, and average. The chance of removing \(v\) is at most \(b_v\).

## Limits

The auxiliary face bound uses a circular coloring obtained by routing dual residues, then disjoint arcs with length equal to demand. A positive demand cannot be paid at load one. The forest step uses planarity. I did not check the signed version or optimize the load LP.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED.** No direct use. The complement of a dual forest need not implement face mergers in four dimensions. An abelian parity field already has this operation.
