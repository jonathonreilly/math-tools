---
name: Varying a left order inside a subgroup
does: Creates a continuum of left orders using a planar translation quotient while fixing every comparison outside a subgroup.
use_when: A subgroup absorbs positive outsiders on both sides and its degree-zero elements admit two independent additive measurements.
kind: construction
field: Braid groups and ordered groups
status: proved
checked: Codex supplied explicit affine generators and checked the mixed products and parameter separation.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dehornoy-ordering.html §7, DT 2.16, with §6 for the input order
found: 2026-12-28
---

## Statement

**PROVED** in the paper for $B_n,\ n\ge3$. **CHECKED** general construction. Let $G$ have positive cone $P$ of a left order, $S\le G$, $U=P\setminus S$, and assume $SU,US\subset U$. Suppose $d:S\to\mathbb Z$ is a homomorphism and $h:\ker d\to\mathbb Z^2$ a homomorphism of rank two. For each real $t$, keep $U$ positive. Within $S$ compare to the identity first by $d$, then, at degree zero, by $x+ty$ for $(x,y)=h(s)$, and break zero ties by $P$. This gives pairwise distinct left orders, agreeing on all comparisons $a,b$ with $a^{-1}b\notin S$.

## Why it works

**CHECKED** the inner rule is closed under multiplication by successive restriction to kernels. Mixed products stay in $U$, and $u v\in S$ for $u,v\in U$ would put $v^{-1}= (u v)^{-1}u$ in $U$, impossible. Each nonidentity element has exactly one positive orientation. A rational strictly between two parameters gives a separating integer vector, some multiple of which lies in the image.

In $B_n$, let $S$ use the last two generators. A positive word outside $S$ has a lowest index below both, occurring with only positive sign. Multiplication by $S$ cannot change this witness. **CITED** §7 identifies $S$ with $B_3$. For its two generators take $z\mapsto Mz$ and $z\mapsto Mz+e_1$ with $M=\left(\begin{smallmatrix}0&-1\\1&1\end{smallmatrix}\right)$. The braid relation follows from $M^2+I=M$. Exponent sum is $d$. The second generator times the inverse of the first translates by $e_1$, and conjugating gives $e_2$.

## Limits

No normality of $S$ or conjugation invariance of the inner order is needed. Rank one need not separate slopes. I did not independently verify the handle reduction used to construct the initial Dehornoy order.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, no use seen.** Changing an order leaves the size and sign of physical transfer amplitudes uncontrolled.
