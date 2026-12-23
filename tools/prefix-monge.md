---
name: Dynamic minimum of two ordered choices
does: Maintain a minimum over a product of two lists under edits to pairwise disagreement costs.
use_when: Each item changes bit at most once along one axis and every cross term uses the same orientation.
kind: construction
field: Dynamic graph algorithms
status: proved
checked: Codex checked the Monge sign, tie rules and one-interval update by hand.
source: Hexagon 2612.05898v2 [§7.1, Lemma 6, pp. 16–17](https://hexagonmath.org/pdf/2612.05898v2#page=16)
found: 2026-12-22
---

## Statement

PROVED. Let $a,b\ge1$ and choose $i\in[1,a],j\in[1,b]$ (integer intervals). Start at integer cost $A_i+B_j$, with immutable range-minimum oracles. Each point has a fixed bit or one of the bits $[i\le s],[j\le t]$. Insert or remove present copies of unit penalties for disagreement of two points, or add $\pm1$ to an interval of either array. With endpoints described explicitly and indices, costs and offsets fitting in $O(1)$ words, initialization, edits and reporting the global minimum take $\log^{O(1)}(2+a+b)$ time counting an oracle call as one step. Persistence is possible.

## Why it works

CHECKED. For cross terms use $p+q-2pq$. The mixed difference at increasing row and column pairs is $-2(p_i-p_{i'})(q_j-q_{j'})\le0$. Split the rectangle change into units, keeping the matrix Monge even during a deletion. For two disjoint ordered row blocks $L<R$, $m_R(j)-m_L(j)$ is nonincreasing for their column minima. Apply Monge to an earlier-column minimizer in $R$ and a later-column one in $L$.

For a unit increase on $I\times J$, the column minimum rises precisely on $J$ where $m_I$ strictly beats both complementary row blocks. For a decrease allow ties. Integrality gives an exact unit change. The two comparisons cut out one interval, found by binary searches. Store column minima in a lazy tree. A row tree stores the first column where the right child wins or ties, and common column offsets at each node. Recompute only partially covered ancestors bottom up. Unopened nodes use the original oracles.

## Limits

A reversed bit on just one axis can reverse the mixed difference. A large jump cannot use the single unit test unchanged. No check here of the dynamic min-cut running time or the random scheduling.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. A two-cut truncation of interface costs would first need nonpositive mixed differences for every ordered pair. One negative disagreement weight can break this. A minimum alone misses partition multiplicity.
