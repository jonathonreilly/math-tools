---
name: Lifting odd cycles by reflection of orbit indices
does: Produce disjoint short and doubled cycles without assuming equal orbit sizes.
use_when: A permutation can be transferred across an adjacency relation and moving orbits contain an odd cycle in the quotient.
kind: construction
field: Graph theory
status: proved
checked: Codex checked integer lifts, reduction to the two-primary permutation and the asymmetric case by hand. No Lean port replay.
source: https://github.com/badge1729/minor-conjectures/blob/4d1767be46eb496095c2f6b86821071f57fe9837/problems/0004-mizzi-odd-cycles/MC-0004.pdf Lemma 2 and §§3–4, pp. 2–3
found: 2026-12-28
---

## Statement

**PROVED.** In a finite simple undirected graph let a permutation $p$ obey $G(px,y)=G(x,py)$ for the adjacency indicator. Join distinct moving orbits if any edge connects them. Take a simple odd $k$-cycle in this quotient and start at a shortest orbit of size $m$. Number each orbit of size $d_i$ cyclically so $p$ increments. Choose for edge $i$ an allowed index sum $s_i$ modulo $\gcd(d_i,d_{i+1})$. For $c=s_{k-1}-s_{k-2}+\cdots-s_1+s_0$, put $f=\#\{x\bmod m:2x=c\}$. There are mutually vertex-disjoint copies of $f$ cycles of length $k$ and $(m-f)/2$ of length $2k$.

## Why it works

**CHECKED.** Opposite shifts preserve edges. The Chinese remainder criterion makes the sum condition sufficient. Start $t_0=0,\ldots,m-1$ and set $t_{i+1}=s_i-t_i$ in the integers, reducing only for the visit. Pairwise differences retain their absolute values below every orbit length. The return is $c-t_0$ modulo $m$. Close fixed paths and concatenate exchanged pairs.

**PROVED** for nonisomorphic connected nonbipartite bases with isomorphic canonical double covers, align layers to write the second adjacency as $G(x,py)$. For permutation order $2^h u$ with $u$ odd, shifting both inputs by $(u-1)/2$ powers replaces $p$ by $p^u$. Looplessness of both graphs excludes internal sums of either parity. A bipartite quotient would absorb the twist by shifting just one part. On an odd cycle the twist changes $c$ by one, so the even $m$ yields two fixed labels for one graph and none for the other.

## Limits

**CHECKED.** The cycles need not be induced. For an asymmetric connected nonbipartite graph with an extra cover symmetry $(a,b)$ preserving layers, $p=ab^{-1}\ne1$ gives the paired action $(p,p^{-1})$. Even order would give an ordinary involution, and a bipartite quotient would give an automorphism by opposite shifts (internal edges are excluded by odd order and looplessness). Thus an odd quotient cycle exists and $m\ge3$ is odd, giving both lengths in one graph.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED.** No direct use. Lifting winding paths controls neither their signed weights nor their total contribution.
- Recognition of unstable graphs (2026-12-28) · **PROVED** obstruction above. Excluding disjoint cycles of the indicated lengths rules out an extra cover symmetry for an asymmetric base under the stated hypotheses.
