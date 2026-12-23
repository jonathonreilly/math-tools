---
name: Local expansion of a register swap in binary rank
does: Replace a full swap by a sum of operators each fixing a block of sites, up to exponentially small relative rank.
use_when: The relevant dimension is binary matrix rank and local exchanges commute.
kind: algebraic
field: Multilinear algebra
status: proved
checked: Codex checked an alternative proof by a weight filtration and the grouping count
source: Note 000068 [Lemmas 20.1–20.2, pp. 69–70](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000068-pke-from-plain-minrank/pke-from-plain-minrank.pdf)
found: 2026-12-22
---

## Statement

**PROVED.** Over $\mathbb F_2$ index a basis by pairs of $p$-site words with $\beta$ bits per site, $p,\beta\ge1$. Write $P_i$ for swapping site $i$ across the words and $P=\prod_iP_i$. For $\Delta>0$,
$$\operatorname{rank}\left(P-\sum_{|S|\le\Delta}\prod_{i\in S}(I+P_i)\right)
 \le 2\,4^{p\beta}\exp(-\Delta^2/(2p)).$$
If $2q\mid p$, $q\ge1$, at $\Delta=p/2$ the retained terms can be grouped into at most $p4^q$ matrices, each acting by the identity on both words at some $q$ common sites.

## Why it works

The note fixes the sitewise differences, leaving one active bit for each nonzero difference. In such a block the discarded products give a polynomial in row and column bits of low total degree. Splitting the monomials by the lower-degree side bounds rank.

**CHECKED** by a different route. Split each site's basis into fixed points and two-cycles of the swap. On a two-cycle use $e$ and $e+P_i e$ as a basis of weights zero and one. Then $I+P_i$ raises weight or kills the vector, including on a fixed point. In a tensor block with $k$ two-cycles the tail raises weight by more than $\Delta$. Its rank costs at most the number of inputs of weight $<(k-\Delta)/2$ plus outputs of weight $>(k+\Delta)/2$. Divide by $2^k$ and use two binomial tails with $k\le p$. For $k=0$ the tail vanishes. For grouping, partition sites into packets of $2q$ and list the $q$-subsets of each packet. Every retained support misses one listed subset, so assign it to the first such subset.

## Limits

Rank is over characteristic two. Over the reals $I+P_i$ is not nilpotent. This is distinct from a low-degree cutoff on a scalar function. No source formalization replayed.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, failed.** The replica swap suggests replacing many-link exchange by more local operators. Already on a real symmetric vector $I+P_i$ doubles the vector, so the raising argument fails. Binary center bookkeeping does not compare positive traces.

- **[Valiant's explicit matrix rigidity problem](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.106/LIPIcs.ICALP.2026.106.html) (2026-12-22) — CHECKED, exclusion of one candidate family.** Let $N=4^{p\beta}$ and allow *arbitrary* binary linear combinations of partial swaps $\prod_{i\in U}P_i$. Expand in the common variables $I+P_i$. The proof above bounds the rank of the **combined** tail, since the same weight filtration works for every high monomial. The low part is supported on at most $\sum_{i\le\Delta}\binom pi$ permutations, since each term expands into partial swaps on subsets of its own support. With $\Delta=\lfloor p^{2/3}\rfloor$ one can therefore change $N^{1+o(1)}$ entries to obtain rank $o(N)$ as $p\to\infty$. Such sums cannot furnish the desired superlinear rigidity at a fixed fraction of full rank. No claim about general matrices.
