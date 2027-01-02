---
name: Packing distinct tree differences by level
does: Labels an m-edge tree injectively with distinct absolute edge differences and span 2m−h−nₕ+1.
use_when: A layered tree has many vertices at maximum depth or a long spine.
kind: construction
field: Graph labelling
status: proved
checked: CHECKED by Codex — gap count, both difference orders and a refinement using the positions of nonleaves by hand
source: https://github.com/wanzhenj1118/open-math-research/blob/cdda60279ba9003b991a6cd76439c31862ac3bdb/GracefulTrees/gemini-4-neon/General/Research.md §定量松弛的构造与证明, interval construction and separation. Refined gaps derived here.
found: 2026-12-26
---

## Statement

PROVED. Root a finite tree of $m\ge1$ edges at a diameter endpoint. Write $h$ for its height and $n_i$ for its level sizes. There is an injection into $[0,N]\cap\mathbb Z$ with pairwise different absolute edge differences, even depths below all odd depths, and
$$N=m+\sum_{i=1}^{h-1}(n_i-1)=2m-h-n_h+1.$$
The one-vertex case uses zero.

## Why it works

Place intervals of lengths $n_i$ (numbers of integers) in the order even levels increasing, then odd levels decreasing. Leave $n_i-1$ empty places between the intervals for levels $i-1$ and $i+1$, and none at the parity change. Put the root at 0. In each level sort by increasing parent label and assign its interval in decreasing order. Differences within the level strictly increase or strictly decrease.

CHECKED. The nearest endpoints of the two same-parity intervals are $n_i$ apart. The common middle interval has width $n_i-1$. Thus the smallest possible incoming difference exceeds the largest possible outgoing one by exactly one. Counting holes gives the displayed span without a parity case split.

**ARGUED refinement derived here.** Use zero-based positions in breadth-first order, with the children of each parent consecutive and in any chosen order. At level $i<h$ let $a_i$ and $b_i$ be the first and last positions of vertices having children. Thus $a_i$ counts initial leaves and $c_i=n_i-1-b_i$ counts final leaves. Keep the same interval order and give even levels increasing labels in breadth-first order, odd levels decreasing labels. Use just
$$g_i=\max(0,n_i-1-a_i-c_{i-1})$$
holes between levels $i-1$ and $i+1$ for $1\le i<h$. This gives span $m+\sum g_i$ with the same distinctness, for any root.

CHECKED. Within each adjacent pair of levels the difference decreases strictly with the child position, since the parent positions never decrease. The smallest incoming difference at level $i$ therefore uses child $n_i-1$ and parent $b_{i-1}$. The largest outgoing one uses parent $a_i$ and child 0. For odd $i$ subtract these two differences. If $H_i$ is the largest label of level $i$ and $L_{i-1}$ the smallest of the preceding level, the subtraction is
$$
 (H_i-(n_i-1)-L_{i-1}-b_{i-1})-
 (H_i-a_i-L_{i-1}-n_{i-1}-g_i)
 =1+g_i-(n_i-1)+a_i+c_{i-1}.
$$
For even $i$ reflect all labels about the midpoint to get the same expression. This is at least one, and $g_i$ is minimal for strict ordering of these two difference ranges. At a diameter endpoint of a caterpillar put the continuing child last at every step. Every intermediate level has only one nonleaf, so $a_i=n_i-1$, all holes disappear and the labeling is graceful.

## Limits

This packs possible ranges. Some values in a range need never occur. The extra cost can approach $m$. Finite tests and the source's local Lean arithmetic do not certify the entire construction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A tree order removes precisely the cycles on which gauge holonomy lives.
- Graceful tree conjecture (2026-12-26) · ARGUED, open. Try reclaiming holes using missing parent ranks. If the first position at level $i$ and the last one at level $i-1$ both continue, the refinement saves nothing at that cut. Improvement there requires changing the order or letting ranges overlap.
