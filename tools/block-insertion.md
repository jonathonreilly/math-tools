---
name: Independent conjugate choices by block insertion
does: Turn products in a nonabelian group into an additive covering problem inside an abelian normal subgroup.
use_when: Disjoint words close in the quotient and their prefixes act differently on the kernel.
kind: algebraic
field: Additive combinatorics
status: proved
checked: Codex checked the order of conjugation, independent placement and prime threshold.
source: https://arxiv.org/pdf/2612.37532v2 p. 8, Lemma 2.10 and p. 13, Corollary 4.3
found: 2026-12-31
---

## Statement

PROVED. Let $N$ be abelian normal in a finite group $G$, written additively inside $N$. Take disjoint nonempty ordered blocks $Z,W_1,\ldots,W_l$ of positions in a sequence, with products $u,w_1,\dots,w_l\in N$. Write $P(V)$ for products of proper prefixes including the empty prefix. Let $A_j$ be the distinct automorphisms of $N$ induced by $ba^{-1}$ for $b\in P(W_j),a\in P(Z)$, with $v^g=g^{-1}vg$. Products obtainable by reordering $Z$ together with any chosen subset of whole blocks contain
$$u+\sum_j\big(\{0\}\cup\{\alpha(w_j):\alpha\in A_j\}\big).$$
If $|N|=q$ prime, all $w_j\ne0$ and $\sum_j|A_j|\ge q-1$, the products cover $N$.

## Why it works

CHECKED. Rotate a prefix $b$ of $W_j$ to its end to get $b^{-1}w_j b$. Insert after prefix $a$ of the original $Z$. Moving the contribution all the way left gives $a b^{-1}w_j b a^{-1}$. Other inserted terms affect no such conjugation since conjugated products lie in $N$ and commute. For prime order, evaluation at any nonzero element distinguishes automorphisms. CITED Cauchy–Davenport gives size at least $\min(q,1+\sum_j|A_j|)$.

## Limits

Count each induced action only once. With composite kernel even many choices may stay in a proper subgroup. The inverse classification and full Davenport induction were not independently verified.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, failed for the center of SU(2). Every conjugation is trivial there.
- Short product-one subsequences in split metacyclic groups (2026-12-31). PROVED application when the complement acts faithfully on a prime-order subgroup. ARGUED next test for the remaining Babu–Bera–Ghosh–Sury question is whether the resulting orbit sums are trapped in a proper subgroup when faithfulness occurs only jointly.
