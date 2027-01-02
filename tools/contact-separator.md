---
name: Separating extendible sets by contact counts
does: Bound how many sets a remaining component can touch after deleting high-contact vertices.
use_when: Forbidden induced paths limit extensions from both ends of a shortest connector.
kind: local-to-global
field: Graph algorithms
status: proved
checked: Codex checked layer freshness, the chord exclusions and the private-index count
source: https://arxiv.org/pdf/2612.35545v1 §4 Lemma 4.2, pp. 8–9, and §9 Proposition 9.1
found: 2026-12-26
---

## Statement

PROVED. Let a finite properly $q$-coloured graph have no induced path on $t\ge4$ vertices. Take a nonempty indexed family of nonempty vertex sets $A_i$. Assume that from each outside vertex adjacent to $A_i$ one can extend an induced path by $\ell\ge1$ edges entirely into $A_i$, with $2\ell+3\ge t$. Let $Q$ join indices whose sets intersect or are adjacent. Write $I(x)=\{i:N[x]\cap A_i\ne\emptyset\}$. Remove every $x$ with $|I(x)|\ge a$, $a>0$. In each remaining component $C$,
$\left|\bigcup_{x\in C}I(x)\right|\le(t-1)q(a+\Delta(Q))$.

## Why it works

CHECKED. Breadth-first layers in $C$ number at most $t-1$. Within one layer and colour take $J_x$ of contacts new to this layer, removing the entire past ball's contacts. For $i\in J_x\setminus J_y$, $j\in J_y\setminus J_x$, the sets must touch. Otherwise join the nonadjacent $x,y$ by a shortest path with interior in the past ball. Neither fresh set sees that ball, and each misses the other endpoint. Also each endpoint lies outside its own fresh set because its predecessor in the past ball would otherwise see it. The root layer has only one vertex. Extending both ends makes at least $2\ell+3$ vertices without a chord. In a minimal subcover of the $J$ union take a private index of the first member. Every index outside that member is its neighbour in $Q$. Sum over colours and layers.

## Limits

The $q$-colouring can be existential for this estimate. At $\ell=3$ one obtains nine vertices. The §9 construction warns against substituting ten even with few contacts. I did not check every branch of the colouring algorithm.

## Tried on

- List colouring of longer induced-path-free graphs (2026-12-26) · ARGUED. A direct extension to $P_{10}$ fails the length test. One needs a longer arm or extra separation.
- Yang–Mills (2026-12-26) · ARGUED. No direct use. Large grids contain arbitrarily long induced lines.
