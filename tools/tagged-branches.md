---
name: Branching on proposed colors to thin predecessors
does: Builds a finite graph of prescribed chromatic number and large odd girth inside one host while giving each vertex few distinctly tagged predecessors.
use_when: A homomorphism controls cycles but identifying several predecessors would obstruct the next embedding.
kind: construction
field: Infinite graph theory
status: proved
checked: CHECKED by Codex — closure under finite hitting sets, the branch selection, tag count and odd-walk obstruction
source: https://github.com/Javilop/erdos-62-common-subgraphs/blob/fbd8442962afca081dc497318c999cbe9fa6b4cd/paper.pdf §§2–4, Lemmas 2–4, pp. 2–4
found: 2026-12-26
---

## Statement

PROVED. For a simple graph $G$ of chromatic number $\aleph_1$ and integers $m\ge1,d\ge2$, there is a finite subgraph of chromatic number $m+1$ with a vertex order and tags in a palette of $q=m(m-1)+1$ values. Each vertex has at most $m$ earlier neighbors and their tags are distinct. The forward arrows map to shifts of strictly increasing $d$-tuples in some finite linearly ordered set, deleting the first entry and appending a larger one. Thus every odd cycle has length at least $d$. Extra host edges may be dropped.

## Why it works

First arrange blocks allowing copies over the same ancestors. Choose an induced subgraph of least cardinality $\kappa$ with uncountable chromatic number. For every finite graph with named distinct parameters in it, choose a finite hitting set for the **new** vertices of all injective edge-preserving realizations fixing those parameters, whenever one exists. Close each initial segment of an enumeration under these choices, iterating countably. The resulting chain $M_\xi$, $\xi<\kappa$, is continuous, each of size at most $\max(\aleph_0,|\xi|)<\kappa$. Remove $M_0$, use differences as blocks, discard internal edges and orient forwards. The result still has chromatic number $\aleph_1$ by pairing a hypothetical countable coloring with the countable colorings within blocks.

CHECKED. Give each node of a finite rooted forest a list of distinct original vertices strictly later in block order than all ancestor lists. Use prescribed edges between occurrences only within nodes or along chains, always along original edges. Then all occurrences can be realized injectively. Induct from leaves, proving a subtree can avoid any finite set while ancestors stay fixed. Otherwise a finite hitting set for it lies in the closure preceding its first block, since all the parameters do. Keep this node at its original list and realize the children successively avoiding that hitting set and earlier children by induction. This is a contradiction. Apply at the roots in succession.

Take $K=1+m\sum_{i=0}^{m-1}\binom qi$. By finite Ramsey the shift graph has chromatic number at least $K$ for large enough alphabet. Use [oriented-template](oriented-template.md) to get a finite forward diagram $Y$ with $\chi(Y)\ge K$ mapping there. Make one node per block for each possible tag and color history of all earlier blocks and tag vector for this block. Its parent is the corresponding restriction. For each current vertex and color $a\in[m]$, let $D_a$ collect the tags of its earlier neighbors in $Y$ proposed to have that color. For each $|D_a|\ge m$ keep one edge to an ancestor witnessing it, choosing mutually distinct tags greedily. Realize the forest as above.

CHECKED. A proper $m$-coloring would select a branch. At each block choose each new tag outside the union of its small $D_a$, excluding at most $m(m-1)$ tags. Then record actual colors for the next block. The actual color $b$ has $|D_b|<m$ because a retained witness would contradict properness. The pair $(b,D_b)$ properly colors $Y$ with at most $K-1$ colors. Indeed equal signatures across an edge would put the earlier tag into the very set it avoided. Greedy coloring gives the other inequality. Finally in a closed walk shorter than $d$ the shifted windows have a common position preserved throughout. Odd length would move that entry to a different index in the same increasing tuple.

## Limits

Only one unrestricted host is handled. The number of nodes can grow exponentially with the number of earlier vertices. The compatibility requirement involves actual edges in the original graph. I did not check all the subsequent embeddings in specific ladder and forcing constructions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Reproducing one branch of every possible coloring gives no quantitative mass estimate.
- Erdős 62 (2026-12-26) · ARGUED, open for two arbitrary hosts. Test whether the distinct predecessor tags suffice for injective realization in the second host. A design needing cross-branch edges loses the closure argument.
