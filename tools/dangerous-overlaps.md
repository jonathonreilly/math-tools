---
name: Clique cap for single-intersection errors
does: Reduce a pair-error budget by counting exactly the overlaps that can cause it.
use_when: A minimal counterexample permits identification of vertices never used together.
kind: counting
field: Extremal combinatorics
status: proved
checked: Scan author checked which support pairs survive a mixed redraw
source: [Jiaxuan Sun and coauthors, MathRSI uniform theorem and refined criterion](https://github.com/lisresearchgroup/math-rsi/blob/d641c0a6259de66f54d17d6c726132a8f13abfaf/case-studies/property-b/paper/sections/uniform.tex) [2026-12-21 L399–412](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L399-L412)
found: 2026-12-21
---

## Statement

For a simple $k$-uniform hypergraph, $k\ge2$, with $N$ edges and $v$ vertices in which every vertex pair occurs together, $v(v-1)\le k(k-1)N$. Ordered distinct edge pairs meeting in one vertex number at most $N^2(1-1/r)$, $r=\max(\lfloor(v-1)/(k-1)\rfloor,1+k(k-1))$. In a vertex-minimal non-two-colorable example missing pairs could be identified.

## Why it works

In the single-intersection graph a clique through one point has disjoint petals. Otherwise fix one edge. For each point choose a member missing it. Other members through that point must meet this witness at distinct points outside the fixed edge. Sum the $k-1$ allowances and apply Turán. In delayed recoloring the pair term is the ordered count times $4^{1-k}\int_0^p(1-y^2)^{k-1}dy$.

## Limits

The minimality step requires a coloring to pull back. Different errors select different intersection graphs.

## Tried on

- Yang–Mills mass gap (2026-12-21): Failed for squared mixed redraws. Two terms must share at least two indices, and many can contain the same pair. No identification principle for Wilson links was given.
