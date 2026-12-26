---
name: From one negative direction to a coordinate matching
does: Convert near half-rank of a signed matrix into an almost perfect matching with an explicit Frobenius error.
use_when: A normalized symmetric matrix has diagonal one, nonpositive off-diagonal entries and very little negative inertia.
kind: rigidity
field: Spectral graph theory
status: proved
checked: Codex rederived the spectral-support argument and checked both exceptional-row counts.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-counterexample-to-the-Colin-de-Verdiere-chromatic-conjecture-September-23-2026/paper.pdf §3, spectral support and extraction of coordinate pairs, matrix-rank.tex
found: 2026-12-26
---

## Statement

PROVED. Let $v_j\to\infty$, and $B_j$ be real symmetric entrywise nonnegative, zero diagonal, order $d_j\le v_j$, uniformly bounded in operator norm. If $I-B_j$ has at most one negative eigenvalue, $\operatorname{rank}(I-B_j)\le v_j/2+1$ and $\liminf d_j/v_j\ge1-\delta$, then
$$\limsup \|B_j^2-I\|_F^2/v_j\le2\delta.$$
For any such nonnegative symmetric zero-diagonal $B$ of order $d\le v$ with $\|B^2-I\|_F^2\le\epsilon v$, $0<\epsilon\le8^{-4}$, set $\tau=\epsilon^{1/4}$. A matching matrix $W$ (one at both orientations of each pair and zero elsewhere) omits at most $5\tau^2 v$ coordinates, satisfies $\|B-W\|_F^2\le8\tau^2v$ and pairs only entries within $\tau$ of one.

## Why it works

PROVED. Normalize eigenvalue measures by $v_j$. A subsequential limit of mass $\theta$ has no support above 1 by inertia. Odd traces are nonnegative by entries, so any mass below $-1$ would contradict a sufficiently high odd moment. The first moment is zero. The atom $r$ at 1 has mass at least $\theta-1/2$. Off 1 integrate $(1-x^2)^2\le2(1+x)$, giving at most $2(\theta-2r)\le2\delta$.

CHECKED. Put $d_i=\sum_j B_{ij}^2$ and $r_i=d_i^2-\sum_jB_{ij}^4$. Diagonal and off-diagonal errors give $\sum(d_i-1)^2,\sum r_i\le\epsilon v$ separately, the latter by nonnegativity. Except on $2\tau^2 v$ rows, $|d_i-1|\le\tau$ and $r_i\le\tau^2$. Their largest square is at least $d_i-r_i/d_i\ge6/7$, with tail at most $8\tau^2/7$. Its square root differs from one by at most $\tau$. Good-to-good maxima thus pair mutually.

## Limits

CHECKED. A set of $s$ rows has mass at most $s+\sqrt{s\epsilon v}$. Good rows lost to bad maxima number at most $(7/6)(2+\sqrt2\tau)\tau^2v$. Including the bad rows gives the stated five. The omitted mass plus retained errors costs at most $(5+\sqrt5\tau+15/7)\tau^2v<8\tau^2v$. Dropping entrywise nonnegativity can hide cancellations. Uniform boundedness must precede the limit. I did not verify the subsequent positive-index gain in full.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Transfer positivity is different from entrywise nonpositivity off the diagonal of a low-rank complement. A diagonal matrix with many tiny but nonzero eigenvalues defeats the rank premise.
- Minimum rank of sign patterns (2026-12-26) · ARGUED. Test whether a sparse support forbids the necessary large matching before trying a second normalization.
