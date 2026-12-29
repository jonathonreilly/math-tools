---
name: Transversal coloring around a wild matching
does: Lift a coloring avoiding a leaf-deleted graph to a coloring avoiding the original graph even with a free matching.
use_when: Each color can borrow the same disjoint pairs and a logarithmic palette loss is affordable.
kind: construction
field: Ramsey theory
status: proved
checked: CHECKED by the reader, the projection, the pruning argument and a smaller deterministic palette.
source: https://arxiv.org/pdf/2612.40025 §2, Lemmas 2.3–2.4 and Theorem 2.5, pp. 5–8
found: 2026-12-26
---

## Statement

**PROVED** Let $G$ be a connected simple graph with at least three vertices. Delete one leaf per vertex with leaf neighbors, simultaneously, to get $H$. Given a $k$-edge-coloring of $K_m$, $m\ge2$, with no monochromatic copy of $H$, one can color $K_{2m}$ outside a perfect matching with at most $k\lceil8\log_2m\rceil$ colors so that no single color together with the matching contains $G$.

## Why it works

**CHECKED** Label pairs by $x$, ends by bits. Use functions $f_j$ on pair labels so every two distinct labels see all four joint bit patterns. In fact the constant functions and each binary digit of $x-1$ with its complement suffice, using $2+2\lceil\log_2m\rceil$ functions. Give edge $x_a y_b$ the original color of $xy$ and any $j$ selecting both endpoints. Outside the transversal selected by $j$, every vertex has degree one in that augmented color. In a copy of $G$ these vertices must be leaves, at most one per parent. Delete them preferentially. What remains projects injectively and uses no matching edge.

**CHECKED** The exact minimum number of functions in this global construction is the first $r\ge4$ with $\binom{r-1}{\lfloor r/2\rfloor-1}\ge m$. Use as columns distinct subsets of $[r]$ of size $d=\lfloor r/2\rfloor$ containing one common row. Any pair intersects, misses a common row and has both private differences. Conversely complement individual columns to size at most $d$. They still form a pairwise intersecting antichain. Raise the smallest layer of size $l<d$ to distinct supersets of size $l+1$. This is possible by the matching theorem, since any subfamily has at least $(r-l)/(l+1)$ times as many neighbors by counting incidences. The antichain and intersection properties persist. On a random circle of the $r$ rows, at most $d$ of these $d$-sets can be intervals. Fix one such interval starting at zero. All other possible starts occur in pairs $i,i-d$ for $1\le i<d$ and each pair gives disjoint intervals. Averaging gives $mr/\binom rd\le d$. This sharpens only the transversal step.

**CHECKED** For $G$ containing a cycle, any $G$-free color splits into at most $|G|$ colors avoiding $H$. Peel vertices of degree below $|G|$, coloring outgoing edges distinctly with $|G|-1$ auxiliary colors. Each is a forest by the earliest deleted vertex test. Any $H$ in the core extends greedily to $G$. This removes the leaf penalty at constant factor.

## Limits

Cycles matter for the forest step. For $P_4$ the deletion gives one edge. The logarithmic cost preserves polynomial exponents but may spoil leading constants. I did not audit the separate exact small Ramsey values.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No direct use seen. The projection needs literal leaves, absent in a periodic Wilson mesh.
- **ARGUED** Wild matching stability conjecture (§2, 2026-12-26) — try palettes local to the old colors. A color meeting every pair forces distinct function columns in a global covering family and rules out constant width for this particular construction. Open.
