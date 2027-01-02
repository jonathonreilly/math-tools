---
name: Dropping transport quotas by bottleneck level
does: Sparsify a table of nonnegative integer counts with both margins fixed and explicit entry capacities.
use_when: Small occupied cells make a site-selection problem too restrictive but lie on much heavier cycles.
kind: construction
field: Approximation algorithms
status: proved
checked: CHECKED the strict bottleneck ratio and cumulative capacity loss.
source: https://arxiv.org/pdf/2612.36267v1#page=12 PDF pp. 12–13, §4, quota lemma before the independent trials
found: 2026-12-28
---

## Statement

**PROVED.** Let $c$ be a nonnegative integer table with at most $k$ rows and $k$ columns, $k\ge1$. Use integer $T\ge4k^2$. Give every positive cell level $b=1+\lfloor\log_T c\rfloor$ on the bipartite support graph. Let $\beta$ be the maximum over paths between its endpoints of the minimum level on the path. Set $q=T^{b-1}$ when $b\ge\beta-1$ and zero otherwise, including off support. There exists an integer table $0\le f\le2Tq$ with exactly the margins of $c$.

## Why it works

**CHECKED.** Use a maximum weight spanning forest for the levels. Every tree path realizes its bottleneck by the cut exchange argument, so every dropped edge lies off the tree. Erase its count and add, subtract, add alternately along the odd tree path, ending with addition. This fixes both margins. A level gap of two gives $c_{\rm path}\ge T^{b+1}>T c_{\rm erased}$. At most $k^2$ changes touch a tree edge, totaling at most one quarter of its initial mass. Each retained entry is then below $2Tq$.

## Limits

A single level gap gives no large ratio at a bin boundary. Capacities above are enlarged quotas, not the original counts. I did not audit the search complexity or the full vacancy routing.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Matching two marginal count tables does not preserve plaquette interactions or the signed representation amplitudes.
