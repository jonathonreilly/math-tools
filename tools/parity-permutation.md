---
name: One permutation certificate for parity games
does: Certify a positional solution by testing a rank interval on each retained edge.
use_when: Recursive least and greatest fixed points give many priorities but checking should be linear.
kind: computation-to-proof
field: Parity games and logic
status: proved
checked: CHECKED by Codex by the first return argument and the two-vertex failure without interval dominance
source: https://hexagonmath.org/2612.09490v1 Definition 1 and Theorems 1–2 pp. 2–3, appendix pp. 15–17
found: 2026-12-29
---

## Statement

PROVED. On a finite directed game with Even/Odd owners and natural priorities, a stuck player loses and the parity of the largest infinitely recurring priority wins. A proposed winning partition admits the following certificate iff correct. List vertices in a permutation with Even winners first. At each vertex owned by its winner retain exactly one chosen outgoing edge (required to exist), at every other vertex retain all edges. Each retained edge v to u stays in the region and either strictly increases rank or satisfies
\[
 p(v)\equiv\text{winner}(v)\pmod2,\qquad
 \max_{r(u)\le i\le r(v)}p(r^{-1}(i))\le p(v),
\]
where Even is 0. The chosen strategy wins. Checking takes \(O(n+m)\) for n vertices and m edges with unit-cost comparisons.

## Why it works

After the last priority larger than a purported recurring losing maximum q, each q vertex must step right. The first return across its rank would require a winning priority at least q, hence strictly larger. Thus successive q visits increase rank forever. For completeness take winning positional strategies (CITED positional determinacy) and retain moves as above. CHECKED alternative construction: order strongly connected components topologically inside each region. In each cyclic component a largest-priority vertex lies on a cycle, so its parity must win. Place it last and recurse on the induced remainder. Its backward moves dominate the whole component. Singletons without loops need no backward moves.

## Limits

Validate the permutation and region membership. Compute previous strictly larger priority by a decreasing stack, popping ties. Back jumps must land strictly after that previous larger position. A cycle ranked in priority order 3,2 would pass a parity-only back-edge check for Even and lose. No replay of the paper's Lean suite or its operation-count model.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. This can check qualitative recurrence in a finite abstraction of a scale argument. A cycle with the right priority but net multiplier one already defeats a quantitative decay conclusion.
