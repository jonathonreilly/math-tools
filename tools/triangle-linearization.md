---
name: Linear triangle counts by disjoint missing neighborhoods
does: Design regular graphs with tunable unequal triangle counts using binary matrices of prescribed margins.
use_when: Maintaining regularity leaves quadratic terms in cross-edge variables.
kind: construction
field: Extremal graph theory
status: proved
checked: CHECKED by Codex on the formulas and by the Lean kernel on all 22 rows of the separate finite witness
source: https://hexagonmath.org/2612.07459v1 §4, zero-overlap and running-sum lemmas, and §5 adjacency table
found: 2026-12-28
---

## Statement

PROVED. Take finite simple bipartite graphs $H_L,H_R$ on disjoint sides with fixed proper two-colorings. Add all cross edges except a binary matrix $M$ of omissions allowed only between equal colors. Write $d_L,d_R$ for internal degrees and $c_L,c_R$ for row and column sums. For $u\in L$,
\[
 \deg_G(u)=|R|+d_L(u)-c_L(u),
\quad
 t_G(u)=|E_R|+d_L(u)(|R|-c_L(u))
 -\sum_{v\sim_{H_L}u}c_L(v)-(Md_R)_u,
\]
where $t_G$ counts triangles through a vertex. Transpose for $R$. If the sides have equal size $m$ and $c=d+s$ on both, the graph is $(m-s)$-regular.

## Why it works

Internal neighbors have disjoint omitted neighborhoods. Every internal edge incident to $u$ has exactly $|R|-c_L(u)-c_L(v)$ completions. For a triangle with the other two vertices on $R$, an internal edge of $R$ can be excluded at just one endpoint. This gives a linear objective in $M$. Exchange omissions between columns of different internal degrees to split ties while preserving margins.

To realize a $k$-by-$k$ cell with row sums $r_i\in[0,k]\cap\mathbb Z$ totaling $ck$, assign consecutive intervals of these lengths partitioning $[0,ck)$ and take their integer residues modulo $k$. Each column occurs $c$ times. Transpose as needed. Separate class means first, then keep within-class perturbations inside the gaps.

## Limits

CHECKED the counting argument. Separately, work/Witness.lean checks the §5 adjacency data row by row for 9 distinct neighbors in range, no loops, symmetry, and twice the triangle count equal to $2(i+3)$ at vertex $i$. Each adjacent neighbor pair contributes twice. This checks the finite example's counts, not connectivity or the infinite family certificate. I did not replay the authors' Lean project.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. A Wilson surface generally allows simultaneous incidences at both endpoints, so the product term survives.
- Minimum order of a regular triangle-irregular graph (2026-12-28) — ARGUED, try a feasibility test at order 20 and degree 9 within this restricted family. Failure would exclude only these color patterns.
