---
name: Spaced sums along a maximum-degree deletion order
does: Bound the total number of edges meeting an initial deletion segment by pairing different stages of the peeling.
use_when: Removing a colour strengthens the remaining obstruction by an amount depending on the old maximum degree.
kind: counting
field: Size Ramsey theory
status: proved
checked: Codex checked the transfer parameter, product identity and offset sum.
source: https://hexagonmath.org/2612.08227v1 §§3–4, prescribed deletion, blocks and core lemmas
found: 2026-12-26
---

## Statement

PROVED. For a simple finite graph let $B_r(m)$ mean that every vertex $r$-colouring has a vertex with at least $m$ same-colour neighbours. Delete a vertex of current maximum degree $D_i$ at each step $i=1,2,\ldots$. For integers $r\ge1,m\ge n\ge1$, fixed $C>0$ and at most $Cn^2$ edges, $B_r(m)$ implies
$$\sum_{j=0}^{r-1}D_{jn+1}\ge r^2m-\binom r2 n-O_{C,r}(\sqrt n).$$
For $B_{r+1}(n)$ on $(r+1)n+t$ vertices the first $rn$ deletions meet at least $\binom{r+1}2 n^2+r^2n^3/[2(rn+t)]-O_{C,r}(n^{3/2})$ edges.

## Why it works

PROVED. A prescribed set of $s\le m$ vertices can be removed at cost one colour with new threshold at least $\max(m,m(D-s)/(D-m)-O_C(\sqrt n))$ for $D\ge\Delta$, $r\ge2$. Enlarge the deleted set with density $(m-s-2\ell)/(D-s)$ when positive. CITED discrepancy rounding controls both full and same-colour neighbourhoods of the $O_C(n)$ possible centres within $\ell=O_C(\sqrt n)$. This would extend a bad remaining colouring.

CHECKED. Put $D=D_1\ge rm$ by minimizing monochromatic edges. At a centre with at least $m$ same-colour neighbours, every other colour must occur at least as often among its neighbours. After $n$ deletions the excess in the induction step is exactly
$$(D-rm)(D-rm+(r-1)n)/(D-m)\ge0.$$
For the second claim first remove $a-1$ vertices with degree bound the total order, then sum the spaced estimate for $a=1,\ldots,n$. Every deletion degree occurs once and the gains sum using $\sum(n-a+1)=n(n+1)/2$.

## Limits

ARGUED. The error accumulates over offsets and constants depend on fixed colour count. I did not reprove the rounding theorem or the final-colour argument.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. There is no analogous threshold transfer law under deleting a physical block.
