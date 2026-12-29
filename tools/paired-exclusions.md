---
name: Counting forced coincidences between coupled forbidden lists
does: Compute a sharp extension budget for two Sidon columns constrained by their row sums.
use_when: Every obstruction is an affine form of coefficient sum one, applied in complementary columns.
kind: counting
field: Additive combinatorics
status: proved
checked: CHECKED all three types of forms and the scale separation in the extremizer by hand.
source: https://github.com/lfalive/math-papers/blob/25dc1ff66065e4825174b8f8cdf7b82e1fd06e08/paper/paired-rulers/paper.pdf Theorem 1, pp. 1–3
found: 2026-12-28
---

## Statement

PROVED. Let $R=\{r_1,\ldots,r_d\}$ be distinct nonzero even integers, $N>0$ even, and positive integer columns $u,v$ each having distinct unordered pair sums including doubles. Suppose $u_i+v_i=N+r_i$. At most $d^3+d-C$ integers $0<x<N$ fail to extend both columns by $(x,N-x)$, where $C=\#\{i\le j:r_i+r_j\in R\cup\{0\}\}$. For each $R$ equality is attainable with a suitable $N$.

## Why it works

CHECKED. The forbidden forms are $u_i$, $(u_i+u_j)/2$ for $i<j$, and $u_i+u_j-u_k$ for $i\le j,\ k\notin\{i,j\}$. There are $(d^3+d)/2$. The other column forbids $F(u)-F(r)$ for each form $F$. Exactly $C$ forms vanish on $r$. For $d>0$ put $L=100(1+\max|r_i|), K=10L\,10^d,N=2K,u_i=K+L10^i,v_i=N+r_i-u_i$. Distinct forms differ before perturbation by at least $L/2$ since doubled coefficient differences are integers bounded by six and the highest digit dominates. Perturbations cost at most $3\max|r_i|$ apiece. The same digit argument separates old sums. The margins from 0 and $N$ exceed all shifts and all midpoints are integral.

## Limits

ARGUED. Equality is over choices of the total and old marks. Half-integral forbidden values or unintended coincidences can only reduce the actual budget.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No use seen.
