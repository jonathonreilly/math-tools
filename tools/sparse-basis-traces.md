---
name: Counting supports with a common basis and two sparse pivots
does: Bounds the number of small support traces across all fields from a principal rank condition.
use_when: A low-rank completion may hide cancellations outside the recorded rows and columns.
kind: counting
field: Random graphs and minrank
status: proved
checked: CHECKED by Codex by rank factorization, independent pivot accounting and minimum-trace evaluation.
source: https://hexagonmath.org/2612.08210v1, Sections Finding representatives and Counting supports over all fields, lemmas Uniform inclusion through Counting traces
found: 2026-12-26
---

## Statement

PROVED. On $m\ge1$ labels in $[n]$ consider unit-diagonal matrices $B$ of rank $r$ over arbitrary fields, with $\rho=m/r\ge k\ge2$ and $\mathrm{rank}(B[S,S])\ge |S|/\rho$ for every $S$. Count $w$ unordered off-diagonal pairs occupied in either orientation and put $b=\lfloor2w/k\rfloor$. There is a common row and column basis $I$ of degree sum at most $b$ in the occupied graph. Further row and column bases $J,K$ exist with a total $O(b/k)$ nonzeros in $P=B[J,I], Q=B[I,K], R=B[J,K]$.

Fix these lists, occupied pairs touching $I$ and the three block supports. For any test set $T$ of unordered pairs and $h\ge0$, the number of distinct intersections of occupied sets with $T$ of size at most $h$ is at most $[C(1+h/b)^2]^b n^{Cb/k}$ for an absolute $C$, including variation of field.

## Why it works

CITED Edmonds’ intersection polytope gives common bases with marginals $1/\rho$ since both rank functions dominate the uniform vector and its sum is $r$. Choose $I$ by averaging. Every outside column meets it by the diagonal. Thus $r\le b$, $m\le2b$, $w\le kb$. Two fresh independent draws give expected total at most $2(r+b)/\rho+(m+2w)/\rho^2$.

CHECKED. In a rank factorization the square basis factors cancel in $B[i,I]P^{-1}RQ^{-1}B[I,j]=B_{ij}$. Clear determinants and give even overlapping block entries separate variables. The numerator has degree at most two in the $s\le2b$ exterior variables and is multiaffine in $t=O(b/k)$ auxiliary variables. For each trace multiply one witnessed nonzero orientation per pair. All subset sums differ over the integers (CITED Nelson’s trick). A smallest remaining trace in a putative equality kills all other terms at its own witness, even in characteristic two. With $\ell=\min(\lfloor h\rfloor,|T|)$ there are at most $\binom{s+2\ell}{s}(\ell+1)^t$ monomials, each coefficient needing polynomially many bits by factorial expansion. Take binary logs and absorb polynomial factors using $b/k\ge1/2$.

## Limits

The bound is per fixed record. Ignoring the cost of choosing that record or inferring the entire support from incident zeros alone would be wrong. I did not verify the subsequent probabilistic thresholds.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use for full Wilson weights. Exact occupied pairs do not measure small singular values.
- Graph minrank versus clique covers (2026-12-26) — ARGUED test whether an improved trace count survives the cost of specifying the sparse pivots in the denser regime. Open.
