---
name: Delayed metric cells with an injective centre count
does: Extract nearly full-rank forests with locally determined component counts in two graphs.
use_when: Two graphs have matching bounded-radius statistics but their spanning trees have incompatible shapes.
kind: local-to-global
field: Sparse graph alignment
status: proved
checked: Codex checked the digit injection, tie bound and deterministic matching loss.
source: https://arxiv.org/abs/2612.40189 §§6–7 pp. 9–13, Lemmas 10–13 and Theorem 3
found: 2026-12-26
---

## Statement

PROVED. For a finite simple graph on $n$ vertices let $\rho=n-\#\text{components}$. Fix integers $K,Q,r,D\ge1$, $m=KQ$. Independently label each vertex $u$ uniformly in $\{0,\ldots,m-1\}$. At $x$ assign the unique minimizer of $a(u)+Qd(u,x)$, leaving ties unassigned. Keep a nonempty cell only if its centre has $|B_{4K}(u)|\le D$. If $S$ is the sum of kept cell sizes minus the number of kept cells, then
\[
 \rho-ES\le\#\{x:|B_{5K}(x)|>D\}+n\left((DK)^2/m+r/K+1/r\right).
\]
For $b$ possible unrooted connected induced cell types up to size $D$, labels can be fixed so every count is within $\sqrt{bnD}$ of its mean. For two equal-order graphs with the same limiting frequencies of every finite rooted ball, converging to a locally finite probability law, a common spanning forest after relabeling has at least $\max(\rho_1,\rho_2)-o(n)$ edges.

## Why it works

CHECKED. Winners are within $K$ and win along shortest paths, hence cells are connected. Outside the exceptional balls ties cost at most $D^2/m$. A centre wins at itself. Unless its digit is below $Qr$, subtract $Qr$ there. This injects winning assignments into those with a strict minimum in $B_r$, costing at most $1/|B_r|$. Sum the bound $1/|B_r|\le1/|\mathrm{component}|+1/r$ and cancel the component count.

PROVED. Type indicators read only $2K$-ball digits, so each accepted centre can depend on at most $D$ centres counting itself. Fix labels by conditional expectation of the summed squared count errors. Pair equal types and copy a spanning tree per pair. Lost edges beyond trimming are bounded by the sum of absolute count discrepancies weighted by type size. Choose $r$, then $K,D,m$ large in that order before taking the graph limit.

## Limits

The estimate is additive. Local convergence without tightness of finite ball sizes is insufficient. Extra cycle edges require separate probabilistic control. I did not replay the formal development or verify the uniform running-time schedule.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed at the required scale. Matching all but $o(D^4)$ local cells on the two tori still allows an unbounded total cost. Cutting one seam already changes order $D^3$ incidences.
- Local graph approximation (2026-12-26) — ARGUED. This compares existing approximants only. Test whether the omitted cycles carry a positive density of constraints before using it to build new ones.
