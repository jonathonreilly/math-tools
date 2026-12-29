---
name: Balanced interval decompositions for extreme amenability
does: Make one group element act trivially on every minimal compact flow using only tests on short sums and bounded unions of intervals.
use_when: An ordered decomposition is available but arbitrary subset sums cannot be controlled.
kind: local-to-global
field: Topological dynamics
status: proved
checked: CHECKED by the reader, the orbit increment, interpolation error and connectivity budget.
source: https://arxiv.org/pdf/2612.40093 Theorem 3.1, pp. 4–9 and Theorems 4.1, 4.3, pp. 9–11
found: 2026-12-26
---

## Statement

**PROVED** In a Hausdorff abelian topological group $G$, let $h\in G$. Suppose for every neighborhood $U$ of zero and integer $R\ge1$ there exist a prime $q$, $N\ge1$, and $h=\sum_{i=1}^Nv_i$ such that

1. Every sum of at most $4q^2R$ signed terms, repetitions allowed, belongs to $U$.
2. $q\sum_{i\in S}v_i\in U$ for every union $S$ of at most $R$ consecutive-index intervals with $\big| |S|-N/q\big|\le R$.

Then $h$ acts identically in every minimal continuous action on a compact Hausdorff space. If true for every $h$, every nonempty compact flow has a fixed point.

## Why it works

**PROVED** Otherwise the fixed set of $h$ is empty by commutation and minimality. Compactness gives finitely many continuous coordinates on the flow whose orbit map $f:G\to\mathbb R^r$ separates translation by $h+U$ uniformly by $>\eta$ and varies by $<\eta/3$ on $U$ for symmetric small $U$. Take $R=r+1$.

Use the chessboard complex of nonattacking rooks with $qR$ rows $(k,l)$, $0\le k<q$, $1\le l\le R$, and $2qR-1$ columns. Barycentric weights in column order cut $(0,1]$ into lengths labeled by $k$. Let $b_k$ be total length, $x_k$ the sum of terms whose $i/N$ gets label $k$, and $F=\sum kx_k$. Interpolate $f(F)$ on a subdivision where each cut moves less than $1/N$ per simplex.

**CHECKED** Each of at most $qR$ intervals changes at most two endpoints, costing at most $2qR(q-1)$ signed terms. Thus interpolation costs $<\eta/3$. Row rotation $T$ gives $F(Tz)-F(z)=h-qx_{q-1}$. **CITED** Chessboard connectivity $qR-2\ge R(q-1)-1$ and the prime cyclic coincidence theorem (2.3–2.5) make the continuous pair of $b_0$ and interpolant constant along some orbit. All lengths are $1/q$, so rounding costs at most $R$ indices per color. Condition 2 now forces a separation $>\eta$, contradicting the two interpolation errors.

## Limits

Primality enters the coincidence input, which I did not reprove. Arbitrarily fine small summands alone do not control the wraparound term. There is no mixing rate.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No use seen for a gap. Compact abelian symmetries can have characters, and the argument needs commutation.
- **ARGUED** Glasner–Pestov problem for minimally almost periodic abelian groups (2026-12-26) — try constructing the second condition beyond bounded exponent. In the paper's vector-space case a convex combination of small vectors becomes a polygonal path, and $2/q$ smaller than every segment duration limits each short interval to two slopes. Open for the general criterion's applicability.
