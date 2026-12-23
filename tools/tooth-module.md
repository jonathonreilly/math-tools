---
name: Modules forced by a forbidden complement path
does: Turns mixed adjacency to a common neighborhood into genuine modules of that neighborhood.
use_when: A decomposition by disjoint teeth fails because a vertex in another tooth has both neighbors and nonneighbors in one tooth.
kind: rigidity
field: Extremal graph theory
status: proved
checked: Codex reconstructed all fifteen pair relations and the sharp six-vertex counterexample.
source: https://raw.githubusercontent.com/machine-qed/erdos-hajnal-six-vertex-path/main/paper/erdos-hajnal-p6.pdf §1.1 Lemma 1.1 and Fig. 1(a)
found: 2026-12-22
---

## Statement

PROVED. Work in a finite simple graph $G$ with no induced **complement** of a six-vertex path. Suppose $v,a$ are nonadjacent, $Z\subset N(v)\cap N(a)$ and $u\notin Z$ sees $v$ but misses $a$. For each connected component $K$ of the complement of $G[N(u)\cap Z]$, every vertex of $Z\setminus K$ is adjacent to all or none of $K$. Thus $K$ is a module in $G[Z]$.

## Why it works

CHECKED. Another component is complete to $K$. If $y\in Z\setminus N(u)$ sees only part of $K$, walk in the complement of $K$ from a neighbor to a nonneighbor of $y$. At the transition take $w,z$ with $yw$ present, $yz,wz$ absent. On $v,a,u,y,z,w$ the missing pairs are exactly $va,au,uy,yz,zw$. The other ten follow from the two common-neighbor conditions, the choice of $u$ and $yw$. This is the forbidden complement path. PROVED in §2 the modules allow one to prune the decomposition tree before counting sparse pairs.

## Limits

CHECKED. On those same six vertices delete just those five edges from the complete graph. Set $Z=\{y,z,w\}$. The component $\{w,z\}$ is mixed by $y$. This graph has no seven-vertex induced subgraph. A longer forbidden path alone cannot imply this step.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use identified. Wilson support does not forbid a six-site adjacency pattern of this kind.
- Erdős–Hajnal conjecture (2026-12-22) — PROVED use for the six-vertex path after complementation. The seven-vertex substitution fails as above.
