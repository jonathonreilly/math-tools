---
name: Diagonal scaling that survives augmentation
does: Make a weighted count of alternating augmentations exactly reversible despite different numbers of edges on the two sides.
use_when: A local replacement changes a matching while keeping the graph of available link edges fixed.
kind: counting
field: Combinatorial design enumeration
status: proved
checked: Codex by hand, ambient graph invariance and endpoint normalization
source: https://hexagonmath.org/2612.08151v1 §4 scaled link graph and exact augmenting-path reversibility
found: 2026-12-26
---

## Statement

PROVED. For a triple packing with no repeated pair, delete all triples containing a fixed root. On the other vertices let $G$ be the graph of pairs uncovered after deletion. The old link is a matching $P\subseteq G$. Any matching in $G$ can replace it. Fix $h>0$, and positive $f_v$ depending only on $G$ and common parameters held fixed across the two levels. Use $W_{ab}=G_{ab}f_a f_b/h$. On a simple path $v_0,\ldots,v_{2j+1}$ with free endpoints, even steps in $G\setminus P$ and odd steps in $P$, $j\ge1$, replace the odd steps by the even ones. Then
$$
 \prod_{k=0}^j W_{v_{2k},v_{2k+1}}=
 \frac{f_{v_0}f_{v_{2j+1}}}{h}\prod_{k=0}^{j-1}W_{v_{2k+1},v_{2k+2}} .
$$
Summing over marked simple paths equates the two weighted counts, using the inverse deletion on the larger matching.

## Why it works

CHECKED. Erasing the root again gives exactly the same graph. Even edges use every vertex once, odd edges use every interior vertex once. Both weights equal $h^{-j-1}\prod_l f_{v_l}$. Thus diagonal balancing can be chosen to make walk sums mix before counting without paying the balancing costs again in the inverse operation.

## Limits

Repeat vertices spoil the bijection. Choosing $h$ from the new level or scaling separately for each matching also spoils it. I did not verify the paper’s full control of walks with collisions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Failed for pure endpoint rescaling. Any four-cycle ratio of positive entries is invariant under row and column multiplication. A Wilson class kernel already has a nontrivial ratio. A surviving variant must integrate extra variables or explicitly bound the residual ratio.
