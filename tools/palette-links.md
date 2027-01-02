---
name: Three-color links for slim transportation polytopes
does: Represent ternary literal equations by an entire three-layer transportation polytope with binary margins.
use_when: Variable copies must agree and disallowed cells may be removed only by zero line sums.
kind: construction
field: Polyhedral combinatorics
status: proved
checked: Port equations, link parity and cycle splice by Codex (hand check)
source: https://hexagonmath.org/2612.09506v1 §§2–4, literal system lemma and cycle joining
found: 2026-12-29
---

## Statement

PROVED. Take $q\ge1$ feasible equations $x+y+z=1$ in literals $X_i$ or $1-X_i$, $X_i\in[0,1]$, with every variable used and repetitions allowed. Their solution polytope is affinely isomorphic to all nonnegative $3\times14q\times18q$ arrays with specified zero-one line sums from this construction. Exactly $78q$ cells are allowed by the margins. Each is a literal and a strict solution gives positivity on all of them.

## Why it works

PROVED construction. Use a bipartite graph on the last two indices. Mark edges by line sum 1, nonedges by 0. At each vertex give line sum 1 to colors in its palette, 0 otherwise. Each edge carries probabilities on the intersected palettes. Degree-three vertices have all colors. Use types $12,23,31$, with weights $t,1-t$ in that order. A link between degree-three vertices uses private degree-two relays with the type as palette, one for same-side endpoints and two otherwise.

For each row make two copies of a central edge carrying $(x,y,z)$, reversing sides. At its first end attach types $12,23$ with parameters $1-x,z$. At its second attach $23,31$ with $1-y,x$. Give each port a fresh degree-three splitter on the first side linked by the port type. Each splitter uses every type once. Mark a port by literal sign (positive for $X_i$) times side sign. Give its splitter the opposite mark. Link corresponding splitters of the two copies in both unused types. For each variable merge these two-edge cycles until connected. Any two cycles share a type, since each uses at least two types. Exchange negative endpoints on one edge of that type from each. Expand links only after merging.

CHECKED. Each relay complements and each splitter equates its parameters by the color sums. Opposite marks therefore force equality of the decoded values. The central color equations force exactly the stated four parameters, so reconstruction is unique in both directions. Per row there are two central edges, twelve same-side links and four opposite-side links, hence $6+2(24+12)=78$ allowed cells.

## Limits

Do not insert a direct two-color edge between full palettes. It would admit a third color. The upstream conversion of general rational polytopes uses rescaling, signed literals, binary sums and special treatment of always-tight inequalities. I did not check its bit bounds.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No immediate use. Continuous local marginals with these incidence relations would still need a global gauge measure.
