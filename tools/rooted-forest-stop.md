---
name: Stopping a rooted compatibility expansion
does: Extract small connected blocks touching a prescribed set with a forest bound on the first large block and exact interactions on untouched vertices.
use_when: Distant components must still carry their partition function after a local expansion.
kind: local-to-global
field: Statistical mechanics
status: proved
checked: CHECKED by Codex by replaying both terminal branches and extending the factor bound to continuous weights.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hard-sphere-fluctuations-on-the-regular-Boltzmann-lifespan-September-23-2026/paper.pdf §4.1, stopping and graph replay (04-cluster-expansion.tex, lines 83–158)
found: 2026-12-22
---

## Statement

PROVED for a finite set $W$, nonempty $R\subseteq W$, integer $M\ge2$, pair weights $a_e\in\{0,1\}$. Write $P(U)=\prod_{e\subset U}(1-a_e)$ over all unordered pairs in $U$, and $u(B)=\sum_{G\ \mathrm{connected\ on}\ B}\prod_{e\in G}(-a_e)$, with singleton value 1. Then
$$
 P(W)=\sum_{R\subseteq I\subseteq W} P(W\setminus I)
 \sum_{\pi}\prod_{B\in\pi}u(B)+\mathcal R,\qquad
 |\mathcal R|\le\sum_{I,F}P(W\setminus I)\prod_{e\in F}a_e .
$$
The partitions $\pi$ of $I$ have every block meeting $R$ and of size $<M$. In the bound $R\subseteq I\subseteq W$ and $F$ is a forest spanning $I$ with every component meeting $R$, exactly one of size $M$ to $2M-2$, the others smaller than $M$. Count each forest once.

## Why it works

Fix a priority order. Split the first unused factor between distinct components with at least one rooted, choosing deletion or a negative merge. Keep internal factors. Stop immediately at size $M$. A forest tells how to replay every choice. On completion expand retained internal factors. Replaying each full graph recovers exactly its components touching $R$. On stopping, both input sizes are at most $M-1$ and the unvisited vertices still have all their mutual factors.

CHECKED. This argument also works for $0\le a_e\le1$. Replay uses only the distributive law and dropping unused factors costs at most 1. The same domination with moduli works for complex weights satisfying $|1-a_e|\le1$. With just one rooted edge and $M=2$ the remainder is $-a_e$, so the coefficient one is necessary.

## Limits

No smallness follows without a summable measure on the forests. Taking absolute values on every unused edge before integrating can lose the bulk cancellation. A pair rule does not give this size cap for a many-body merge.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open after blocking. Explore pairs of blocks from a seam and retain the partition function away from it. Kill a proposed small-activity estimate by testing one bare factor $a=1-e^{-\beta s}$ against product Haar. For a nondegenerate plaquette $s>0$ almost surely, so its mean tends to 1. Also, a plaquette meets four links. A direct small-pair argument fails both tests. See the [box test](../work/openai/b24/box-test.md) for the distinct role of cycles.
