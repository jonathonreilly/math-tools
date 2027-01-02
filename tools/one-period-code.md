---
name: Normal coordinates for one period of a winding lift
does: Bound how many primitive base curves a given cover carries simply, at any winding, with no winding factor in the record length.
use_when: A long embedded lift is periodic after projection and only its projected class must be recovered.
kind: counting
field: Surface topology
status: proved
checked: Codex checked the endpoint ranks, reconstruction and entropy exponent.
source: [Simple elevations of closed curves: typical degree and prescribed winding](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.11/simple-elevations.pdf) · §3 Proposition 3.1 pp. 7–8, equation (3)
found: 2026-12-29
---

## Statement

PROVED. Fix a closed orientable smoothly negatively curved surface of genus $g\ge2$ with a sufficiently fine convex geodesic triangulation of $F$ triangles whose vertices avoid closed geodesics. Let $M$ bound edge crossings per unit segment in the universal cover and $B=M\lceil T\rceil+1$, $T\ge1$. A connected degree-$j$ cover carries simple elevations, allowing any positive winding, of at most
$$\big(2+(3Fj)^2(2B)^2\big){B+3Fj\choose3Fj}$$
oriented primitive free homotopy classes of length at most $T$. Over all covers of degree $\le\lfloor\alpha T/\log T\rfloor$, $\alpha>0$, the limsup of $T^{-1}\log(1+\mathrm{count})$ is at most $(2g-2)\alpha$.

## Why it works

CHECKED. For winding one record the three side-pair counts in each lifted triangle and orientation. For higher winding start at an edge crossing and stop after **one base period**. Simplicity implies an embedded arc ending on a different lift of that edge, since the projection is the same point. Mark its two free ends by ordered triangle sides and ranks among at most $2B$ endpoints. Disjoint arcs in a triangle must occur in consecutive groups on each side. Pair all unmarked endpoints in side order. Closing downstairs along the original edge removes any ambiguity from endpoint slides. Stars and bars now counts just $B$ arcs in total.

CITED surface-group character count gives at most $j2^j(j!)^{2g-2}$ unmarked connected covers. At the degree cap $D$, the binomial costs $O(D\log(1+T/D))=o(T)$ in the logarithm, while $\log(D!)\sim\alpha T$.

## Limits

Embeddedness makes ordering recoverable. Crossing arcs may need permutation data. I did not check the cited character formula.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no direct use seen. Projected winding alone does not determine a gauge weight, and four-dimensional surfaces lack the forced edge order.
