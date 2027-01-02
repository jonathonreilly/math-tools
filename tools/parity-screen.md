---
name: Sparse parity screening with a bound on column loads
does: Reduce an exact zero-error test to low-order inclusion–exclusion by a deterministic choice of sparse parity checks.
use_when: One can count marked errors in surviving records but cannot afford all subsets of bad positions.
kind: counting
field: Exact algorithms
status: proved
checked: CHECKED by Codex by recomputing the two expectations and the integer cutoff.
source: https://arxiv.org/pdf/2612.36006v1 §3.1, pp. 6–7
found: 2026-12-26
---

## Statement

PROVED. Consider a finite multiset of binary words of length $m$, $1\le k\le m$. Let $C=\sum_z\binom{|z|}k\le2^H$ for an integer $H\ge0$, using Hamming weight. There are $\ell=3(H+2)$ parity tests of weight at most $\lceil m/k\rceil$ each such that every word passing all tests (parity zero) has weight below $k$. Each column is used at most $1+\log_2 m+\ell\log_2(1+2/k)$ times. On passing words use $\sum_{j<k}(-1)^j\binom{|z|}j$ for the exact zero indicator. Zero words always pass.

## Why it works

CHECKED. At step $t$ minimize the new value of
$$ (4/3)^t C_t/2^H+\sum_i2^{d_i}/(m(1+2/k)^t) $$
where $C_t$ counts marks among survivors and $d_i$ counts uses. A trial chooses $\lceil m/k\rceil$ independent uniform positions with independent fair coefficients, adding repeats mod two. A word of weight at least $k$ is hit with probability at least $1-e^{-1}$, then parity is fair. Expected marked mass falls by a factor at most $3/4$. Any column is used with probability at most $2/k$. The potential stays at most two. Since $(4/3)^3>2$, the final marked mass is below one and integral. The column term gives the load bound.

## Limits

ARGUED. Choosing a row can cost $(2m)^{\lceil m/k\rceil}$ evaluations of the surviving marked count. The count oracle is a real requirement for efficiency. No general fast implementation is asserted. I did not check the paper's circuit for that oracle.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct use. This screens a finite list of Boolean violations. Exact zero tests on center parity alone miss neutral excitations.
