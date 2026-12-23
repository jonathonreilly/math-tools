---
name: Factoring a sum along its least-used coordinate
does: Split a sum of products into local factors even when each summand chooses a different partition.
use_when: The changes made by each local alternative have small support and locality depends on the eventual partition.
kind: counting
field: Algebraic complexity
status: proved
checked: Codex checked that the local records form Cartesian products and derived a direct counting bound
source: Note 000075 [Theorem 10.3, pp. 15–17, especially steps 2–4](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000075-pke-from-worst-case-mcsp/pke-from-worst-case-mcsp.pdf)
found: 2026-12-22
---

## Statement

**PROVED** for the binary consistency tensor on a grid. **CHECKED** in this abstract form. Work in a commutative ring. There are $N$ factors, each a sum over options $T\subseteq[Q]$ of size $\le w$, $Q\ge1$. The available options are fixed. For each $q$ there is a partition of the input into $K$ parts. For a fixed factor, $q$, and bit $[q\in T]$, its term is a function only of one specified part (same for all options giving that bit) and a shared record. The record is determined by local messages, each part sending at most $r$ bits padded to length $r$. Then the product of the sums is a sum of at most
$$Q\,(N+1)^{KQ}\,2^{Kr}\sum_{i=0}^{\min(N,\lfloor wN/Q\rfloor)}\binom Ni$$
products of $K$ local functions, each product using just one partition.

## Why it works

For each expanded choice $(T_e)$, choose the first coordinate $q$ minimizing the load $\#\{e:q\in T_e\}$. Record $q$, the set $C$ of factors using it and, for each part $G$ and each coordinate $j$, the count of assigned factors with $j\in T_e$. The sum of all loads is at most $wN$. For fixed $(q,C)$ the assignment of factors to parts is fixed.

**CHECKED.** The column sums of the recorded counts determine the same first minimum for every recombination of local choices. Consequently the set of choices with this record is a Cartesian product. Sum within each part and multiply. Guess all local messages, use their common implied record, and include an equality indicator in each local factor. Exactly one message tuple survives for a fixed input. Counting all records gives the bound. In the paper the messages are the coordinates of a low-rank remainder restricted to each slice. Earlier decomposition methods are CITED there.

## Limits

Recording only the minimum without the other loads may count incompatible choices. The bound need not save anything if $KQ\log(N+1)$, $Kr$, or $wN/Q$ is too large. The formula controls the number of products, not the norms of the factors. The circuit application was not replayed.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, untested.** For a finite expansion across several candidate cuts, assign each term to its sparsest cut. Test the vacuum contribution and one winding term before summing. Drop the route if the local messages require full boundary data or signed cancellations are lost when bounding the separate products. No mesh-uniform trace control follows.
