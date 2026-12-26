---
name: Cofinal extensions certify stored cuts
does: Turn eventual progress with retries into finite evidence of bounded-rank truth.
use_when: Accepted stages persist after failed extensions and challenges can force arbitrarily large witnesses.
kind: logic
field: Model theory
status: proved
checked: CHECKED by Codex by simultaneous induction on rank across all reachable stages
source: https://hexagonmath.org/2612.08367v1 · §2 comparison codes, §6 persistent game and stored-cut theorem
found: 2026-12-26
---

## Statement

PROVED (relational core). In a finite relational language let M be exhausted by an increasing chain of induced substructures called cuts, with every finite tuple in some cut and no last cut. At state $(h,A)$ with h successes, the challenger can demand an extension above any later cut. The defender answers with a cut P above that demand. The first answer is accepted. Thereafter acceptance requires A and P to agree on all formulas of quantifier rank at most h with parameters from A. On failure keep $(h,A)$, on acceptance store $(h+1,P)$. If a strategy guarantees infinitely many successes against every play, every reachable stored A agrees with M through rank h. Further acceptance restrictions are allowed if progress holds.

## Why it works

CHECKED. From each reachable state keep challenging above a chosen witness until a success. Such a success is forced, with A unchanged in the meantime. Induct simultaneously at every reachable state. Atomic truth is inherited. For an existential at rank r≤h choose a witness in M and force it into P. Rank r−1 correctness in the new state makes the existential true there. Acceptance brings it back to A. Conversely a witness in A is correct by the same induction. Negation and Boolean operations finish. For a finite comparison code record the atomic diagram, then recursively the previous code and set of one-point extension codes.

## Limits

This conclusion certifies a given finite successful history under a progressive strategy. It neither constructs the strategy nor bounds waiting time. A retry changing A breaks the proof. I did not verify the reflection assumptions for the ordinal implementation.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Later lattice cutoffs are not induced substructures preserving all observations on earlier ones.
