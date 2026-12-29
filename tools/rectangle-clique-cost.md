---
name: Rectangle cost of lifting representative cliques
does: Force a large block cover by comparing clique frequencies on representatives with the volume of admissible products.
use_when: Each large fragment of a part contains a fixed-color clique and cross edges admit short rectangle descriptions.
kind: bound
field: Ramsey theory
status: proved
checked: CHECKED by Codex by counting shrunken factors and converting row types to rank.
source: https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/blocks.pdf §2, proof of Theorem 1, pp. 2–3
found: 2026-12-28
---

## Statement

PROVED in the lower-bound argument. Suppose a graph colored in two colors has no color-$C$ clique of size $k$. Sample $t\ge2$ distinct parts by any law, then one independent uniform representative from each finite nonempty $W_i$ in those parts. Assume every $U\subseteq W_i$ of relative size at least $2^{-r/4}$ contains a color-$C$ clique of order $\ell$, $t\ell/2\ge k$. Suppose each cross matrix admits a cover by at most $2^B$ monochromatic rectangles. If the probability of a color-$C$ clique of representatives is at least $2^{-Dt^2}$, then
\[
 2^{-Dt^2}\le 2^{B\binom t2-rt/8}.
\]

## Why it works

For a fixed tuple of parts, choose one color-$C$ rectangle per pair. The tuples simultaneously meeting these choices form a Cartesian product after intersecting all restrictions in each coordinate. CHECKED if at least half the factors are large, their internal cliques combine to size at least $k$. Thus every nonempty product has more than half its factors small. Union bound over the rectangle choices and average. A binary rank-$d$ block over any field has at most $2^d$ row types by restriction to independent columns, hence a cover of size at most $2^{d+1}$.

## Limits

The source takes $\ell=\lfloor r/8\rfloor$, $t=2\lceil k/\ell\rceil$ for large $r$, $2^r$ vertices per part and exponentially many parts. It first extracts one common color on at least half the parts, then obtains the probability lower bound by greedy selection. The product estimate by itself supplies neither input. I did not verify the CITED stronger communication bounds.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no immediate use. Real-valued kernels with approximate low rank need not have small exact monochromatic rectangle covers.
- Erdős 1029 (2026-12-28) — PROVED an obstruction to low block complexity, of order $1+r^2/k$ for rank under the paper's asymptotic assumptions.
