---
name: Additive matching defect by one-sided vertex substitution
does: Glue optimal triples across a bipartite host with an exact sum of uncovered-edge counts.
use_when: Odd pieces must each consume at least one port and the opposite side fixes the total number used.
kind: construction
field: Graph theory
status: proved
checked: Codex checked the two port counts, relabeling and rational interpolation.
source: https://arxiv.org/pdf/2612.35967v1 §§5–6 Lemmas 16–17 and Thm. 18, pp. 17–19
found: 2026-12-26
---

## Statement

PROVED for the prism. Let $h\ge4$ be even, $X,Y$ the two color classes of the prism $C_h\square K_2$. At each $x_i\in X$ substitute a finite simple 3-edge-connected cubic graph $B_i$ with a vertex $v_i$ removed, reconnecting the three dangling ends to its former neighbors in any order. Let $d(B)$ be the least number of edges left uncovered by three perfect matchings, repetitions allowed. If each $B_i$ has an optimum triple using all three edges at $v_i$, then
$$
d(G)=\sum_i d(B_i),\qquad |E(G)|=\sum_i |E(B_i)|.
$$

## Why it works

CHECKED. Every piece has odd order, requiring at least one joining edge per perfect matching. Every vertex of the untouched side uses one and both sides have size $h$. Hence each piece uses exactly one. Restore the removed vertices to get a matching on each original graph, proving the lower bound. Conversely color the rungs with color three and alternate the other colors on both rims. Relabel the three optimal matchings within each piece by their distinct port colors. The union of any one label covers every remaining host vertex once.

Mix $2a$ copies of a defective block with $2b$ of a 3-edge-colorable block, having edge counts $m,n$ and respective defects $d,0$. Coverage is $1-ad/(am+bn)$. For a target $p/q\in[1-d/m,1)$ take $a=n(q-p), b=mp-(m-d)q$ and scale both to make the host large enough.

## Limits

Covering all ports at the chosen vertex matters for simultaneous gluing. The construction introduces three-edge cuts. The same counting proof works for any cubic bipartite host with a proper three-edge-coloring, without promising a prescribed cyclic connectivity. I did not check the paper's other multipole constructions.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. A local lower demand and a saturating global upper budget would be needed to force a boundary state. Wilson link integration admits multiple channels at an interface.
- Berge–Fulkerson conjecture (2026-12-26). ARGUED. Try synchronization with six labels. Test whether the port pairs can be made consistent across the host. Untested.
