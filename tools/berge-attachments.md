---
name: Minimizing attachment demand after a feedback cut
does: Build a sparse forbidden-copy-free base whose every sufficiently large extension forces a specified Berge graph.
use_when: A whole forbidden family must be excluded while the completion need target only one member.
kind: construction
field: Extremal combinatorics
status: proved
checked: CHECKED the two minimizations, block contradiction and forest embedding by hand. No size optimization of auxiliary covers.
source: https://hexagonmath.org/2612.08107v1 §2, forest, choice, lift, block and extension claims
found: 2026-12-26
---

## Statement

PROVED. Fix \(k\ge2\) and a finite nonempty family of finite simple graphs with at least one edge each. A Berge copy injects vertices into core vertices and assigns distinct containing \(k\)-edges to the graph edges. The minimum edge count of an inclusion-maximal simple \(k\)-uniform hypergraph on \(n\) vertices avoiding all these copies is eventually constant or between \(\lfloor n/k\rfloor\) and \(Cn\) for all large \(n\). A family without any isolated-edge component is in the latter case.

## Why it works

Minimize feedback set size \(s=|S|\) across all graphs. For each minimizer take \(R\) to be the union of components off \(S\) containing an edge whose endpoints both have original degree at least two. Minimize \(q=\max_{v\in R}|N(v)\cap S|\) next. If \(s>0\), removing one vertex from \(S\) exposes a cycle, giving \(1\le q\le s\). In the chosen graph expand each edge outside \(R\) with private padding.

Attach many equal blocks along \(S\). Every block vertex must represent any \(q\) pairs to \(S\), yet no short Berge cycle may live wholly on block vertices. For \(s\ge k\) use one external vertex with cyclic intervals of \(k-1\) core vertices. For \(s<k,q=1\) one padded edge suffices. Otherwise use a bipartite graph of girth above twice the largest forbidden order with one neighbor per left vertex in each of \(q\) right classes and right degree \(k-s+1\). Start with the complete biregular example and repeatedly lift by toggling a separate binary coordinate per edge, breaking each shortest cycle. A right vertex of class \(i\) gives its neighborhood plus \(S\) minus the \(i\)-th distinguished element. Assign excluded elements to the next class cyclically.

CHECKED. Any forbidden copy would pull back \(S\) to a feedback set, since degree-two-ended edges off it must be inside blocks. Equality in the first minimum forces a vertex needing \(q\) attachments and one internal edge. This is impossible in either block type. Conversely, with block size \(b\), exceptional size \(\le z\) and \(p=|R|\), more than \((\binom{z+bp}{k}+p)n\) added edges supply \(R\)’s forest in distinct blocks. Peel low-degree vertices, then embed parent first, avoiding old blocks and used representatives. Complete using the base. A forest member allows the empty base.

## Limits

The constants can be very large. The lower dichotomy uses isolated vertices. Below \(\lfloor n/k\rfloor\) at least \(k\) are isolated, so one can add an isolated vertex by swapping it with an unused one when testing a missing edge. Deletion reverses this for \(n\) at least the largest graph order.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The construction selects a sparse extremizer and has no estimate on a weighted sum over configurations.
