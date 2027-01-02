---
name: Tree of flows for two deletion budgets
does: Replace a universal disconnection test by existential per-arc lists and a fixed number of coupled ordinary flows.
use_when: Every cut must survive two kinds of deletion, with independent integral charges.
kind: construction
field: Combinatorial optimization
status: proved
checked: Codex checked the residual cut argument and the independent, rather than simultaneous, augmentations.
source: https://arxiv.org/pdf/2612.36151v1 pp. 5–7, Lemma 1
found: 2026-12-28
---

## Statement

PROVED · On a finite directed graph with terminals $s\ne t$, integers $A,B\ge1$, and arc weights $1\le a_e\le A$, $1\le b_e\le B$ integral, the following are equivalent.

1. For every pair of disjoint arc sets $C,D$ with $a(C)<A$ and $b(D)<B$, a directed $s$–$t$ path survives their deletion.
2. For each arc choose a marking of a full $A$-ary tree of depth $B-1$. The root is unmarked, marks persist downwards, and each unmarked node has at most $a_e$ marked children for that arc. At each leaf set the capacity of arc $e$ to $Ab_e$ if marked, otherwise $a_e$. Every one of the $A^{B-1}$ leaf networks admits a flow of value $AB$.

One may swap the budget pairs to minimize the leaf count. To protect a flow of value $p$ against $q$ vulnerable arc deletions take $A=p$ and $a_e$ the positive capacity capped at $p$, $B=q+1$ and $b_e$ equal to one on vulnerable arcs and $B$ elsewhere.

## Why it works

CHECKED · Given the markings, descend avoiding every mark in $C$ since fewer than $A$ children are forbidden. At the leaf, deleting both sets costs at most $A-1+A(B-1)$ on any cut.

Conversely maintain at depth $j$ an integral $b$-flow of value $j$ on marked arcs. Give its residual arcs auxiliary capacity $A$ and the unmarked arcs capacity $a_e$. A cut of capacity below $A$ has no outgoing residual arc. Marked arcs across it are saturated forward with no backflow, hence their $b$ sum is $j<B$. Together with the unmarked cut arcs this contradicts survival. CITED · Integral max-flow gives $A$ unit paths. Assign one to each child, mark its new arcs, and augment separately from the same parent. A leaf cut either has marked weight at least $B$ or has $B-1$ and unmarked weight at least $A$.

## Limits

Residual capacity one may serve several different children because the flows are alternatives. Demanding simultaneous routing would invalidate the proof. The number of coordinates can be exponential. I did not check the subsequent runtime or hardness claims.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No use seen. Positive cut capacities and deletion budgets do not describe signed character cancellations.
