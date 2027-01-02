---
name: Moving isolated cliques to bound a minimal obstruction
does: Turn bounded excess of a clique partition over a packing into an explicit finite bound on a smallest cover obstruction.
use_when: Each nontrivial clique can afford two prescribed purchases and neighbouring cliques can share a purchase.
kind: local-to-global
field: Extremal set theory
status: proved
checked: CHECKED by Codex — checked the swaps, both incidence charges, the convex endpoints and preservation of both optima under matching compression
source: https://github.com/Javilop/erdos-719-clique-gap/blob/02e35c74ce30fc94ecb046ef844bda98b115f626/six/paper.pdf §§2–4 pp. 2–4, Theorem 2 p. 9
found: 2026-12-26
---

## Statement

PROVED. In a finite family of distinct four-sets, two rows touch when they share a triple. Write $m$ for the largest pairwise nontouching subfamily, $q$ for the fewest parts in a partition into pairwise touching groups and $\tau$ for the fewest triples meeting every row by inclusion. For integer $g\ge1$ put
$$ b=3g-1,\qquad R=\left\lfloor\max\{14b/3,\ b/2+\sqrt{3/8}\,b^{3/2}\}\right\rfloor. $$
If $q-m\le g,\ \tau>3m$ is possible, it is possible with $q\le R$ on at most $5R$ points.

## Why it works

PROVED. Minimize $m$ and set $B=3(q-m)-1$. Partition optimally. Groups with a common triple are stars, numbering $s$. Other groups lie on five points, since a row missing part of the triple common to two rows must use both tips. Call these tops. On five points index rows by the omitted point and triples by omitted pairs. Two prescribed edges of this $K_5$ leave at most two vertices uncovered if distinct. A top costs three even with up to two prescriptions. A nonfull top without prescriptions costs two.

On the contact graph of tops choose a forest of disjoint paths maximizing the edge count $\ell$, then minimizing the number $H$ of degree-two vertices, then maximizing nonfull isolates $i$. Share one face per edge and pay in path order. Thus $2s+\ell+i\le B$. Every neighbor of an isolated full top is between two full leaves. Otherwise one can add an edge, free a degree-two neighbor or free a nonfull leaf, respectively. Exchange either leaf with the isolate. Collect all full tops that can become isolated by such swaps into $U$ of size $u$. Their neighbors are fixed centers, numbering $p$. The supports in $U$ meet pairwise in at most two points since every neighbor stays degree two. Each center initially has two leaves of $U$, as seen just before its first possible swap. Hence $2(s+p)\le B$ and
$$ q=s+2\ell-H+u-2p+i\le 2B-3s-3p+u. $$

For $W$ a support in $U$, mark an edge active if the corresponding triple occurs outside its group. Count incidences $j(W)$ of such triples with supplying tops. Only centers supply, so $\sum j\le10p$. With no stars some maximum packing avoids this group, since a drop of one after deletion would allow paying three by minimality. It must touch all five rows. An external row touches at most two, hence $3u\le10p$.

With a star, delete rows on its anchor and then on two arbitrary triples. A first drop in $m$ at any step contradicts minimality since $q$ fell and the cost is at most three. Thus any two triples can be avoided and any three cost at most one packing row. Every vertex $v$ has active degree at least three. Otherwise cover the group with two edges at $v$ including its active ones and the edge between the remaining vertices. The row omitting $v$ can be added back to any surviving packing, giving exactly the forbidden drop.

Each supplying star chooses a pair of its anchor in $W$. Its active edges lie in the complementary triangle. Let $F_W$ be the graph of distinct pairs and $A(W)=(2-j)_+$ times the number of vertices of $F_W$ of degree at least two. Then $A+5j\ge6$. For $j=1$ at least three triangles are needed for eight active edges. For $j=0$ each vertex belongs to at least two triangles. Thus with $k$ pairs, maximum degree is at most $k-2$ and two high degrees alone would give degree sum at most $2(k-2)+3<2k$.

CHECKED. A point on $r$ star anchors incurs total charge at most $\min(4r(r-1),3(s-r))$. Choose two incident pairs from distinct anchors through it, with two endpoint choices each. Their triple fixes $W$ and the cost is at most two. Alternatively the $3-j$ required incident edges from stars need at least $(2-j)_+$ distinct pairs from suppliers avoiding the point. Each such anchor has only three pairs and each pair with this point fixes $W$. The geometric mean summed using $\sum r=3s$ gives $\sum A\le6\sqrt3\,s^{3/2}$. Hence $u\le\sqrt3\,s^{3/2}+25p/3$. Substitute $p\le B/2-s$ in the resulting upper bound on $q$. Convexity on $[0,B/2]$ gives the two endpoints displayed.

CITED in the paper with proof repeated on p. 9. Take the union $S$ of top supports and anchors. Match anchors to outside points that extend them to rows. Take a maximum matching and an equal-size vertex cover $A_0\cup Z$ on the two sides. Keep rows internal to $S$ and those with matched outside points. In a packing replace all extensions outside $S\cup Z$ by their anchors' matched extensions. The new tips are distinct and outside $S\cup Z$, so no contact is created. Conversely discard cover triples leaving $S\cup Z$ and buy each missing anchor in $A_0$. Its matched row required a distinct discarded triple. This preserves $\tau,m$ and cannot raise $q$. At most $5(q-s)+4s$ points remain.

## Limits

ARGUED. The bound only makes a fixed excess finite. At gap six the paper's stronger conclusion uses additional link estimates and external finite results. I did not check those tables. The two prescriptions per group and the order of the three forest optimizations are essential.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. There is no established cliquewise budget of two prescribed overlaps for Wilson defects. A family requiring a third contact at the same cost would invalidate that translation.
- Erdős 719 (2026-12-26) · PROVED reduction for every fixed gap. The unbounded-gap case remains open.
