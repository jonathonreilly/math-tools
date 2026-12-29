---
name: Forcing a unique extremal determinant monomial by suffix sums
does: Prove noncancellation and a uniform ratio bound on an ordered positive cone.
use_when: Elementary symmetric polynomials occur at indices of the form twice the row minus the column.
kind: algebraic
field: Integrable systems
status: proved
checked: Codex checked the lost unit in the suffix estimate and the equality permutation.
source: https://hexagonmath.org/2612.06830v3 §5 Koubek–Mussardo majorization lemma parts a–b
found: 2026-12-26
---

## Statement

PROVED for the paper's coefficients. CHECKED in this form. For odd $n=2m+1\ge3$, write $e_j$ for elementary symmetric polynomials in $n$ variables with $e_0=1$ and $e_j=0$ outside $[0,n]$. Let
$$Q=\det(c_{ij}e_{2i-j})_{1\le i,j<n},\quad c_{ii}=0,\quad c_{2k-1,2k}c_{2k,2k-1}=-1.$$
For constant complex $c_{ij}$, the monomial of exponents $t=(0,1,\ldots,n-1)+(1,0,\ldots,0,-1)$ has coefficient one. Every monomial has the same total degree and each suffix sum at most the corresponding sum of $t$. Thus for $0<x_1\le\cdots\le x_n$,
$$|Q|/\prod_{i<j}(x_i+x_j)\le C x_1/x_n,$$
with $C$ the sum of the absolute coefficients of $Q$.

## Why it works

A surviving permutation has no fixed points. Put $r_i=2i-\pi(i)$. A suffix of length $s$ receives at most $\sum\min(r_i,s)$ by squarefreeness. Compare with the multiset $0,2,3,\ldots,n-2,n$ (just $0,n$ for $n=3$). For $2\le s\le n-2$ sum $(r_i-s)_+$ over $i\ge s$. Writing $k=n-s$, the untruncated sum is at least $\binom{k}{2}$. If this index set is not preserved, gain one by integrality. If it is preserved, the term at $s$ is negative, so truncation gains one. This is the required comparison by equal total degree. The endpoints follow from $r_1=0,r_{n-1}=n$.
CHECKED. Equality throughout fixes the multiset by differences. After deleting the first $k-1$ transposed pairs the least available index value is $2k-2$, forcing row $2k-1$ to take column $2k$. Row $2k$ must take $2k-1$ since the next shortcut would give an unavailable value at most $2k-1$. Selecting the last $r_i$ variables in each factor is then forced. The sign cancels the paired coefficients. Partial summation on $\log x_i$ proves the bound.

## Limits

No uniform control of $C$ in $n$. A nonzero diagonal allows a different leading permutation. This verifies the finite polynomial mechanism only.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Neither the ordered rapidities nor this determinant structure are given by a Wilson transfer slice.
