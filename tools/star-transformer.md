---
name: Sparse star exchange by a bipartite line graph
does: Exchange two possible star centres under clique decomposition with rooted two-density arbitrarily near the clique size.
use_when: A local replacement must work with either boundary choice and stay sparse in every subgraph.
kind: construction
field: Graph decompositions
status: proved
checked: CHECKED both decompositions and the path charge for all subsets by hand.
source: https://hexagonmath.org/2612.08273v1 Depth-ℓ bipartite-line-graph star construction and following density lemma
found: 2026-12-26
---

## Statement

PROVED. Given integers $q\ge4,\ell\ge2$, $d=q-1$ and independent roots $R=\{x,x'\}\cup R_0$ with $|R_0|=d$, construct a simple graph $T$ with $R$ independent such that adjoining either star from $x$ or $x'$ to $R_0$ permits a $K_q$ edge partition. With $a=q+1/(2(\ell-1))$, every subgraph $H$ satisfies $e(H)\le a|V(H)\setminus R|$ and, for $v(H)\ge3$, $e(H)\le a(v(H)-2)+1$.

## Why it works

Take two depth-$\ell$ trees with root degree $d$ and $d-1$ children at other internal nodes. Join leaf layers by $d-1$ distinct cyclic shifts to form a simple regular bipartite graph $D$ (reverse the second tree's colours if needed). In its line graph identify edges at one root $o$ with $R_0$ and remove their mutual edges. Connect both new centres to all other line vertices. For each vertex except $o$ take its incident edge set plus the centre of its colour. The neighbours of $o$ all choose the same centre. Swapping colours changes the required star.

CHECKED. For $m$ selected nonroots let $h,t$ count line edges to $R_0$ and to omitted nonroots. With all roots present the count is $qm+(h-t)/2$. Continue each entrance edge down a tree branch. The nonroot parts are disjoint, so either distinct exits pay for entrances or $\ell-1$ selected vertices pay for each surviving entrance. Thus $(\ell-1)(h-t)\le m$. For at least two selected roots this also proves the second bound. With $b\le1$ roots count at most $(q-2+b)m$ edges, sufficient for $m+b\ge q$. For smaller orders use the complete graph.

## Limits

Tree size grows exponentially in depth for fixed $q$. The leaf joining must keep bipartiteness and simplicity. The full absorber construction and its optimality require other arguments.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Disjoint paths on growing trees do not embed at bounded distortion in fixed-dimensional lattice boxes.
- Random design thresholds (2026-12-26) — ARGUED try replacing expensive boundary changes in absorption. Kill the extension if a required root-root edge remains in the added layer.
