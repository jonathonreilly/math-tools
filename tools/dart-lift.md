---
name: Geodesic counts under one-sided clique truncation
does: Compute distances and multiplicities after replacing one colour class of a bipartite graph by cliques.
use_when: Many equal shortest paths must survive at some endpoint types and split at others.
kind: construction
field: Graph theory
status: proved
checked: Codex checked the distance formulas and Table 5 counts and supplied a mixed deletion proof by hand
source: https://arxiv.org/pdf/2612.35535v1 §5, pp. 14–18, Theorems 5.1–5.2 and the flag graph proof
found: 2026-12-26
---

## Statement

PROVED. Let a connected simple bipartite graph have points and lines. Replace each line $L$ by a clique of flags $(x,L)$ for incident points $x$ and connect each flag to its point. For endpoints projecting to distinct base vertices and every base geodesic $P$, write $k$ for its length, $m$ for its number of internal lines and $\epsilon$ for the number of flag ends whose point differs from the next point along $P$ read from that end. Distance is $\min_P(k+m+\epsilon)$ and multiplicity is the number of minimizers. Distinct flags at the same line are adjacent. For truncating both classes instead, use a dart at every edge end, cliques at vertices, and connectors across edges. The formula becomes $2k-1+\epsilon$.

## Why it works

CHECKED. Within a clique any detour shortcuts, so clusters cannot recur and each projected simple path has a unique shortest lift. In one-sided truncation two extra base edges cost three before endpoint adjustments. The saving at the two ends is at most two. In full truncation the corresponding extra cost is four. For a regular bipartite base of degree $r\ge3$, girth $2n$ and even diameter $n\ge4$, shorter geodesics are unique. For opposite vertices every first neighbour gives a path because the remaining distance is odd and at most $n-1$, and the penultimate neighbours are all distinct by girth. Opposite points retain $r$ paths, opposite lines with flags retain at most two, and the one-sided diameter is $3n/2$.

CHECKED repair for mixed deletions on p. 18. Under those regularity, diameter and girth hypotheses every two distinct base vertices $x,y$ have $r$ internally vertex-disjoint and edge-disjoint paths. At distance $n$ take the geodesics. For $d=d(x,y)<n$, take the unique geodesic and pair the unused first and last edges bijectively. For each pair, extend the geodesic from $y$ through $x$ using the indicated edge, without backtracking, to length $n$ at $z$. Girth makes this path shortest. A second geodesic from $y$ to $z$ starting along the other prescribed edge exists by the opposite-pair property. Their union is a $2n$-cycle by girth. Its complementary $x,y$ arc has length $2n-d$. Two such arcs cannot share an interior vertex. Splitting there would give two pairs of distinct paths by their first and last edges. Each pair would have combined length at least $2n$, exceeding the available total $4n-2d$.

Each removed point or flag kills at most one of these paths between surviving projections. Every line clique retains a vertex, so lift the surviving path through the remaining cliques. This proves vertex connectivity $r$ by regularity. CHECKED Table 5. When $r=3$, counting the tree to depth $n-1$ and dividing last-edge counts by three gives $2^{n-1}$ opposites per vertex. For 15 or 63 points this gives 60 or 1008 opposite point pairs of multiplicity three, with the same counts for opposite lines. On each opposite line pair exactly six flag choices match different base paths, giving 360 or 6048 pairs of multiplicity two. All other distinct pairs have multiplicity one.

## Limits

Edge connectivity alone does not justify the paper's mixed step. Two complete graphs of size $r+1$ sharing one vertex have edge connectivity $r$ but a cut vertex. The repair uses the specified base geometry. I did not audit the other numerical tables.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Even exact shortest-path multiplicity misses arbitrarily long Wilson walks.
