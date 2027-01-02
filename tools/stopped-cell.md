---
name: Preserving small-ball bounds after stopping
does: Pass a fine-cell probability gain to the selected law at small total cost even when stopping depends on the fine cell.
use_when: Adaptive selection could concentrate a diffuse increment.
kind: concentration
field: Random walks and Fourier analysis
status: proved
checked: CHECKED the exceptional mass and the loss of one exponential factor directly.
source: https://arxiv.org/pdf/2612.37168v1 pp. 6–8, branching prefix argument, especially p. 7
found: 2026-12-28
---

## Statement

PROVED local step. At each of $m$ candidate lengths let $p$ be the full probability law and $q\le p$ the subprobability of first stopping at that length. Use countable coarse cells $D$ partitioned into fine cells $E$. Assume $p(E)\le\delta^2p(D)$ whenever $E\subset D$ and $q(E)>0$, for $0<\delta<1$. Discard coarse cells with $q(D)<\delta p(D)$. Summed over lengths, discarded stopped mass is at most $m\delta$. In every retained cell with $q(D)>0$, conditional stopped mass of any ball meeting at most $B$ fine cells is at most $B\delta$.

## Why it works

CHECKED. Sum the discard threshold against the original laws, one per length. For a surviving fine cell $q(E)\le p(E)\le\delta^2p(D)\le\delta q(D)$. Heavy fine cells with no stopped paths contribute nothing. For iid increments with an adapted stopping rule the unread letters still have their original law, so a second independent smoothing factor remains available.

## Limits

Requires a full-law fine-cell bound wherever the rule fires. A rare stopping event in a discarded cell has no conditional estimate. CITED the announcement sketches the preceding branching and subsequent Fourier arguments, which I did not verify.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. If selecting a first favorable block scale, test whether the discarded mass times the worst trace contribution stays small uniformly in the cutoff. A probability estimate alone fails for unbounded trace weights. No such branching law established.
