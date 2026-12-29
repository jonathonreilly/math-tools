---
name: Rotating subholes in strength-three designs
does: Inflate a transversal design while covering mixed triples exactly once by switching the partition of a common hole.
use_when: One can cover two hole points only within matched subholes, and the base has resolvable strength-two blocks.
kind: construction
field: Combinatorial designs
status: proved
checked: CHECKED by the reader, the three projection cases and the inner construction.
source: https://arxiv.org/pdf/2612.40199 §3, Lemma 3.2 and Construction 3.3, pp. 4–7 and Theorem 4.2, p. 8
found: 2026-12-26
---

## Statement

**PROVED** A $TD(t,k,n)$ has $k$ groups of size $n$, blocks selecting one point per group, and every transversal $t$-tuple covered once. A parallel class partitions the points. Write $w=df$ with all sizes positive and $k\ge3$. Assume

- a $TD(3,k,g)$ containing a $TD(2,k,g)$ on the same points with $d$ block-disjoint parallel classes,
- a $TD(2,k,d)$ resolvable into $d$ parallel classes,
- a $TD(3,k,m)$ and two local designs with $m$ ordinary and $w$ hole points per group. Both cover every triple with at most one hole point once. The starred one covers no others. The plus one also covers once precisely triples with two hole points in a common one of $d$ subholes of size $f$ per group.

Then there is a design on $mg+w$ per group covering once all transversal triples except those wholly in the hole, and none of those. A $TD(3,k,w)$ fills it.

## Why it works

**CHECKED** Inflate ordinary points by $m$. Use the complete local design outside the strength-two subset and the starred one inside it except on its selected parallel classes. On class $j$ use plus designs. Label hole points by points of the resolvable order-$d$ design times $[f]$. Its $j$th parallel class partitions the hole into subholes by its blocks. A pair of hole labels chooses a unique class $j$, and the ordinary point then chooses one base block in that class. With one hole point the ordinary pair chooses the base block by strength two. With none the ordinary triple does so by strength three.

**PROVED** To make the plus input when $m=qx$, take a $TD(3,k,x)$ with $d$ disjoint strength-two subdesigns each containing a parallel class. Inflate by $q$. Assign subhole $j$ only to subdesign $j$, using a starred design with $f$ hole points except on that parallel class, where an ordinary incomplete design (omit only all-hole triples) goes. Elsewhere use complete order $q$.

## Limits

One needs the two types of local incomplete design. Reusing a single subhole partition would miss cross-subhole pairs. I did not verify every cited small-order existence theorem.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No use seen for the pressure. Strength three controls neither arbitrary loop products nor a spatial mixing rate.
- **ARGUED** Spectrum of orthogonal arrays of strength three on five columns (2026-12-26) — seek smaller compatible local ingredients to reduce the large-order threshold. A repeated ordinary triple in a projected seed kills a candidate.
