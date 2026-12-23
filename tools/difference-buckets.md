---
name: Locating sparse changes by translated moment samples
does: Detect and recover changed records at an unknown sparsity scale using one random translate.
use_when: Old and new tables have exact power sums on structured subsets and positions can be included in the data.
kind: computation-to-proof
field: Randomized verification
status: proved
checked: Codex by hand, checked the character sum, first suitable scale and signed Hankel rank
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000158-range-avoidance-ma-oracle/tex/root.tex#L5-L70 (Sampling by translates and sparse recovery. Sets in solution.tex lines 67–69)
found: 2026-12-22
---

## Statement

PROVED ingredients, CHECKED combined test. Two arrays on $\mathbb F_2^h$, $h\ge1$, encode each (position, value) injectively by a positive integer. Use the singleton zero, then for $1\le r\le\lfloor h/2\rfloor$ the first $h$ bits of $(b,bx,bx^2,\ldots)$ for $b\in\mathbb F_{2^r}^{\times}$ and $x\in\mathbb F_{2^r}$, using fixed binary bases, then the whole cube. Translate all sets by the same uniform vector. If the arrays differ, for integer $m\ge1$ some bucket contains between 1 and $12m$ changes with probability at least $1-2h^2/m$. In a bucket with at most $s$ changes, differences of power sums of orders $1,\ldots,4s$ recover them exactly.

## Why it works

CHECKED. Intermediate sizes are $4^r-2^r$ by the first two blocks. Successive sizes grow by at most six. A nontrivial character sums to $2^r(t-1)$ with $t$ roots of a nonzero polynomial of degree $<h$, by first summing over $b\ne0$ using the trace pairing. Parseval gives variance of the change count at most $2h^2$ times its mean. At the first mean at least $m$ apply Chebyshev with deviation the mean. If there is no such scale take the whole set.

CITED — Prony recovery. After subtraction the moments $p_j$ are signed sums of powers of $u\le2s$ distinct positive integers. The largest nonsingular leading Hankel size for $(p_{a+b+1})_{0\le a,b<2s}$ is $u$ (zero allowed), by Vandermonde factorization with nonzero signed nodes on the diagonal. Solve for the monic annihilating recurrence, isolate the integer roots, then solve for signs.

## Limits

The scale exists for the actual difference set. Oversized buckets can alias. No certificate of sparsity follows from a successful fit alone. This is exact arithmetic, with no stability claim. I did not check the recursive oracle encoding.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested for auditing large finite proof tables. A mismatch identifies a record for kernel replay. Equal sampled moments never replace a proof. No direct gap bound.
