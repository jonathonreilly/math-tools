---
name: Encoding a staircase of degrees in rational shifts
does: Uses only linearly many prime coordinates in the bit length to separate all but one grid by the number of large relative denominators.
use_when: Relative shifts determine whether a pair contributes many or few distinct values and different partners must have disjoint spectra.
kind: construction
field: Discrete geometry
status: proved
checked: CHECKED by Codex — first-differing-bit rule, distance denominators and degree sequence
source: https://github.com/Javilop/erdos-653-shifted-grids/blob/b4ae8615c5c56c3b163c68c46d69aeb0a3565444/paper.pdf §2 pp. 4–5, using Lemma 1 p. 2
found: 2026-12-26
---

## Statement

PROVED for the paper’s parameters. CHECKED extension of the denominator construction. Let $L$ be a sufficiently large integer, $S=\log\log L$, $\gamma=\log 2$, $m\ge1$ an integer with $m^2\log S=o(S)$ as $L\to\infty$, $h=m+1,t=2^m$. For $2t$ translates of $\{0,\ldots,L-1\}^2$ indexed $A_i,B_i$ ($0\le i<t$) there are rational translations with common squarefree denominator $Q\le e^{100S}$. For any two grids all squared cross-distances have reduced denominator $q_{uv}^2$ with $q_{uv}>1$ and distinct $q_{uv}$ as $v\ne u$ varies for fixed $u$. The pairs $B_i,B_j$ ($i\ne j$) and $A_i,B_k$ with $i\ge k$ satisfy $\log q_{uv}\ge\gamma S+\gamma S/(9h)$, other distinct pairs $\log q_{uv}\le\gamma S-\gamma S/(9h)$. The paper uses a particular slower growth of $m$.

## Why it works

Give each column weight $w$ and a distinct prime in $[e^w,2e^w]$. For each of $m$ bits of weight $U=\gamma S/(4m)$ use a shared code for the preceding prefix on $A_i$ if its bit is 0 and $B_k$ if its bit is 1. Fill other entries uniquely. Cross agreement occurs precisely once for $i<k$. In $16m$ blocks of 64 one-hot columns put zero on A and a code on B with fewer than $4m$ equal letters per pair, possible since $t^2 2^{16m}64^{-4m}<1$. Weight each column $(3\gamma S/4+U/2)/(16m)$. Add $h$ name bits of weight $10\log S$. The prime number theorem supplies all columns.

CHECKED. Use the symbol times $(1,1)/p$ in each column and sum modulo one. For the product $q$ of differing primes, reduction of the scaled squared distance at each of them gives twice a nonzero square, a unit at odd primes. The name primes recover the partner. Logarithms differ from the main weights by $O(m\log S)$, negligible compared with $S/m$. The cross weight is $\gamma S\pm U/2$, and B-B exceeds $9\gamma S/8$. Large-pair degrees $i+1$ and $2t-1-k$ have only one tie.

## Limits

The deterministic vector proves the denominator assertion only. To apply the paper's norm concentration, choose independent vectors per column uniformly with both coordinates and norm nonzero modulo its prime. This gives atom bounds by CRT. I did not check the full sieve and smoothing constants for the reported rate.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The argument uses exact denominators that are destroyed by continuous gauge averaging.
- Erdős 653 (2026-12-26) · PROVED use. Separate bands before perturbing scores within one band. ARGUED. Any proposal to remove the final tie using only simple-graph degrees fails since degrees zero and full cannot coexist.
