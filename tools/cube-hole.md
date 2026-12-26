---
name: Repairing matching residues across a hole
does: Tile a complete graph minus a large clique with cubes using a bounded number of auxiliary groups per repair.
use_when: Cross-group edges are translation matchings with the wrong residue and internal edges of the old groups are forbidden.
kind: construction
field: Graph decompositions
status: proved
checked: CHECKED the interval schedule, matching budget, rank counts and final divisibility by hand. Used the cited matroid partition criterion.
source: https://arxiv.org/pdf/2612.40008 §§2–3, Lemmas 2–5 and 7, pp. 2–5
found: 2026-12-26
---

## Statement

PROVED. Let $d\ge7$ be odd, $N=2^d$, $r=N\bmod d$, and $1\le a<d$ with $ar\equiv1\pmod d$. The edges of $K_{(a+d)N}$ outside a specified $K_{aN}$ partition into copies of the $d$-cube. Split the hole into $a$ old groups and the rest into $d$ new groups $B_i$, each a copy of $W=\mathbb F_2^d$. A matching of shift $b$ joins label $x$ to $x+b$, excluding zero shifts within a group.

## Why it works

CHECKED. Independent $d$ directions in a binary space give disjoint cubes on cosets. To consume $h=d+r$ matchings from each old $A$ to each $B_i$, cut an interval of length $dh$ first into $d$ bins of length $h$ then into packets of length $d$. A whole packet uses directions $(1,b)$ on the two groups. A split $u,d-u$ across $i,i+1$ uses four groups $A,B_i,B_{i+1},R$ labeled $0,p,q,p+q$ for independent bits $p,q$. Use $u$ directions $(p,b)$ and $d-u$ directions $(q,b)$. The extra edges are matchings from $B_{i+1},B_i$ respectively to $R$. Take $R=B_d$ except at $i=d-1$, where $R=B_1$. A new pair occurs at most twice per old group, hence loses at most $M=2(d-1)^2$ shifts overall.

At each choice prior use excludes at most $h+M$ shifts. A span of fewer than $d$ independent directions with nonzero projected rank hits each prescribed projection in at most $N/4$ points. The initial nonzero projection is free. Since $h+M\le2N/3$, greed works. Remaining old-new counts $N-h$ are divisible by $d$.

For each new pair remove its count modulo $d$ in cross shifts and complete this to $d$ independent directions by common internal shifts on both groups. Only do this for positive remainders. Prior internal use excludes at most $2(d-1)^2$ shifts and the same rank bound applies. Remaining cross counts are multiples of $d$ and at least $N/3$. Internal counts are multiples of $d$ by vertex degrees and at least $N-1-(d-1)^2\ge2N/3$.

CITED Horn partition criterion. For $kd$ remaining directions, rank-$s$ subsets must have size at most $ks$ for partition into $k$ independent sets. For $s<d$ a nonempty subset has at most $2^{s-1}$ cross or $2^s-1$ internal elements, enough by the density thresholds. For $s\ge d$ use the total. Each set thus has size exactly $d$.

## Limits

This requires whole translation matchings. Degree divisibility alone for a sparse or arbitrarily damaged graph does not give the greedy choices.

## Tried on

- Yang–Mills (2026-12-26). No use seen. These binary translation factors do not respect shared-link Wilson weights.
- Graph design problems (2026-12-26). ARGUED, untested for the growing-degree regime of the Oberwolfach problem. The first obstacle is that each independent direction pair gives only four-cycles.
