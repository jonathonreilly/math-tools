---
name: Sparse incidence signs for a graph contraction
does: Recover an entire graph contraction as the mixed moment of sparse rank-one edge probes.
use_when: Each edge can be measured separately but neighboring edges must use the same vertex label.
kind: counting
field: Probabilistic combinatorics
status: proved
checked: Codex checked the support factor, arbitrary positive vertex degrees and a variance obstruction by hand
source: Note 000064 [Definitions 7.1–7.2 and Lemma 7.3, pp. 10–11](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000064-key-agreement-from-planted-clique/key-agreement-from-planted-clique.pdf)
found: 2026-12-22
---

## Statement

**PROVED** for a simple graph with a universal vertex and at least two vertices. **CHECKED** for every finite simple graph $H=(V,E)$ without isolated vertices. Order each edge's endpoints and assign it a real $m\times m$ matrix $Z_e$. Choose independent uniform $s$-subsets $S_u$ of $[m]$ for $1\le s\le m$. Independently at each $(u,i)$ choose uniform incident signs $(t_{uei})_{e\ni u}$ with product one. Use the rank-one matrix
$$P_{uv}(i,j)=1_{i\in S_u}1_{j\in S_v}t_{u,e,i}t_{v,e,j}.$$
For the Frobenius pairing,
$$\mathbb E\prod_e\langle P_e,Z_e\rangle=(s/m)^{|V|}\sum_{i:V\to[m]}\prod_{e=uv} Z_e(i_u,i_v).$$
For an independent copy $P'$ in place of $Z$, the conditional answer given $P'$ is $(s^2/m)^{|V|}$.

## Why it works

Each selected index at a vertex collects a subset of the incident signs. If that subset is nonempty and proper, flipping one sign inside and one outside preserves the law and reverses the monomial. Only one label per vertex survives. Its support costs $s/m$ once per vertex, even at high degree. In the copy calculation all remaining signs multiply to one and there are $s^{|V|}$ assignments. This argument also covers a leaf, whose only sign is one.

## Limits

**CHECKED.** For matrices each supported on the single entry $(1,1)$ of value one, the rescaled unbiased estimate is $(m/s)^{|V|}$ times a Bernoulli variable of mean $(s/m)^{|V|}$. Relative variance is $(m/s)^{|V|}-1$. Exact cancellation in the mean gives no general sampling guarantee. No source code was run.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, failed as a generic estimator.** For a finite spin truncation one could probe shared indices across a seam. The single-entry test already loses exponentially for sparse supports on a growing seam. Revisit only with a delocalization estimate and a bound on the omitted representations. The projection alone works just as well for abelian labels.
