---
name: Focused cuts for stability of clique covers
does: Extract separated induced seven-cycles from excess clique-cover cost on two-label rows.
use_when: The conflict graph has bipartite row changes, at most two labels per row and a small common palette.
kind: rigidity
field: Extremal graph theory
status: proved
checked: Codex derived a probabilistic replacement for the mask deck and checked the integer threshold and equality argument. No source Lean replay. Lean checked the remaining integer triple.
source: https://github.com/josaum/sedenion-pg32/blob/f90cdb13ac5dcb10476cbd81b9c2315aa8576128/preprints/Heptagon-Stability/HeptagonStability.pdf Theorem 1 and §§1–2, pp. 1–3
found: 2026-12-28
---

## Statement

**PROVED** for rows of a binary cube. **CHECKED** the same argument works for any finite simple bipartite row graph $B$. Take an induced subgraph of $B\square K_7$ with at most two vertices over each row. Vertices in one row are adjacent, and across adjacent rows only identical labels are adjacent. Write $\theta$ for the minimum number of cliques covering the vertices and $\alpha$ for the independence number. There is an induced disjoint union of $r$ seven-cycles with
$$
 3r\le\alpha,\qquad 10\theta\le13\alpha+r.
$$
Thus $3\theta\le4\alpha$, with equality exactly for disjoint unions of seven-cycles, including the empty graph.

## Why it works

**CHECKED.** Delete vertices preserving cost and split components until each connected piece is vertex-critical for the cover. For cost $c$, size $N$ and independence number $a$, **CITED** Gallai on the complement gives $2c\le N+1$. For $s$ single and $d$ double rows, a palette cut and its reversal allow two independent sets by using opposite sides in opposite row colours and choosing one eligible vertex per row. The sum of sizes is $s+d$ plus the number of separated doubles. A uniform three-against-four cut gives $11N+3s\le28a$.

Focus on one double. With probability $1/11$ isolate its two labels together against all others. Otherwise split them, assigning a uniform two of the other five to the first and three to the second. The focus separates with probability $10/11$, every other distinct pair with $6/11$. Hence $17N+5s+8\le44a$. For mixed rows $34c\le44a+4$. For only doubles use $c\le d$ and the first cut, for only singles use bipartiteness and Gallai. If $10c\ge13a+1$ then $2a\le6$, leaving just $(a,c,N)=(3,4,7)$. A closed odd walk needs at least three label changes and even row changes. In a shortest odd cycle consecutive label changes would backtrack, so the cycle needs at least seven steps. The exceptional piece is nonbipartite and hence an induced seven-cycle.

## Limits

**CHECKED.** Add the certificates and restore deleted vertices. At equality an extra vertex would extend a maximum packing. On each cycle number a neighbour of it 0 if possible and choose 1, 3, 6. Each is reachable from 0 in three steps, so adjacency to the extra vertex would close a five-walk. Three labels in one row already allow triangles. The bound controls packing mass, with no vertex count stability asserted.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED.** No identified two-label cover governing physical excitations. The ratio alone gives no decay.
- The unrestricted Cayley–Dickson cover problem (2026-12-28) · **ARGUED, open in the source.** Test first for a critical piece with a three-label row. The odd-girth proof then fails.
