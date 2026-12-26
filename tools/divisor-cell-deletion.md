---
name: Divisor cells with prime-deletion bounds
does: Turn a three-prime support constraint into a two-coordinate search with rigorous rejection of whole cells.
use_when: Continuous feasibility persists along a curved strip but the remaining two integers have a fixed shifted product.
kind: computation-to-proof
field: Elementary number theory
status: proved
checked: Codex by hand, shift, sign, congruences and direction of the pruning estimate
source: https://arxiv.org/pdf/2612.40701v1, Lemma 2.2, §8 and §9, pp. 17–18
found: 2026-12-26
---

## Statement

PROVED for the paper's prefix. CHECKED algebraic form. Let P be a squarefree prefix, B=2φ(P), d=B−P>0, and fix gap g>0. Seek primes X<Y<Z above that prefix with
$$PXYZ-B(X-1)(Y-1)(Z-1)=g.$$
Put (a,b,c)=d(X,Y,Z)−(B,B,B), M=BP, C=M(2B−d)−gd². Restrict to a>0 and Ma+C>0. For each a put K=Ma²+Ca+M². Take positive divisor pairs ΔQ=K with Δ> a²−M, Δ<Q and Δ,Q both congruent to −M modulo a. Recover b=(Δ+M)/a, c=(Q+M)/a. Test all three shifted coordinates for residue −B modulo d, then undo the shift and check order, prefix and primality.

For a cell enclosing such supports R=PXYZ, suppose N=∏p^{a_p} is primitive non-deficient (σ(N)≥2N, every proper divisor deficient) and p^{a_p+1}≥2R throughout its support. Given positive lower and upper endpoints R₋,R₊ and 1<p₋≤p≤p₊ per coordinate, take e_p least integer ≥0 with p₊^e_p≥2R₋. Set U_p=min(1/2,R₊/p₋^e_p). Reject the whole cell if for any j,
$$\sum_p U_p+(p_{j,+}-1)U_{p_j}\le g.$$

## Why it works

CHECKED. Expansion gives abc−M(a+b+c)=C. Thus (ab−M)c=M(a+b)+C>0 and (ab−M)(ac−M)=K. Ordering and integrality give the divisor conditions in both directions. For τ_p=R/p^{a_p+1}, deleting one p_j multiplies its omitted fraction by p_j. Bounding the product of remaining factors 1−x below by 1−Σx and using σ(N/p_j)/(N/p_j)<2 forces Στ_p+(p_j−1)τ_{p_j}>R−2φ(R)=g. The exponent lower bound gives τ_p≤U_p.

## Limits

The prefix reduction and coverage of the cells are extra obligations. No search or external Lean proof was replayed. The article's §9 residual computation is outside its kernel coverage. The stated restrictions on a and C avoid nonpositive factor branches.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. There is no corresponding arithmetic support equation for the Wilson trace. Untested.
- Zelinsky's conjecture beyond eight primes (2026-12-26). ARGUED. Test first whether prefixes leave bounded ranges of positive a. An unbounded first tail variable prevents this finite search as stated.
