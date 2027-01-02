---
name: Fano link rigidity and residual triple capacity
does: Turn a point of minimum incidence into a rigid partition and an upper bound on the triples covered elsewhere.
use_when: Seven link blocks cover all pairs with three appearances per point.
kind: counting
field: Covering designs
status: proved
checked: CHECKED the two double counts, integer smoothing and second-point loss at 43 by hand. The full small-case classification was not audited.
source: https://hexagonmath.org/2612.09685v1 §§2–4, seven blocks through a point and residual triples
found: 2026-12-29
---

## Statement

PROVED. Cover all triples of $7m+1$ points by $(3m+1)$-sets with repetitions allowed, integer $m\ge3$. If a point has degree seven, deleting it from those blocks gives the seven lines of the Fano plane with each vertex replaced by an $m$-set. There remain $28m^3$ triples on noncollinear classes. Each other block with class counts $a_i$ and size $k=3m+1$ covers at most
$$\left\lfloor\sum_i a_i(k-a_i)^2/9\right\rfloor\le 4k^3/49.$$
At least 18 blocks are necessary, and at least 19 for $m\ge6$.

## Why it works

Each original pair requires three blocks. At degree seven there is no excess in the remaining $7m$ point degrees of the link. For pair multiplicities $h$ there and row intersection sizes $r$, $\sum(h-1)=7m(m-1)$, $\sum r=21m$. CHECKED. Convexity gives $\sum\binom r2\ge21\binom m2$ while $\sum\binom h2\le3\sum(h-1)/2$ gives the same number. Equality forces $r=m$ and $h=1,3$. Intersections are equal-support classes and collapse to the Fano system.

At a class $i$, the three lines pair the six others. For pair totals $p,q,r$ the allowed choices contribute $pq+pr+qr\le(k-a_i)^2/3$. Sum against $a_i$, divide by three. Concavity makes the balanced integer partition optimal for this bound. If there are $b$ blocks at least $8(7m+1)-bk$ points are light.

At $m=6,b=18$ take two light points. Four of the eleven other blocks contain the second. Each takes just that point in its class and counts $3\pm u_i$ in the three paired classes. The parity of the other four Fano lines gives $540-12\sum u_i^2\pm4u_1u_2u_3\le540$. Thus capacity is $4(540)+7(555)=6045<6048$. For $m=3$ the paper instead builds a second Fano system from incidence patterns on marked points.

## Limits

The rigidity uses saturation of both bounds. The continuous capacity alone misses small cases.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. No use apparent. Seven exact blocks and integer pair floors have no counterpart established for Wilson boundary samples.
