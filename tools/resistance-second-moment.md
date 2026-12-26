---
name: Resistance second moment by leaf elimination
does: Bound a quadratic resistance sum by a tree length and a cut budget measured in different weights.
use_when: Rounding in electrical energy requires a second moment and raw edge counts are too costly.
kind: bound
field: Network theory
status: proved
checked: Codex expanded the centered fourth moment and integrated the cut count.
source: https://hexagonmath.org/2612.08219v1 §3, second moment of effective resistances
found: 2026-12-26
---

## Statement

PROVED. For a finite connected undirected network with positive conductances $c_e$, write $L$ for its Laplacian and $R_{ij}=(e_i-e_j)^\top L^\dagger(e_i-e_j)$, with coordinate vectors $e_i$. If nonnegative capacities $P_e$ on the edges have every nontrivial cut at least $a>0$, then
$$S=\sum_e c_eR_e^2\le2\,\operatorname{MST}(R),\qquad S\le16 a^{-2}\sum_e P_e^2/c_e.$$
Use the complete graph of effective resistances for the tree.

## Why it works

CHECKED. Eliminate a tree leaf $v$ of current network degree $d$ (sum of conductances). Put $q=1/d$, $p_i=c_{vi}/d$. Minimizing over its potential adds $dp_ip_j$ on each surviving pair and preserves surviving resistances. In the embedding $x_i=(L^\dagger)^{1/2}e_i$, $x_v-\sum p_i x_i$ has squared norm $q$ and is orthogonal to surviving differences. Let $Y$ be the centered neighbour point sampled with law $p$, $V=E\|Y\|^2$, $T=EYY^\top$. The decrease divided by $d$ is
$$E(q+\|Y\|^2)^2-\tfrac12 E\|Y-Y'\|^4=q^2+2qV-V^2-2\operatorname{tr}T^2\le2q^2$$
for an independent copy. Thus each charge is at most twice the original tree resistance to the parent. At threshold $t$ with $k\ge2$ components of pairs of resistance at most $t$, the edges above threshold carry capacity at least $ak/2$. Integrate $k-1$, use Kruskal and then Cauchy to get $S\le4\sqrt{S\sum P_e^2/c_e}/a$.

## Limits

ARGUED. The tree inequality does not need capacities. A tiny bottleneck can destroy the second bound. I did not verify the full reduction from fractional cut distance or its algorithmic constants.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct action. Even for a scalar Gaussian comparison a second resistance moment need not stay bounded as the lattice grows. Test that sum before using it on a boundary graph.
