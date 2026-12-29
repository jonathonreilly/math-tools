---
name: Trimming a reflection tree with perpendicular mirrors
does: Transfer a small probability to a law with distant defects by controlling the weight of leaves with mixed insertions.
use_when: Reflection duplicates a central block but leaves both ends contaminated.
kind: comparison
field: Statistical mechanics
status: proved
checked: Trimming geometry, weight conservation and probability exponent by Codex
source: https://hexagonmath.org/2612.07483v1 §3, Cut tree and Events near split edges
found: 2026-12-26
---

## Statement

PROVED (one-direction step and its probability consequence). Consider $n$ marked insertions in the plane, diameter at most $L\ge1$. Separate consecutive classes in the $x$ ordering by gaps $\ge h$, $0<h\le1$. Assume the functional obeys
$$|F(AB)|^2\le F(\theta A\,A)F(\theta B\,B)$$
with nonnegative right factors at every cut used, also after previous reflections. Mirrors $x=c$, $x+y=u$, $x-y=v$ must be available, closed under the parallel reflections used, and miss supports. For point centers with continuous mirrors this is automatic geometrically. For mesh mirrors of step $\le2/R$ use sufficient clearance as below. For dyadic $K$ with $Kh>20L$ one can bound $|F|$ by a weighted geometric mean of leaf values. Weights sum to one, weighted copies of each mark sum to one, leaf lengths are $\le4(K+2)n$ and the sum of weight times length over leaves still mixing classes is at most $32n^2L/(hK)$.

If a distinguished event is a singleton class, this last bound is $\le1/2$, leaf values in modulus are $\le B$ with $B\ge1$, event-only leaves are bounded by the original probability $p$, and the defect normalizer is $\ge b>0$, then its defect probability is at most $(B/b)p^{1/(8(K+2)n)}$.

## Why it works

Split at gap midpoints (or mirrors in their middle halves). Each child doubles the marks retained and takes half the weight. After peeling the first class, a doubled suffix has two central copies of the next class in strips of width $w\ge h/2$. Reflect repeatedly at the right edge, sending the outside child on to the next suffix. From starting weight $\omega$, the row of $K$ strips has weight $2\omega/K$. The outgoing suffix weights form a geometric sum at most $\omega$.

Place the row in $[0,Kw]$ with $0\le y\le L$. Trim first at $x+y\in[2L,3L]$, retaining larger values. Trim next at $x-y\in[Kw-3L,Kw-2L]$, retaining smaller values. CHECKED. The first reflection fixes $x-y$, so the second cut still removes both copies of the right end. Exceptional lengths are at most $2n(3L/w+2)$ and $4n(3L/w+2)$ with weights $\omega/K,\omega/(2K)$. Sum over at most $n$ stages. At least half a weighted event copy survives on pure leaves. Divide by maximum length for the exponent.

## Limits

Choose trim values avoiding $O(Kn)$ projections in intervals of length $L$, giving clearance $cL/(Kn)$ for a small absolute $c$. Require mesh and support radii sufficiently smaller than both that and $h$. Repeated rows need room. The paper uses a rotated second pass for arbitrary centers and CITED pure defect bounds. Neither those inputs nor the later field limits were independently verified. Parallel cuts alone leave the bad weighted length of order one.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open, worth testing on local large-field events under separated insertions. First test the diagonal mirror inequality on a plaquette meeting the plane, with the proposed twist and boundary identification. Then bound the normalizer and reflected defect words uniformly in the mesh. A winding sheet that intersects every allowed cut already defeats this use. No suppression of the full trace follows.
