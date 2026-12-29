---
name: Penalizing distant pairs to force a short cluster
does: Converts first and selected second moments on a wide set of shifts into a smaller span for simultaneous hits.
use_when: Marginal counts are strong enough on a long interval and only a few endpoint pairs violate the desired diameter.
kind: counting
field: Sieve theory
status: proved
checked: CHECKED by Codex — rederived the deterministic implication for arbitrary cluster size and verified the paper's final two decimal inequalities in Lean.
source: https://hexagonmath.org/2612.09623v1 §4, subtracting pairs, and §7, subtracting long pairs
found: 2026-12-28
---

## Statement

PROVED for triples, CHECKED generalization. On a fixed finite ordered list of distinct real positions take any random subset of successes. Let $C$ be its size and $P_D$ the number of unordered successful pairs at distance greater than $D\ge0$. For integer $k\ge2$, if $E(C-P_D)>k-1$, some realization has $k$ successes in a closed interval of length $D$. Only one-point probabilities and joint probabilities of the offending pairs are required.

## Why it works

In the absence of a cluster, successes $i$ and $i+k-1$ in the sorted success list are too far apart for each $1\le i\le C-k+1$. These are distinct pairs, so $C-P_D\le k-1$. Average. In §7 the wider tuple has 1941 positions over span 16492. The source charges 470 pairs beyond 16158 against the prime score.

## Limits

Subtracting every offending pair can overpay. The estimates must use a common nonnegative weighting. For an infinite occurrence conclusion require intervals escaping every bounded range. CHECKED the arithmetic from the stated inputs in work/Checks.lean. The inputs remain unaudited.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen for trace suppression. The direction forces existence of a cluster. Trace suppression needs an upper bound.
- Hardy–Littlewood prime tuples (2026-12-28) — ARGUED. A finite-shift sieve can exploit this for span improvements but the implication supplies no prime correlation estimates.
