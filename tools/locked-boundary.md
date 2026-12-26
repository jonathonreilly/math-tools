---
name: Local maximum flow with locked boundary absorption
does: Use optimistic boundary sinks to certify an exact global flow and recover the entire residual source set locally.
use_when: Interior scans are expensive but each unexplored vertex can absorb flow proportional to its exploration cost.
kind: local-to-global
field: Graph algorithms
status: proved
checked: CHECKED here by path truncation, sink-only augmentation and a cut argument. The dynamic pricing oracle and running time were not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-Linear-Time-Maximum-Cardinality-Matching-in-Sparse-General-Graphs-September-24-2026/main.pdf §3 Exact exchange projection, §4 local exact projection, threshold certificate and recovery of the full residual cut
found: 2026-12-22
---

## Statement

PROVED · Here is the certificate part abstracted from the exchange network. Let a finite directed network have integral nonnegative capacities, distinct source and sink, no arcs into the source or out of the sink, and total source capacity \(\beta>0\). A region retains all positive source arcs, all outgoing arcs of expanded vertices and their endpoints. At unexpanded endpoints (the boundary) retain only the true sink capacity, possibly zero. Ignore isolated vertices. Its optimistic version replaces each boundary sink capacity by \(\beta+1\). Keep distinct arc identities, aggregating arcs to the sink if necessary.

If one true region admits value \(v\) and one optimistic region has maximum \(v<\beta\), the full maximum is \(v\). Solve on the union with true capacities, counting each arc once, letting expansion override boundary status. Extending this flow by zero is optimal and the residual source set computed there is exact in the full graph. At \(v=0\) only the optimistic certificate is needed, at \(v=\beta\) only the true flow for the value.

PROVED · To control explored weight in the paper, each bin has weight \(w>0\), debt \(p\ge0\), residual \(y\) and \(y+p\ge(c+1)w\). Source capacities are \((cw-y)_+\), true sink capacities \((y-cw)_+\). Seed every \(p\ge w/2\). With \(P=\sum p\), seeds weigh at most \(2P\), \(\beta\le P\), and every nonseed has spare \(u>w/2\).

## Why it works

CHECKED · Truncate source paths at their first boundary and send them to the optimistic sink. This proves the upper comparison. A source side of an optimistic minimum cut at value \(v\) cannot contain a boundary vertex. Thus its entire outgoing cut exists unchanged in the full graph. Equality forces outward saturation and zero inward flow. Residual paths cannot escape, and all positive forward arcs needed inside and all reversals of used arcs are represented.

PROVED · When an arriving flow reaches a fraction of its true spare, expand and leave a permanent lower bound on that sink arc during this threshold test. The paper scales by 16 and locks at \(4u\) when the cached flow hits \(8u\). CHECKED · For exact feasible flow this charges \(>2w\) against at most \(16\beta\), so nonseed expansions weigh at most \(8\beta\). Feasible locks do not lower the unlocked optimum. Simple augmenting paths never reverse arcs entering the sink. The paper pays extra for register and padding errors and uses exact unlocked checks at exit.

## Limits

The statement certifies two regions once found. Fast discovery needs the paper's optimization machinery. A lower bound on an internal arc need not survive rerouting. A cheap boundary with no spare destroys the exploration budget.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No direct application. A transport reformulation of a slab discrepancy would need an actual nonnegative exchange flow with spare at each frontier. Test a conserved circulating discrepancy with no absorbing capacity. The localization argument fails on that case. Untested for Wilson data.
