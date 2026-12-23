---
name: Ordered wildcard boxes for subcube sums
does: Precompute a shared family of partial sums for all queries with a fixed number of free coordinates.
use_when: Queries are unknown in advance and mostly use the same high-order leaves.
kind: counting
field: Data structures
status: proved
checked: Codex checked uniqueness, recursion closure and the endpoint cases t = 0 and t = m.
source: https://arxiv.org/html/2610.06783v1 §4.2–4.3, Lemmas 27–29
found: 2026-12-22
---

## Statement

**CHECKED** arbitrary-alphabet form of the **PROVED** construction. Give every length-$L$ word over $\{0,1,\ldots,q\}$, $q\ge1$, a value in a commutative monoid accessible on demand. Queries fix nonzero symbols outside $m$ free positions ($0\le m\le L$) and ask for a sum over all completions. For integer $0\le t\le m$, precompute
\[
 \sum_{f=0}^{m-t}(f+1)\binom Lf q^{L-f}
\]
box values. Each query needs $\sum_{d<t}\binom md q^d$ individual values and exactly $\binom mt q^t$ box values.

## Why it works

A box has $f$ distinguished positions. In increasing order they consist of some stars (all symbols allowed, including zero), then zeros. Others are fixed nonzero. This gives the count. Expand the **highest** star into its $q+1$ possibilities. Every child remains legal. Evaluate with fewer stars first.

For a completion having fewer than $t$ nonzeros on free positions, read it individually. Otherwise scan just the free positions from high to low to the $t$-th nonzero, freeze the scanned values, star all remaining free positions. For $t=0$ scan nothing. The chosen $t$ positions and letters determine all intervening zeros, giving exactly the stated number of boxes. Inside a box the same scan always stops at the same place, so there is no overlap within the query.

## Limits

Costs include leaf access and indexing. The paper uses fixed $q=9$ and a trie with $O(L)$ time and space per box. Allowing zeros in the specified query letters would change the shared family. A star excluding zero would break the partition.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, no direct use seen.** Free labels in truncated representation sums may be tabulated, but the unrestricted label set and truncation error remain. Test for a uniform bound on the omitted trace first.
