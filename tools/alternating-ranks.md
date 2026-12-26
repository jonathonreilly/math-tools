---
name: Alternating ranks with a prescribed start
does: Build a path using the extremes of an interval and consuming a consecutive band of large differences.
use_when: One must reserve the middle labels for recursion and control the joining edge exactly.
kind: construction
field: Graceful graph labelling
status: proved
checked: Codex checked the concatenation parity, balanced case and exceptional split.
source: https://hexagonmath.org/2612.08226v1 §2, alternating rank sequence lemma and concatenation
found: 2026-12-26
---

## Statement

PROVED. For integers $n\ge1$, $0\le2d<n$, there is a zero-indexed word $r_0=d,\ldots,r_{n-1}$ whose even and odd positions separately permute the initial intervals starting at zero of sizes $\lceil n/2\rceil,\lfloor n/2\rfloor$, with adjacent sums $0,\ldots,n-2$ once each, iff $d=0$ or $n\ne4d+1$. For $U-L+1\ge n$ read even ranks as $L+r_i$ and odd ranks as $U-r_i$. The differences run from $U-L-n+2$ to $U-L$.

## Why it works

CHECKED. The endpoint is $e-d$, $e=\lfloor(n-1)/2\rfloor$, by summing all edges. This forbids $n=4d+1$ for positive $d$. Concatenate two words starting at $d$ by shifting each appended row by the previous count in the corresponding global parity. For first length $m$ the bridge sum is $\lfloor(m-1)/2\rfloor-d+\lfloor m/2\rfloor+d=m-1$, and later sums shift by $m$.

PROVED. For zero start use $\lfloor i/2\rfloor$. Complement both rows if $2d>e$ to reduce the start to $e-d$. For $2d=e>0$ use $n=4d+2$ and emit $d$, the pairs $(i,i)$ for $d+1\le i\le2d$, zero, then $(i,i+1)$ for $0\le i<d$. Otherwise split at $2d+2$, except for $n=6d+3$ when lengths $2d+4,4d-1$ both avoid the obstruction. Recurse on both parts.

## Limits

ARGUED. The exclusion concerns alternating rows only. General prescribed endpoints use more cases and finite seeds. I did not replay the paper’s formal project or its finite certificates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use.
- Graceful tree conjecture (2026-12-26) — untested for gluing path branches. Check whether all incident branches can reserve disjoint difference bands with a common root label.
