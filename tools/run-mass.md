---
name: Rounding a cover by weighted run ends
does: Convert a fractional cover into an integral cover at cost logarithmic in the weighted average number of runs.
use_when: Cover sets are unions of intervals with a few complicated columns carrying little fractional mass.
kind: bound
field: Combinatorial optimization
status: proved
checked: Partition accounting and greedy potential by Codex (hand check)
source: https://hexagonmath.org/2612.09507v2 Grouping demands by color, partition by losses and average bound
found: 2026-12-29
---

## Statement

PROVED for closed neighborhoods on two sides. CHECKED the same argument for a nonempty finite set of demands arranged in lists. Each row $u$ accepts candidates $A_u$. Let $x_a\ge0$, $\sum_{a\in A_u}x_a\ge1$, $\tau=\sum_a x_a$, excluding unused candidates. Count maximal runs $\ell_a$ of rows accepting $a$, separately per list. Put $W=\sum x_a\ell_a$, $R=W/\tau$. For integer $b\ge2$ one can cover all rows with at most
$$\tau\frac b{b-1}\big[1+\ln((b-1)R)\big]$$
candidates.

## Why it works

CHECKED. Append an empty row to each list. Charge a transition $u\to v$ the mass of $A_u\setminus A_v$. Total cost is $W$. Extend each consecutive block until the next transition would push its internal cost above $1/b$. At least $1-1/b$ mass survives in the common intersection. Count the outgoing transition against the old block. Even the final block pays at least one there, so at most $bW$ blocks result. Scaling by $b/(b-1)$ gives a fractional cover of blocks of cost $F=\tau b/(b-1)$. Greedily cover at least $\max(1,h/F)$ of $h$ remaining blocks. The concave potential equal to $h$ up to $F$ and $F(1+\ln(h/F))$ above it drops by at least one.

PROVED ordering trick. For fixed weights use the pseudometric $x(A_u\triangle A_v)$, tour each list from and to the empty row. Every run costs twice its weight. A doubled minimum spanning tree with shortcutting approximates the best such order within a factor two.

## Limits

The output counts candidates with unit cost. Weighted mass refers to the fractional solution. This lemma needs no complexity conjecture. I did not verify the paper's expansion, hardness constants or reported formalization.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No direct use. Grouping scale tests would need actual common witnesses for all scales of each block. A small average of single-scale errors is insufficient.
