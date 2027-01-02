---
name: Partitioning attachments by shrinking a connected core
does: Guarantee long paths between different boundary classes while gaining an edge for each nonsingleton end class.
use_when: Some boundary pairs are close, but every tree joining the boundary through the interior has a common edge budget.
kind: local-to-global
field: Extremal graph theory
status: proved
checked: CHECKED the invariant and the block counting by hand, including a shorter single-mark argument in the all-low branch.
source: https://arxiv.org/pdf/2612.37165v1 §§3.1–3.4, Lemmas 3.2–3.3 and 3.6, pp. 9–13
found: 2026-12-28
---

## Statement

PROVED in the cycle setting. CHECKED the following local version by hand. Let $G$ be a finite simple 2-connected graph, $k\ge3$ an integer, $H$ a set of vertices of degree at least $k$, $D$ a connected vertex set meeting $H$, $S=N(D)$ its external neighborhood. Write $d(U)=|U|-2|U\cap H|$. Assume every connected $U\subseteq D$ meeting $H$ has at least three external neighbors. Every tree with leaves in $S$ and internal vertices in $D$ must have at most $k-1$ edges. Then $S$ partitions into $g\ge3$ nonempty parts. Any two vertices in different parts $i,j$ can be joined through $D$ (all internal vertices there) by a simple path of length at least
$$k-|S|+1-d(D)+\mathbf1_{|S_i|>1}+\mathbf1_{|S_j|>1}.$$
For attachments to a cycle of length at most $2k-1$ with every through-path bounded by both corresponding arc lengths, the tree budget is automatic. Traverse leaves in cycle order and sum the intervening tree distances. Every tree edge separates two sets of leaves and is paid for at least twice.

## Why it works

**CHECKED.** Keep a connected $U$ meeting $H$, initially $D$, and disjoint trees rooted at $A=N(U)$ outside $U$ in $D\cup S$. They partition $S$ by their leaves, with singleton trees for roots in $S$. A tree from $U$ to $A$ extends along these trees, so inherits the edge budget. Hence $f=d(U)\ge0$ by the [deficit fan](deficit-fan.md). Keep $h+f\le |S|+d(D)$ for $h=|A|$.

Suppose $x,y\in A$ have no through-path of length at least $R-f-1$, where $R=k-h+2$. In $G[U\cup\{x,y\}]+xy$ take the 2-connected block of $xy$ with interior $I$. The remaining components $T_i$ each attach to just one $v_i\in I$, by maximality of the block and connectivity of $U$. Their other external neighbors in $G$ lie in $A\setminus\{x,y\}$. A component meeting $H$ has $d(T_i)\ge2$. Indeed its deficit fan to $A\cup\{v_i\}$ can be joined at $v_i$, by a shortest connector if necessary, to an $x$–$y$ path in the block through $v_i$. This costs at least two further edges under the tree budget. The other components have deficit equal to their size.

Put $P=\sum d(T_i)$, $b=|I\cap H|$, and let $X$ be the marked vertices in $I$ losing at least two neighbors on passing to the block. Each has at least two attached units of deficit, so $j=P-2|X|\ge0$. The marks outside $X$ have degrees at least $R-1$, or $R$ if $j=0$ since then all components attach to $X$. Their excess over all other interior vertices is $j-f$. If any such mark exists, the [path bound](deficit-fan.md) gives length at least $R-f-1$, a contradiction.

Thus all $b$ marks in $I$ lose at least two neighbors apiece. If all components were unmarked, then $b\ge1$ and each such mark loses at most $P-2(b-1)$. Designating just one costs $|I|-1$ more in the path bound. Since $|I|=2b-P+f$, the total cost is at most $f+1$, again impossible. Pick a marked component $T=T_i$. Its deficit is at most $P-2(b-1)_+\le f+b-2(b-1)_+\le f+1$.

Pass to $T$. Its boundary loses $x,y$ and adds only $v_i$, preserving the invariant. The discarded $U\setminus T$ is connected since $T$ attaches to the block at one vertex. Join the displaced trees through it to root $v_i$. The boundary strictly shrinks. At termination extend each long path along its two root trees. A nonsingleton part has its root outside $S$, giving at least one extra edge.

## Limits

The three-neighbor hypothesis cannot be inferred from 2-connectivity alone. The partition does not give simultaneous disjoint long paths. The shorter single-mark count replaces part of the paper's proof on p. 10. I did not verify the full cycle case split in §4.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. No direct use seen. A tree budget on a graph of plaquette supports gives no probability or sign estimate for the corresponding configurations.
