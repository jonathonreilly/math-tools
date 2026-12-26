---
name: Repair of a duplicated partition after cheap deletions
does: Repack two copies of a fair partition after disjoint low-value deletions while keeping duplicates apart.
use_when: An iterative allocation needs a fresh divider partition for every remaining participant.
kind: construction
field: Fair division
status: proved
checked: Reader checked the loss budget, greedy overshoot and the adjacent two-remnant exception. Matching algorithm not audited.
source: https://arxiv.org/pdf/2612.40088v1 §3, Lemmas 3–6, pp. 8–10
found: 2026-12-26
---

## Statement

PROVED. Given n≥3 disjoint bundles partitioning finite goods, each worth ≥1 to a single additive valuation with item values in [0,1), duplicate every item at the same value. Delete b disjoint bundles, 0≤b≤n−2, each worth <3/2 and containing at most one copy per good. Partition everything left into n−b bundles each worth ≥3/2, with at most one copy per good in each.

## Why it works

CHECKED. Initially pair bundle j from copy one with j+1 cyclically from copy two. For b>0 let q remnants fall below 3/2. Each lost >1/2 so q<3b. Keep n−b good remnants if possible. Otherwise keep all good ones and form s=q−b more. The bad pool has value T>2s+b/2>9s/4. While at least three bundles are needed take one of each remaining good (at least half the pool value) and prune to inclusion-minimal value ≥3/2. It costs <9/4 by summing single-deletion inequalities for size ≥3, and <2 for size two. For two final bundles split duplicates and place singles on the lighter side, giving imbalance ≤1. If s=1 from the start, T/2 suffices for b≥2. For b=1 the two bad remnants either share no good or are adjacent, in which case one copy of their common original bundle survives and the two outside parts retain >1/2 together. Distribute leftovers among the at least two final bundles, keeping copies apart.

## Limits

Individual values below one and strict deletion thresholds matter to this proof. The result is for one valuation at a time.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. The replica partition functions do not give additive item values.
