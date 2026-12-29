---
name: Coverage cuts indexed by partial disjoint packings
does: Convert a lower bound on covered vertices to valid inequalities during and after a search for maximal disjoint balls.
use_when: Global pair-overlap subtraction double counts, but an internal packing can be exposed incrementally.
kind: computation-to-proof
field: Covering codes
status: proved
checked: CHECKED (Codex) by direct intersection counting, the maximality implication and the blockwise dual bound. No production records replayed.
source: https://github.com/stjordanis/miplib2017-and-combinatorics-certified-papers/blob/455b57be30d733e8ee03d60bc3dc00bd4be6e583/miplib2017/24641576_supportcase30/files/supportcase30_v1_1.pdf pp. 4–7, Props. 1 and Lemmas 1–3, pp. 11, 13, Prop. 2 and Thm 1
found: 2026-12-28
---

## Statement

PROVED. Let $A\subseteq\{0,1\}^m$, $|A|=s$, have union of closed Hamming radius-one balls of size at least $L$. For any $X\subseteq A$ with mutual distances at least three put $d_X(v)=|\{x\in X:d(v,x)\le2\}|$ for $v\notin X$. Write $b=\lfloor((m+1)s-L)/2\rfloor$. Then
$$\sum_{v\in A\setminus X}d_X(v)\le b,\qquad |\{v\in A\setminus X:d_X(v)=0\}|\ge s-b-|X|.$$
Every inclusion-maximal such $X$ in $A$ has size at least $s-b$ and every free zero-degree position must then be absent from $A$.

## Why it works

CHECKED. The balls at $X$ are disjoint. A satellite ball intersects each close packing ball in exactly two vertices, the centers at distance one or the two intermediate words at distance two. Subtract only these disjoint losses per satellite and upper bound the rest by addition. For a maximal packing all satellites pay at least one. Extend any partial packing to a maximal one inside $A$ for the second inequality.

PROVED application. Split a radius-one cover of the $(m+2)$-cube by the first two bits into $A,B,C,D$ in binary order. Then $L=2^m-|B|-|C|$ works since only the two adjacent blocks can fill holes. For $m=8$ and sizes $(24,30,30,30)$ this gives $L=196,b=10$, maximal size at least 14. Test partial packings before extending them. At every surviving candidate for maximality also test with zero-degree positions forbidden. For rows $Mx\ge r$ and $y\ge0$ an exact rejection is $y^\top r$ strictly above the fixed contribution plus each block’s sum of the largest remaining quota of entries of $M^\top y$.

## Limits

CHECKED. The maximal rule cannot prune descendants of partial packings. The dual bound uses independent exact block sizes and box constraints. Coverage of all canonical chains is a separate premise. Neither a floating-point objective nor equal aggregate generation counts establish it.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct application. No hard Hamming separation or exact block quotas in a transfer integral.
- Covering codes (2026-12-28) — ARGUED use for lower bounds with imbalanced prefixes. A budget larger than the block renders the maximal size bound vacuous.
