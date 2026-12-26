---
name: Cycle excess under arbitrary relabeling
does: Cap the gain over the smaller forest rank for a sparse random graph matched to a fixed sparse graph.
use_when: The matching permutation may depend on every edge, defeating a fixed-permutation estimate.
kind: counting
field: Random graph theory
status: proved
checked: Codex checked the partial injection count and the short and long cycle charges.
source: https://arxiv.org/abs/2612.40189 §2 pp. 3–4, Proposition 4
found: 2026-12-26
---

## Statement

PROVED. Let $X$ be fixed simple undirected on $n$ vertices with at most $An$ edges, $A$ fixed. Let $Y$ be random simple on the same number of vertices and $\Pr(S\subseteq E(Y))\le(C/n)^{|S|}$ for every edge set $S$, $C\ge1$ fixed. Write $\rho(G)=n-\#\text{components}$, including isolates. For $M=\max_\pi|E(\pi X)\cap E(Y)|$ over bijections, the positive part of $M-\min(\rho(X),\rho(Y))$ has expectation $O_{A,C}(n/\log n)$ and is at most $b(A,C)n/\log n$ with probability tending to one, uniformly in $X$.

## Why it works

CHECKED. A specified $s$-edge subset using $j$ vertices has at most $n^j$ images. Union-bound over subsets of $X$, not all completed permutations. The chance of any embedding with $s-j>t$ is at most $(2C)^{An}n^{-t}$, at most $e^{-n}$ for $t=(A\log(2C)+1)n/\log n$. In each intersection retain only components with cycles. Their rank excess is $s-j+$ the number of those components. Pick one cycle from each. At most $n/(\ell+1)$ are longer than $\ell=\lfloor\log n/(2\log(2C))\rfloor$. The expected count of all shorter ones in $Y$ is at most $\sum_{h\le\ell}(2C)^h\le2\sqrt n$. The intersection rank is bounded by either input rank.

## Limits

A random first graph requires conditioning that preserves the edge-set bound. Equal marginal edge probabilities alone give no such control. This only bounds the excess. The construction approaching the forest rank is separate. I did not replay the author's formal files.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use at weak coupling. Random spanning configurations on a lattice need not pay a factor inverse in the full volume per specified edge. A fixed small loop with nonvanishing occurrence already violates that hypothesis.
