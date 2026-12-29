---
name: Paying for recoloring through a bipartite cover
does: Bounds list recoloring distance by the vertex count plus the matching number.
use_when: Both endpoints can be modified and the only expensive moves are blocked by repeated colors.
kind: local-to-global
field: Graph reconfiguration
status: proved
checked: CHECKED by Codex including auxiliary moves, the second repeated color and the budget under deletion.
source: https://arxiv.org/pdf/2612.41364 §3, Lemma 4, pp. 3–4
found: 2026-12-26
---

## Statement

PROVED. For a finite simple graph \(G\) on \(n\) vertices give each \(v\) a list of at least \(\max(d(v)+2,2d(v)-1)\) colors. Any two proper list colorings \(a,b\) can be joined through proper list colorings changing one vertex at a time in at most \(n+\nu(G)\) changes, where \(\nu\) is maximum matching size.

## Why it works

PROVED. Work from both ends. Agree on any nonempty \(S\) using at most \(|S|+\nu(G[S])\) moves, freeze it and recurse outside. Each deleted neighbor costs at most one list color, and the two matchings combine. Take singleton agreements and direct moves first.

Otherwise for each used color \(c\) the vertices wearing it on either side induce a bipartite graph without isolates. If each such graph is a matching, choose \(u\), its unique blocker \(v\) in \(a\) wearing \(b(u)\), and the unique blocker \(w\) of \(v\). Change \(w\) to another legal color, then \(v,u\) to their targets. This works even if \(w=u\), since \(v\) prevents \(w\) from taking \(b(u)\). Freeze \(u,v\).

Else use a component \(S\) of size at least three. Choose a minimum vertex cover \(W\) avoiding leaves (replace each leaf by its neighbor). By König's theorem (CITED), \(|W|=\nu(G[S])\). At the next vertex of \(W\) write the current colors as \(c,b_0\), interchanging sides if necessary.

* If at most one neighbor blocks \(b_0\) on the first side, change that blocker if present and install \(b_0\). A spare color exists by \(d+2\). An agreed vertex cannot block and the blocker cannot take \(c\).
* Otherwise \(b_0\) repeats. A processed neighbor supplies another repeated color across both neighborhoods. Without one, at least two opposite neighbors still wear \(c\). Hence at most \(2d-2\) colors occur and both sides can take a common spare.

CHECKED. Each cover vertex has a neighbor outside the cover by minimality. It still wears \(c\) on the opposite side, excluding \(c\) from the common spares. Auxiliary moves never add or remove a \(c\), since they change a blocker next to \(c\). Thus all unprocessed occurrences persist. The independent remainder can now take \(c\) in one move each. Cost at most \(2|W|+|S\setminus W|\).

## Limits

The second repetition is essential to this counting argument. Distance does not control congestion of paths or the stationary weights.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. A short legal path can traverse arbitrarily small Wilson weight. A growing energy barrier already kills a bare path-length comparison.
- Cereceda's recoloring conjecture (2026-12-26) — ARGUED open transfer. A degeneracy ordering would have to keep the two-neighborhood count below the list size despite many earlier neighbors. Test that spare-color step first.
