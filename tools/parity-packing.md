---
name: Dyadic parity packing
does: Encode a packing with logarithmically many scales as a sparse integer flow with one relative rounding loss.
use_when: A dynamic integer program cannot afford one variable per bin pattern or one error per merge.
kind: construction
field: Online scheduling
status: proved
checked: CHECKED by Codex — rederived the carry, rounding and intact-tree arguments by hand.
source: https://hexagonmath.org/2612.05705v1 — §3, A sharper distance bound by pairing jobs, rules 1–3 and tree repair
found: 2026-12-22
---

## Statement

PROVED (bin part of the distance lemma). Take integer $a\ge2$, levels $l,\ldots,h$, unit $d_j=2^j/a$. Each job in $[2^j,2^{j+1})$ is a multiple of $d_j$. Bins have capacities in $[2^l,2^{h+1})$. Exact feasibility implies feasibility of the integer system below, which implies a packing within $(1+1/a)(1+2/a)$ times each capacity. There are at most $15a$ balance rows per level and each column has absolute sum at most four.

Supply one exact token per job and one bin token per capacity rounded up in its own unit (retain level). Balance consumption minus production against supply, with nonnegative integer rule counts.

1. Merge two exact tokens of level $j<h$ with coefficients of like parity into their exact sum at $j+1$.
2. Combine at most two exact tokens at $j$ and at most one partial sum from $j-1$, at least one input. Output a partial sum rounded up in $d_j$, at most $9\cdot2^j$.
3. Consume a bin alone or with a partial sum of any level at most $(1+2/a)$ times its label.

## Why it works

CHECKED. Exhaust merges inside each original bin. At most two tokens survive per level. Running up the levels, the residual work through $j$ is below $8\cdot2^j$ and the discarded precision below $2d_j$ by geometric summation. The top occupied level certifies work at least $2^j$. Conversely the rules are acyclic, so integral counts build disjoint trees ending in bins. If counts change, mark just the deleted occurrences, keep whole unmarked trees on matched bins and subtract them before decoding the rest. Each deleted occurrence spoils at most one such tree.

## Limits

A grid and capacity slack are essential. The paper splits very large bins first, paying another factor $1+1/a$. The distance bound also needs integer sensitivity, unchecked here.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use seen. Signed representation amplitudes need cancellation and do not supply nonnegative job counts.
