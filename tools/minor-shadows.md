---
name: Packing separated tree minors through a connected quotient
does: Converts failure of a distance packing into a bounded number of balls whose radii are independent of the packing target.
use_when: Connected contractions preserve separation but can destroy a minor inside one part.
kind: local-to-global
field: Structural graph theory
status: proved
checked: CHECKED by Codex the finite lifting, second hitting pass and budgets, assuming the clean partition and width lemmas.
source: https://arxiv.org/pdf/2612.41025v1 §§3–4, Lemma 10, Theorems 19 and 21, pp. 8–9, 21–24
found: 2026-12-26
---

## Statement

**PROVED** (finite version). Let $T$ be a tree on $h\ge1$ vertices, $G$ a finite simple graph and $k,d\ge1$ integers. Either there are $k$ vertex sets inducing graphs with a $T$ minor and pairwise graph distance $>d$, or deleting the closed radius-$500^{h}d$ balls about at most $2h(k-1)$ vertices leaves no $T$ minor. Minor models use disjoint connected branch sets joined along tree edges.

## Why it works

For $h=1$ take a maximal packing. Otherwise put $r=500^{h-1}d$. Pack maximally at distance $>d$ sets of ambient radius at most $r$ containing the full binary tree of height $h$ as a minor (height in edges). It contains $T$ as a minor. In the no-packing case fewer than $k$ centers suffice. Delete radius $r+d$ about them. The remainder $F$ contains no radius-$r$ subdivision of that binary tree. The hard construction (Thm. 19) partitions $F$ into connected parts in radius-$r$ balls of $F$ with every nonadjacent pair at distance $>d$. Its induction contracts boundary pieces and subdivides incident edges to prevent artificial shortcuts.

**CHECKED.** Retain quotient vertices whose parts miss the original radius-$(r+2d)$ balls. A path of length at most $d$ between retained parts cannot leave $F$. Thus nonadjacent quotient models lift at separation $>d$. By the distance-one lemma, delete quotient neighborhoods of at most $h(k-1)$ vertices to get a $T$-free quotient. Their lifts cost radius $3r+1$ each, by one edge and a diameter $2r$.

Contraction can hide whole models. Outside radius $3r+2d$ of the first centers and the lifted neighborhoods, send each minimal remaining model to the parts it touches. These form a connected set in the $T$-free quotient. Its closed one-neighborhood meets an interval of bags in a path decomposition with at most $h-1$ vertices per bag (Cor. 9). Disjoint intervals give separated lifts, so greedily stabbing intervals at their earliest right endpoints needs at most $k-1$ bags. Lift those bag vertices with radius $3r+1$. The center counts add to $2h(k-1)$ and $3r+2d\le500^hd$.

## Limits

The second pass is essential. I did not audit the full partition induction, the width theorem or infinite-cardinal version. Constants grow exponentially in the tree size.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — Untested for organizing exceptional plaquette clusters. Check first whether the bad event forces a fixed branching minor. A single winding path misses every trivalent tree, so this cannot alone bound winding contributions.
- ARGUED · Far-apart Erdős–Pósa conjecture for planar minors (2026-12-26) — the second pass suggests using subtrees of a bounded-width tree decomposition. The obstruction is obtaining the initial partition when the excluded minor has cycles. Open.
