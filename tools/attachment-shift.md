---
name: Suspension by all attachment variables
does: Reduce a complex of partially attached graphs to the full attachment stratum with an exact homology shift.
use_when: Every missing attachment leaves a freely toggled edge in the outside graph.
kind: local-to-global
field: Graph property testing
status: proved
checked: Codex checked the cone contraction, threshold range and quotient map
source: https://hexagonmath.org/2612.05897v1 §7, attachment test and attachment shift
found: 2026-12-22
---

## Statement

PROVED. Let $P$ be a simple graph property closed upward under homomorphisms with first accepted clique order $k$. Let $a=2^j<k$ and $2\le k-a\le r<k$. For outside graphs $G$ on $[r]$ and $J\subseteq[r]$ attach every vertex of $J$ to all vertices of a new $K_a$, with no other cross edges. The rejected pairs form a complex $X$ in the outside edge and attachment variables. Put $P_a(F)=P(F*K_a)$, with $*$ the complete join, and let $D_r(P_a)$ consist of rejected outside edge sets. For augmented chains graded by cardinality over $\mathbb F_2$,
\[
 H_d(X)\cong H_{d-r}(D_r(P_a)).
\]

## Why it works

CHECKED. Rejection is equivalent to $P_a(G[J])=0$. The join is an induced subgraph. Conversely map the new clique and the outside vertices off $J$ separately into the same clique of order $\max(a,r-|J|)$, fixing $J$. If the maximum exceeds $a$, the target has just $r<k$ vertices, hence is rejected. Filter by $|J|$. At fixed $J$ the quotient ignores attachment deletions. For a proper subset an edge incident to a vertex off $J$ toggles freely, giving a cone by adjoining that edge whenever missing. The threshold ensures the empty face is allowed there. Only $J=[r]$ survives, shifting degree by $r$.

## Limits

At $r=k$ the outside clique already forces acceptance even with no attachments. Without monotonicity under homomorphisms the shared-clique reduction can fail. I did not recheck the complete evasiveness induction.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No direct application. An unpaid toggle that changes the action can contract chains without preserving weighted partition sums.
