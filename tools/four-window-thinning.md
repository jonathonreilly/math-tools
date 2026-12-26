---
name: Excluding four simultaneous hits by coded histories
does: Thin a weakly null sequence so no bounded path functional has four large evaluations in their assigned windows.
use_when: Sharing a late weight forces agreement on early history and disjoint weight sets admit a dual summability bound.
kind: multiscale
field: Banach space theory
status: proved
checked: Codex checked the history count, order of the two limiting indices and the need for a third intervening hit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Relative-independence-of-the-separable-quotient-problem-September-23-2026/paper.pdf §§5–6, coherent closures and path rigidity, §7.2, four hits
found: 2026-12-26
---

## Statement

PROVED (sufficient hypotheses isolated from §7). Let $x_i$ be weakly null in a Banach space E with norm ≤ 2. Assign disjoint increasing integer intervals $I_i=[J_i,T_i]$. Each finite path P is a sum of dual pieces at strictly increasing integer weights, $\|P\|\le1$. Write $P[i]$ for its sum on $I_i$, a hit for $|P[i](x_i)|>\delta$. Fix $\delta>0$. Assume

- For $v<t<k$, paths hitting v and t and sharing a weight in $I_k$ agree on all pieces and weights below $J_v$.
- For paths with pairwise disjoint weight sets in $I_k$, the vector of their window evaluations at $x_k$ has $\ell^{q'}$ norm ≤ 2 for every finite collection, with $1\le q'<\infty$.
- For hits $w_0<w$, the contribution to $P(x_w)$ from outside $I_w$ has absolute value at most $a_{w_0}+b_w$, where both nonnegative sequences tend to zero.

Then any infinite index set contains an infinite subset on which every P has at most three hits.

## Why it works

CHECKED. Color quadruples by whether one path hits all four. In an infinite positive homogeneous set fix $v<t<k$ and choose a witnessing path for each earlier w. Partition by history below $J_v$. Distinct representatives use disjoint last-window weights, so there are at most $(2/\delta)^{q'}$ classes. Take triples escaping to infinity. Number their classes from one common finite alphabet. Diagonalize so each fixed w eventually has constant label. Infinitely many w share one eventual label. Representatives of that label eventually hit **each fixed** such w by history equality. Fix a late $w_0$ first. The tail bound gives $|P(x_w)|\ge\delta/2$ eventually for each sufficiently late fixed w in this set. A weak-star cluster subnet then contradicts weak nullity. CITED. Infinite Ramsey supplies the negative homogeneous set.

PROVED. In the paper each next weight injectively encodes previous finite rational arrays by positions in nested ordinal closures $F_p(\beta)$ satisfying $F_p(\beta)\cap[0,\alpha]=F_p(\alpha)$ whenever $\alpha\in F_p(\beta)$. The hit at t makes the metadata p large enough to include the earlier of the two v-hit coordinates in both closures. Positions thus agree through that coordinate. All pre-v pieces end earlier, so their *actual* arrays coincide. A disjoint-weight norming rule gives the second hypothesis. Earlier hits eliminate low weights by successive supports, the middle costs a summable weight tail and the upper tail is chosen after the block.

## Limits

The count concerns full uncropped histories. Equal position codes without a common coordinate do not identify ordinal labels. Thinning gives no bound on gaps between surviving indices. I did not verify all later norm-tree constants.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · Untested as a diagnostic for a proposed multiscale expansion. Check whether two histories can merge into the same high representation after differing at earlier scales. If so the first hypothesis fails. Thinning cutoff indices alone does not bound the unsampled internal scales of a Wilson box.
