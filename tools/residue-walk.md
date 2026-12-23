---
name: Common cyclic walk with independent residue corrections
does: Realizes different row histograms while preserving cross-row and wraparound constraints.
use_when: Independent edits of periodic schedules would normally conflict across neighboring rows.
kind: construction
field: Combinatorics
status: proved
checked: CHECKED by Codex, site eligibility, flow bound and length slack by hand
source: https://arxiv.org/pdf/2612.33488v1#page=5 (§3, Lemma 7, pp. 5–6)
found: 2026-12-22
---

## Statement

PROVED. For odd $M\ge3$ and $n\ge M(4M+4)$, prescribe a side $\sigma_i\in\{0,1\}$ and integer start $d_i$ per row. There are cyclic rows of length $n$ modulo $M$ with each multiset that of $d_i,\ldots,d_i+n-1$. At each time the side-one minus side-zero difference belongs to $\{1,2\}$. Across consecutive times, even across closure, any two rows on the same side differ by $\pm1$ or $\pm2$. A common final segment is complete cycles $0,\ldots,M-1$ shifted by side. Earlier each residue occurs at most $4M+3$ times per row.

## Why it works

PROVED. Put $K=2M$ and choose the even $0\le r<2M$ congruent to $n$. Begin with $r/2$ copies of $(0,1)$, then for $x=0,\ldots,M-1$ append $(x,x+1)^K,x$. Fill the remaining positive multiple of $M$ with full cycles. Add the side shift. In each block side zero may lower each occurrence of $x$ except the first by one. Side one may raise any of the shifted high entries $x+2$ by one.

CHECKED. Eligible positions are disjoint across sides and nonconsecutive within a side. Their two neighbors have the same unedited value. Each residue has $K$ slots. Subtract desired from actual counts $a_j$. Both counts exceed or equal $(n-r)/M$ with total excess $r$. Solve $F_j-F_{j-\epsilon}=a_j$ by cumulative sums around the residue cycle for move $\epsilon=-1$ or $+1$. Subtract the minimum flow. The maximum is at most $\sum(a_j)_+\le r<K$. Edit that many original slots at each residue.

## Limits

Oddness supplies the even remainder. The initial segment costs $M(4M+1)+r$ positions. The subsequent number-theoretic matching requires separate tests.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Preserving residue counts under local edits gives no identity for an interacting gauge measure.
