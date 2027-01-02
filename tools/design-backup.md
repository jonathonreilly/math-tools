---
name: Transversal designs for separating two pursuit numbers
does: Build a graph where allowing a robber to remove one cop doubles the optimal team size.
use_when: One needs high local degree without squares and cheap simultaneous access to every neighborhood.
kind: construction
field: Extremal graph theory
status: proved
checked: Codex checked neighborhood multiplicities, the escape invariant and both strategies.
source: https://arxiv.org/pdf/2612.35905v1 §3 Lemma 3.1, Construction 3.6 and Prop. 3.7, pp. 9–11
found: 2026-12-26
---

## Statement

PROVED. Take $4\le k\le q$, a transversal design with $k$ groups of $q$ points, blocks meeting each group once and each cross-group pair once, and a nonempty finite simple $k$-regular graph $H$ of girth at least five properly edge-colored with $k$ colors. Use a copy of $H$ for each block. For point $x$ in group $i$ and color-$i$ edge $e$, add one vertex $m(x,e)$ joined to both ends of $e$ in every block containing $x$. Retain the original edges. Add one hub per color adjacent to every new middle vertex of that color.

This connected graph of order $(q^2+kq/2)|V(H)|+k$ needs exactly $k$ ordinary cops and $2k$ against an attacking robber. Cops place first, robber then selects a free vertex. Alternate team turns starting with cops, each token stays or moves one edge. Cops win on contact on their move. An attacking robber moving onto cops eliminates one and is caught if another remains there.

## Why it works

CHECKED. Every copy vertex sees one middle vertex per color. From the hubs cops can occupy exactly these for the chosen starting vertex, covering it and all exits. Doubling each token handles attacks. For the lower bound, same-color middle vertices have disjoint copy neighborhoods, distinct colors can meet in only one block and at most one endpoint. A square using one middle and three copy vertices would give a triangle. A square using a hub would require a repeated color. Thus there is no square.

Minimum degree is at least $2k$. A token dominates at most $2q$ of the $q^2|V(H)|$ copy vertices and the depth-two neighborhood gives $|V(H)|\ge k^2+1$. Fewer than $2k$ cops leave an undominated start. After they move, a stack away from the robber can protect at most one other exit by square-freeness, and its own only with a second cop. There is always a safe exit, maintaining the invariant.

## Limits

The design and coloring are inputs. For a prime power $q\ge k$, affine functions on $k$ distinct field elements give the design. I did not check the small exceptional constructions or all product bounds.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. The local escape count fails on lattices with squares.
- Meyniel’s conjecture (2026-12-26). ARGUED. A test family for capture bounds with limited backup. The quartic-size realization is far from a counterexample at the square-root scale.
