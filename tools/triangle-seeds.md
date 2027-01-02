---
name: Charging marked deletions across common-neighbor sets
does: Saves a fifth of a degree power in the triangle count using an asymmetric order of the forbidden graph.
use_when: Failure to extend a small tuple has a witness reused across many pairs of seeds.
kind: counting
field: Ramsey theory
status: proved
checked: CHECKED by Codex — branching multiplicities, overlap packing and the exponent balance
source: https://github.com/Javilop/erdos-568-clique-test/blob/e3a8692f0732271bc353a6acea7498e5b37a7031/paper.pdf §3 Lemma 3 pp. 3–5
found: 2026-12-26
---

## Statement

PROVED. Let $G$ have $h$ vertices, no 4-cycle, and a proper three-coloring $A,B,C$ with an order in which vertices of $A$ have at most three earlier neighbors and all others at most one. Every simple $G$-free graph $F$ on $n$ vertices with maximum degree $\le d$, $d\ge1$, has $T=O_h(nd^{9/5})$ ordered triangles.

## Why it works

Put $\delta=T/(nd^2)$ and $M=\max(100h^2,16\sqrt{hd},(\delta d^2)^{1/3})$. In each $Y=N(a)\cap N(b)$, ordered seeds with repeats allowed, mark a set $X$ of one to three vertices if deleting at most $M/8$ elements of $Y$ leaves fewer than $h$ common neighbors of $X$ in the host with at least $2h$ neighbors in what remains of $Y$. Call this direct mark primitive. Propagate marks down whenever $\ge M/(8h)$ one-point extensions are marked. Delete a low-degree vertex (degree $<M$ in $Y$) or marked singleton and recompute.

A nonempty stop embeds $B,C$ in $Y$ and $A$ in the host. Move the later children of each $A$ vertex with that sole predecessor into a batch immediately after it. Each future $A$ vertex sees at most one member of a batch by absence of four-cycles. Avoid extensions spoiling an unmarked predecessor tuple. Their union costs $\le M/8$, so nonprimitivity supplies a parent with enough available children.

CHECKED. Initial ordered edge mass across seed pairs is $\sum_{xy\ {\rm oriented}} |N(x)\cap N(y)|^2\ge T^2/(nd)$. Low deletions cost at most $2Mnd^2$. A high deletion of $x$ with degree $l$ branches to $\gg_h M^{j-1}$ distinct primitive $j$-sets for some $j\le3$ (weight each leaf $(8h/M)^{j-1}$, multiplicity at most $(j-1)!$). Split its charge. Fix $a,x,X$. Each second seed $b$ leaves a set $Z_b\subset N(a)\cap N(x)$ of size $\ge7l_b/8$ after its witness deletion. Each overlaps $\ge2h$ with fewer than $h$ others by primitivity. Color this overlap graph with $h$ colors. Within a color with $u$ sets and total size $L$, $L^2\le q(L+2hu^2)$ for $q=|N(a)\cap N(x)|$, and $u\le8L/(7M)$. Thus $L\le2q$. Summing gives high cost $O_h(Td^2/M^2)$ when $M\le d$, zero otherwise. Hence $\delta^2\ll_h d^{-1/2}+\delta^{1/3}d^{-1/3}$, as required.

## Limits

The no-four-cycle condition controls batches. This is the triangle input, not an audit of the exponent schedules in the general and bipartite Ramsey arguments.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Elementary plaquettes already give four-cycles.
- Erdős 568 (2026-12-26) · PROVED application to the four-thirds clique test. ARGUED, open beyond that exponent. Test if a replacement order can handle two children arriving at the same future tuple.
