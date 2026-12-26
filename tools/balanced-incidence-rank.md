---
name: Edge cost of balanced bipartite rank
does: Convert vanishing weighted margins and small rank into a lower bound on edge count over any field.
use_when: Parallel edges cancel in the field but still cost separate resources.
kind: bound
field: Extremal combinatorics
status: proved
checked: CHECKED by a direct product rank inequality including characteristic two.
source: https://hexagonmath.org/2612.08273v1 Weighted Bipartite Rank Inequality lemma in the lower-bound section for q = 3 and q ≥ 6
found: 2026-12-26
---

## Statement

PROVED. Let a connected bipartite multigraph have parts of sizes $r,s$, $\ell$ edges and multiplicity matrix $M$ over a field $K$. Suppose nonzero row scalars $w_i$ make every row and column sum of $W=\mathrm{diag}(w)M$ vanish. Then
$$\ell\ge 2(r+s-1-\mathrm{rank}_K M).$$
CHECKED extension. Give each edge an arbitrary nonzero field weight. Use the aggregated weight matrix $W$ with both margins zero, replace rank of $M$ by rank of $W$ and 1 by the component count.

## Why it works

Orient left to right. For incidence matrix $B$ and diagonal edge weights $D$, $BDB^t$ has zero diagonal blocks and other blocks $-W,-W^t$. Its rank is twice the rank of $W$, even in characteristic two. CHECKED independently of the paper's kernel map, the product rank inequality gives $\mathrm{rank}(BDB^t)\ge2\,\mathrm{rank}(B)-\ell$. A spanning forest gives $\mathrm{rank}(B)=r+s-\#\mathrm{components}$.

## Limits

Keep every edge column, including parallel edges with total weight zero. A zero weight breaks invertibility unless that edge is removed and components recounted. This is one cost estimate in a longer trade analysis. I did not check the residual block classifications or replay the formalizations.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct estimate. A parity surface may satisfy binary balance, but a lower area cost alone gives no small activity at weak coupling.
- Design thresholds (2026-12-26) — ARGUED test multipartite trade gadgets by applying the inequality to balanced links. Check the column margins first.
