---
name: Two-front completion of rank pair tests
does: Maximizes a weighted sum of pair comparisons over all completions of missing ranks, allowing ties.
use_when: The unknown threshold is itself a sum of two realized midranks.
kind: computation-to-proof
field: Randomization inference
status: proved
checked: CHECKED by Codex — checked the low–high tie rule, payoff and four choices per missing unit.
source: https://hexagonmath.org/2612.09637v1 §2, block order and dynamic program
found: 2026-12-28
---

## Statement

PROVED. Given $M>2$ units, the observed weak order on $M-k$ of them, arbitrary real outcomes for the rest, rational probability weights $w_C$ on a list of unordered two-element control sets and a realized listed pair $A$, maximize $\sum_C w_C 1_{\{R_C\le R_A\}}$ where $R_C$ sums the two midranks (ranks start at 1). Exact complexity is $4^k$ times a polynomial in input bit length.

## Why it works

Guess the two doubled ranks of $A$ and their sum $\Lambda$. For doubled rank $r$ give a block key $(r,0)$ if $2r\le\Lambda$, otherwise $(\Lambda-r,1)$. Process increasing keys. Build from below and above using placed sets $L,H$ and the last key. A new block of size $b$ takes the next whole observed block at that end or none, plus any still missing subset, with $b>0$. Its doubled rank is $2|L|+b+1$ or $2M-2|H|-b+1$. Enforce end, strict key order and guesses.

CHECKED. Two lows always count, two highs never do. A low–high pair counts exactly when the low arrives first, including a tied numerical key. Charge edges to $L$ and, only on a low step, internal edges. Retain the best score per state and maximize over full paths. Each missing unit is low, high, new or unused in a transition. Observed fronts have only polynomially many positions.

## Limits

Arbitrary gaps in observed values must permit inserting any finite weak order. For triples a single key no longer suffices. I did not audit the entire hardness reduction in §§3–5.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. Ordered eigenvalues do not turn the Wilson trace into a weighted threshold test on pairs of ranks.
