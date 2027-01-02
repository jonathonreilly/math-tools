---
name: Counting invariant quartics by splitting projective frames
does: Compute the first three nonconstant invariant dimensions on the projective augmentation module without a character table.
use_when: A permutation representation loses a trivial line and some projective configurations span the ambient space.
kind: counting
field: Invariant theory
status: proved
checked: CHECKED here by counting multiplicity patterns and using the abelianization of the frame stabilizer
source: https://arxiv.org/pdf/2612.36389 §3.2–3.3, Props 3.2–3.3 and Lemma 3.4, pp. 7–9
found: 2026-12-27
---

## Statement

PROVED. Let $q$ be a prime power, $n\ge3$, $G=\mathrm{PSL}_n(\mathbb F_q)$, $X=\mathbb P^{n-1}(\mathbb F_q)$, and $V$ the sum-zero subspace of $\mathbb C[X]$. Write $m_d=\dim(\mathrm{Sym}^d V^*)^G$. Let $C$ count orbits of unordered sets of four distinct points on the projective line under $\mathrm{PGL}_2(\mathbb F_q)$ (zero for $q=2$). Compute it by taking orbits on $\mathbb F_q\setminus\{0,1\}$ under $x\mapsto1-x,1/x$, using cross-ratios. Then
$$m_2=1,\quad m_3=2,\quad m_4=C+\begin{cases}2+\gcd(3,q-1)&n=3,\\4&n\ge4.\end{cases}$$

## Why it works

PROVED. The degree $d$ monomials on the permutation module form a permutation basis indexed by multisets. Subtract the orbit count at $d-1$ to remove the free invariant linear coordinate.

CHECKED. Counts at sizes 1, 2, 3 are 1, 2, 4 (split triples by collinearity). Repetitions at size 4 give $1+1+1+2=5$. Distinct points give $C$ on a line, one orbit for exactly three collinear, a plane frame contribution and one independent orbit if $n\ge4$. Usually rescale a spare basis vector or an isolated point to repair the determinant. In the full plane the frame stabilizer is $S_4$ in PGL. Its image in the cyclic determinant quotient modulo cubes is trivial since its abelianization has order two. Thus every coset contributes separately, giving $\gcd(3,q-1)$. Subtract four.

## Limits

These are vector-space dimensions. Products of lower-degree invariants can consume dimensions, and a resolvent bound needs additional independence and degree conditions. I did not verify that conversion or the exceptional character tables.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen. Counting invariants alone gives no control on their transfer weights.
