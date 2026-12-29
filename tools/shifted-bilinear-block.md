---
name: Low-rank binary blocks with exact rectangle costs
does: Price constant subrectangles of a dependent random matrix by a single random rank distribution.
use_when: A random coloring must retain low rank in every cross block and a forbidden configuration repeats vertices in parts.
kind: construction
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex on the four-corner cancellation, conditional count and the small-exponent bound.
source: https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/blocks.pdf §3, Lemmas 4–6, pp. 3–5
found: 2026-12-28
---

## Statement

PROVED. For $b\ge1$ sample independent uniform $x_i,y_j\in\mathbb F_2^b$ and independent fair bits $r_i,c_j$. Set $A_{ij}=x_i\cdot y_j+r_i+c_j$ over $\mathbb F_2$. Its rank is at most $b+2$. On specified $s$ rows and $t$ columns, $1\le s\le t$, the probability of a constant prescribed color is
\[
 2^{-(s+t-1)}\mathbb E\,2^{-(t-1)\operatorname{rank} X}
 \le 2^{-(s+t-1)-(s-1)\min(t-1,b)/40},
\]
where $X$ has $s-1$ independent uniform rows of length $b$.

## Why it works

CHECKED adding the corners indexed by each $(i,j),(1,j),(i,1),(1,1)$ kills the shifts. The result is $(x_i-x_1)\cdot(y_j-y_1)$. Conditioning on the first vectors leaves independent uniform differences. All column differences must annihilate the span of the row differences. Once they do, the first row and column suffice and exactly two shift assignments work.
 
Set $u=s-1,v=t-1,H=\min(u,b),W=u\min(v,b)$. At rank at least $H/4$ the integrand is at most $2^{-W/4}$. At smaller rank count dimension $\lfloor H/4\rfloor$ subspaces and force every row inside, costing at most $4\cdot2^{-9bu/16}$. For $W\ge16$ the sum is at most $2^{-W/40}$. For $1\le W<16$ a single pair must be orthogonal, costing at most $3/4$.

## Limits

Use fresh labels for every unordered pair of parts. Sharing labels changes the dependency graph. When $s=1$ the rank contributes nothing. I did not audit the count of distinct representations.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct application. Binary shifts do not encode noncommuting link integration.
- Diagonal Ramsey growth, Erdős 1029 (2026-12-28) — PROVED the construction controls repeated-part events near the classical leading constant. It gives no divergent factor.
