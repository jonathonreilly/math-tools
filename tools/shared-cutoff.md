---
name: A moving separator for consecutive ideals
does: Find one schedule slot that simultaneously separates two successive priority prefixes.
use_when: A recursive gap must see the same classification of jobs from both boundary slots.
kind: local-to-global
field: Precedence scheduling
status: proved
checked: CHECKED by Codex by tracing the first exception, the possible exchange and the old-high promoted job.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-polynomial-time-algorithm-for-three-machine-unit-job-scheduling-September-24-2026/paper.pdf §4, separator description and shared-cutoff walk.
found: 2026-12-26
---

## Statement

PROVED · Consider a finite poset of unit jobs occupying consecutive full three-job slots, with no comparable jobs in a slot and precedence respected. In this domain fix a linear extension as priority. Among feasible full schedules take the lexicographically least sequence of ranks, sorting each slot internally. Write \(P_z,D_z\) for strict predecessors and successors of at least one job at \(z\). A separator for priority prefix \(S\) has all earlier jobs outside \(S\) in \(P_z\) and all later jobs in \(S\) in \(D_z\). An exterior left boundary is allowed initially if all low jobs (in \(S\)) descend from it.

If \(s\) separates \(S\) and \(S^+\) adds the next job, there is \(t\ge s\) separating **both** in this same schedule. Advance only to domain slots. If an ambient promotion changes nothing locally, keep \(s\). For an actual separator and a global predicate \(H\) equal to \(S\) on this domain, earlier jobs in the domain are exactly
\[
 P_z\ \cup\ \big(H\setminus(D_z\cup z)\big)
\]
restricted to it. Thus any ideal has an actual separator in some full schedule if one exists, by prioritizing the ideal and starting at the first slot with empty prefix.

## Why it works

CHECKED · Use the new prefix. Take the earliest later low exception \(x\) without an ancestor at the current slot. Its domain predecessors must be strictly before the current slot. Any intervening predecessor would be low and forced to descend from the current slot, a contradiction. Every high job from that slot up to but excluding the target has a successor by the target. Otherwise exchange it with \(x\) to improve the first changed slot. Successors stay high, so trace a chain to the target slot. This propagates the earlier-high condition and the walk advances strictly.

The first exception, if any, is the promoted job itself. At its target it is not earlier. Subsequent exceptions are old-low and the exchange proof applies also to old-high jobs, including the promoted job. The new later-low condition implies the old one.

## Limits

The normalization is existential. A greedy topological sort can block later feasibility. An exchange with an exterior job needs a separate invariant. One cannot replace a precedence cone by chronological order.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A periodic transfer slice lacks this acyclic order and a lexicographic exchange can change its weight.
- Scheduling with four fixed machines (2026-12-26) · ARGUED, plausible first test. The exchange step uses no triple count. Check whether the full boundary and reversal induction survives larger slots before asserting any complexity consequence.
