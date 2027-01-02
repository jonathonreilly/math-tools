---
name: Prescribed lengths by padding parity linkages
does: Realize arbitrarily long prescribed paths with fixed branch vertices in several uncountably chromatic hosts.
use_when: Lengths must be chosen after the endpoints and several paths can have the same ends.
kind: construction
field: Infinite graph theory
status: proved
checked: Codex checked finite-neighbour closure, parity adjustment and odd-subdivision loss by hand
source: https://github.com/jrusakie/erdos62-partial-results/blob/0b5200b0248a1b2d11d825f7195f7451f7a04df6/linkage.pdf §§2–3, pp. 2–3, Lemmas 3–4 and Theorems 1–2
found: 2026-12-26
---

## Statement

PROVED. Given finitely many simple graphs of uncountable chromatic number, a finite set $U$, a bipartite graph $B$ on it and a finite list of $k$ unordered pairs of different elements (repetition allowed), one **can choose** an injection per host embedding $B$ such that for some common integer $L$ every vector in $[L,\infty)^k\cap\mathbb Z^k$ is realizable in each host as path lengths for the listed pairs, with interiors pairwise disjoint and avoiding $U$'s image. Extra edges are allowed.

## Why it works

PROVED. Discard edges which, for some $t\ge2$ and finite forbidden set avoiding their endpoints, cannot sit in a $K_{t,t}$ avoiding that set. If the discarded graph were uncountably chromatic, take a least-cardinality such induced subgraph and filter it by initial segments closed under finite common-neighbour sets of finite nonempty subsets. Each successive block is smaller, hence countably colourable. A new vertex with infinitely many earlier neighbours would make any chosen edge to them extendible. Choose $t$ earlier neighbours including the endpoint and avoiding the forbidden set. Their common neighbourhood is infinite since it contains the new vertex outside the closure. Thus only finitely many earlier neighbours occur. Greedy inter-block colours paired with within-block colours give a contradiction.

CITED. Use Komjáth connectivity inside the remaining high graph (order $|U|+2k+1$), embed $B$ via another biclique and allocate distinct incident neighbours. After deleting the branch vertices, use Menger access to a finite parity-linked core (compactness, Nguyen and Kawarabayashi–Reed, Lemma 4). Precompute all $2^k$ parities per host. CHECKED. A single original edge per path becomes a path of length $2a+1$ in a fresh $K_{a+1,a+1}$, adding exactly $2a$. No second padding of a new edge is needed.

## Limits

No effective threshold or infinite simultaneous avoidance. The cited connectivity and linkage results and the author's partial Lean development were not replayed. A bipartite core and interior-disjoint paths of lengths at least two always extend to a three-colouring.

## Tried on

- Erdős 62 (2026-12-26) · CHECKED. Odd uniform length $\ell$ multiplies girth and edge count by $\ell$ and preserves the minimum number of monochromatic edges since each bad old edge forces and needs exactly one bad step. This transfers cut obstructions but fails for the four-colour target by the preceding colouring.
- Yang–Mills (2026-12-26) · ARGUED. No direct use. Even the first fresh biclique test fails at bounded degree.
