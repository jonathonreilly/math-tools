---
name: Counting embeddings by rerooting failed searches
does: Lower-bound labelled injective tight-tree copies by the linear interpolation of a falling factorial of the average codegree.
use_when: A greedy embedding has no minimum-degree guarantee but its separators form a tree.
kind: counting
field: Extremal hypergraph theory
status: proved
checked: CHECKED by Codex by reconstructing the decoding order and summing the positive parts.
source: https://arxiv.org/pdf/2612.35997v1 Theorem 2, §§2–3, especially pp. 9–11, (11)–(18)
found: 2026-12-26
---

## Statement

PROVED. Let $H$ be a simple $r$-uniform hypergraph on $n\ge r$ vertices, $r\ge2$, with mean degree $d$ over **all** $(r-1)$-sets, including zeros. Let $T$ have $t\ge1$ edges and no isolates. After the first edge, each edge adds one fresh vertex to an $(r-1)$-face of one earlier parent. For $d\ge t-1$, put $m=\lfloor d\rfloor,\theta=d-m$ and $(x)_t=x(x-1)\cdots(x-t+1)$. The number of injective edge-preserving maps is at least
$$ (n)_{r-1}[(1-\theta)(m)_t+\theta(m+1)_t]. $$

## Why it works

PROVED. Write the first edge as an ordered face plus $y_1$. Choose a vertex permutation with this face mapped to its prefix, then any neighbor as image of $y_1$, giving $dn!$ starts. Prescribe nonnegative skips $k_1,\ldots,k_{t-1}$. After $y_i$, take the next required face's $(k_i+1)$-st neighbor in the remaining suffix. Failures at step $i$ with $s\le k_i$ neighbors left inject into permutations for fixed $(k,i,s)$.

CHECKED. Root the used edge tree at the parent of the failed edge. Each vertex occurs on a connected subtree by following original parents. Thus each outward edge again adds exactly one vertex. Output the failed face first, then the final leftover block and the root's missing vertex. Decode that vertex by counting $s+1$ neighbors. In parent-first order output each old skipped block attached to its **undirected parent link**, followed by its new child vertex. The separator did not change, so the old neighbor count decodes the block endpoint. Append the unused block before $y_1$. This recovers every image and the original start.

Each embedding occurs $(n-r+1)!/t!$ times over all skips when $n\ge t+r-1$. Sum $n!(d-t+1-\sum k_i)_+$ over skips. At integer $m$ the positive parts count $t$ nonnegative coordinates of sum at most $m-t$, hence $\binom mt$. Breakpoints are integral. The zero endpoint is immediate.

## Limits

ARGUED. A cycle of separators can destroy the decoding order. This counts maps, without dividing by automorphisms. I did not check the design-based extremizers.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct use. This is a lower count with no control of signs in closed surfaces.
- **Sidorenko's conjecture** — ARGUED, untested. For decompositions into overlapping pieces check whether reversing one link preserves the entire completion statistic. A changed statistic defeats this decoder.
