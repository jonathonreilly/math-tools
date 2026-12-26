---
name: Detecting a loop with bounded hyperbolic charts
does: Certify nontriviality in a path quotient without constructing a global representation.
use_when: Local lifts agree on endpoint equality and repeated turns fit into one edge by projected diameter.
kind: local-to-global
field: Geometric group theory
status: proved
checked: Codex checked path transport, ordered marks and the width budget for invariance.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-projective-fourfold-with-large-fundamental-group-and-non-Stein-universal-cover-October-5-2026/large-fundamental-group-non-stein.pdf) §3, local path criterion, applied at the end of §6 [TeX lines 18–478](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-projective-fourfold-with-large-fundamental-group-and-non-Stein-universal-cover-October-5-2026/build/sections/03-paths.tex#L18-L478)
found: 2026-12-22
---

## Statement

PROVED. Use unit-edge graphs with oriented reverses, allowing parallel edges and loops. At each vertex $v$ of $G$ read every path from $v$ of length at most $N$ edge by edge in a pointed graph $(D_v,d_v)$, with terminal state $[p]_v$. Assume

1. Readings preserve prefixes, reversals of traversed edges and backtracking. At every prefix of length $<N$ the outgoing edge map is bijective. Equal states in a chart imply equal actual endpoints and identical outgoing maps when defined.
2. If $p:v\to w$, $a,b$ start at $w$, and each length is at most $N/2$, then $[pa]_v=[pb]_v$ iff $[a]_w=[b]_w$.
3. Every chart component is uniformly Gromov hyperbolic. Choose integral $\Delta\ge10$ giving vertex triangle slimness $\Delta$, Gromov product inequality with error $\Delta$, and distance to a geodesic from $x$ to $z$ at most $(x|z)_u+10\Delta$ from $u$, where $(x|z)_u=(d(u,x)+d(u,z)-d(x,z))/2$.

Set $H=1000\Delta,L=10^6H,k=20L,N\ge10^5k$. In the path groupoid modulo backtracks and every loop of at most three edges that closes in its chart, a loop edge $e$ with $[e]_v\ne d_v$ is nontrivial.

## Why it works

PROVED. A guide reads geodesically on each subpath of at most $k$ edges. Compare two guides by advancing either side one step at a time with pauses, joining corresponding positions by paths of length at most $H$, empty at the ends. Each elementary circuit must close on reading. Transport equality across one strip by appending the next common edge. This costs only the two side lengths and individual rungs.

Mark a guide at intervals in $[L,2L]$. To append one edge, choose paths of length at most $H$ at the marks, empty at the start and the new edge at the end. Minimize the integral sum of chart distances between successive displaced marks, then lift the geodesic joins. On any block of at most 100 intervals, consecutive original triples have zero middle Gromov product. The product inequality propagated from both ends bounds the product of the outer ends at any interior mark by $2\Delta$. Thus a geodesic between the displaced ends passes within $20\Delta$ of the marks in order by quadrilateral slimness. Replacing the interior choices attains the triangle lower bound. Minimality forces the same equality for the chosen joins. Every $k$-segment fits in such a block. Short guides use a single chart. This gives an extension within width $50H$.

CHECKED. Comparisons of width $h\le1000H$ narrow to $H$. While one side advances at most $8L$ the other cannot reach $20L$, since $8L+2h<20L$. Replacing old mates by points within $2\Delta$ on the opposite geodesic moves them at most $h+2\Delta$ along it, leaving spacing at least $L-4h-4\Delta>0$. Between marks synchronous geodesic comparison costs at most $30\Delta$. Two continuations cost at most $101H$ before narrowing. Inserting a closing triangle costs at most $150H+3$. Thus the class is well-defined and unchanged by relations. Comparing a detected edge with the empty path would force closure in its own chart.

## Limits

To detect infinite order, represent **each power** by one edge, check its label and compatibility with the groupoid relations. One detected edge alone only certifies nonidentity. I did not verify the arithmetic arrangement or all local cover models in §§4–6.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no pressure estimate. Detecting winding does not price its weight. A flat commuting holonomy already carries a nontrivial loop.
- Residual finiteness questions for hyperbolic groups — ARGUED, untested as a nontriviality test in candidate quotients. It supplies no finite separating quotient.
