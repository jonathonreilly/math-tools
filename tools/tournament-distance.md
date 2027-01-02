---
name: Rounding pair orientations by cancellation of separator costs
does: Replace arbitrary pair comparisons by a total order without increasing expected weighted separation cost.
use_when: A linear arrangement objective can be evaluated by counting witnesses between endpoints.
kind: comparison
field: Combinatorial optimization
status: proved
checked: CHECKED the rank cancellation, separator charges and XOR reduction.
source: https://arxiv.org/pdf/2612.36378v1#page=4 PDF pp. 4–6, §3, expected rank and distance lemmas and reduction to signed Min UnCut
found: 2026-12-28
---

## Statement

**PROVED.** On a finite tournament $H$ let $h(u,v)$ be one plus the number of other vertices $z$ for which exactly one of $u,v$ points to $z$. Choose a uniform priority permutation. Recursively put all predecessors of the earliest pivot first, then the pivot, then its successors, using the same priorities in each child. The resulting ranks satisfy
$$E r(u)=1+d^-(u),\qquad E|r(u)-r(v)|\le h(u,v).$$
Thus for any nonnegative pair weights the minimum of the weighted $h$ cost over all tournaments equals the minimum weighted distance over total orders.

## Why it works

**CHECKED.** For rank, condition on the pivot. Each arc from a successor of $u$ to a predecessor contributes opposite errors at its two possible pivot endpoints. Now partition other vertices into common predecessors $A$, common successors $B$ and separators $K$. For common pivots the two endpoints recurse together. The total saving relative to $h$ is at least the number of arcs $K\to A$ plus $B\to K$ by counting excluded separators. For separator pivots, the rank identity in each child counts the pivot, at most all other separators, and precisely those possible excess arcs. Endpoint pivots cost at most $h$. Averaging cancels the excess. Transitive tournaments give equality with order distance.

For optimization choose a bit per unordered pair with a fixed reference orientation. The condition that $u\to z$ and $v\to z$ have the same truth value is one XOR constraint after accounting for reference signs. Violations plus the fixed baseline reproduce the objective.

## Limits

Nonnegative weights matter. The expected comparison is per pair and need not hold simultaneously for one order. I did not verify the entire deterministic signed solver. The paper notes concurrent independent work on the static inequality.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Changing the order in which links are eliminated does not by itself bound contributions from winding surfaces.
