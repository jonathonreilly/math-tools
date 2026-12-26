---
name: Removing a clique completion by nested neighborhoods
does: Join a path cover without using added edges inside its endpoint class.
use_when: Incomparable neighborhoods force adjacency and a maximum independent set supplies Hall inequalities.
kind: local-to-global
field: Graph theory
status: proved
checked: CHECKED by Codex for the greedy joining step and reduction from a maximum independent set
source: https://hexagonmath.org/2612.08362v1 · §2 conditions H and N, §3 joining theorem and endpoint corollary
found: 2026-12-26
---

## Statement

PROVED. In a finite simple graph with partition $K\sqcup I$, I independent, write $R_z=N(z)\cap I$ for $z\in K$. Require $|\bigcup_{z\in J}R_z|\ge|J|$ for every independent $J\subseteq K$, and comparable rows under inclusion for each nonadjacent pair in K. A nonempty vertex-disjoint spanning path cover with both ends of every path in K (singletons allowed) implies a Hamiltonian path with both ends in K. Thus completing K to a clique preserves existence of such a path.

## Why it works

Delete added edges to obtain a cover. PROVED in §3, induction by merging adjacent ends or deleting the smaller of two nested ends reduces failure to two paths. Reserve points $X\subseteq I$ by cutting them out of paths. In a maximal obstruction there are $|X|+2$ paths with ends either small ($R_z\subseteq X$) or full ($R_z\supseteq X$), and small ends on different paths nonadjacent. Cutting along a clean end row, then a second row if the opposite end is incomparable, enlarges X.

CHECKED. With $|X|+1$ such paths, order by increasing minimum end degree into X. The ith minimum for $i\le|X|$ is at least i, since otherwise i minimizing small ends have nested union of size below i. Facing ends at gap i share at least i choices. Join greedily. If I is maximum, replacing its neighbors by J proves the first hypothesis. In an induced-$2K_2$-free graph two incomparable nonadjacent rows would exhibit the forbidden pair.

## Limits

Endpoint class matters. The argument does not fix the two vertices individually. I did not check every enlargement case, the numerical cover existence proof or its Lean archive.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No gauge use seen.
- Induced-tree traceability conjecture (2026-12-26) · Open direction beyond the paper's graph class. Test whether each incomparable nonedge admits a local rotation replacing nesting. A cover forced to end in I already defeats direct use.
