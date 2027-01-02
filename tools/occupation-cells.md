---
name: Trace diameter budgets from an early cover event
does: Use one table of expected visits to price both trace diameter and worst trace cover without conditioning the chain on success.
use_when: An atypically fast cover would have to pay for many dependent disjoint regions.
kind: concentration
field: Reversible Markov chains
status: proved
checked: Codex · checked renewal, the restart index and the trace time change
source: https://hexagonmath.org/2612.09398v1 §3, expected counts and the packing lemma, §4 summation
found: 2026-12-29
---

## Statement

PROVED · Let a finite irreducible reversible discrete chain with stationary law $\pi$ have any initial law. At integer deadline $t\ge0$ suppose $p=\Pr(C\le t)>0$, counting the starting state. Put $\ell_i=E\sum_{k=0}^t1_{X_k=i}/\pi_i$. Write $r_{ij}$ for commute times. For nonempty $B$ let $u_B=\pi(B)\max_B\ell_i$. Trace the chain at every visit to $B$, including consecutive visits. Its commute diameter $d_B$ and largest mean cover $m_B$ in trace steps satisfy
$$p r_{ij}\le\ell_i+\ell_j,\qquad d_B\le 2u_B/p,\qquad m_B\le3u_B/p^2.$$
Binning the $\ell_i$ within factors two costs $\sum_B u_B\le2(t+1)$.

## Why it works

CHECKED · For $i\ne j$ the chance of reaching $j$ before returning from $i$ is $1/(\pi_i r_{ij})$ by renewal at the first return. Count visits by the deadline starting such a successful excursion, allowing it to finish later. The two orientations together count at least one on success. The trace preserves this chance and normalizes stationary mass by $\pi(B)$, so it multiplies commute times by $\pi(B)$.

If $N_B$ visits occur through $t$, the first later visit has trace index $N_B$. On failure restart there and forget all earlier progress. Mean cover varies by at most $d_B$ with the start, giving $m_B-d_B\le E N_B+(1-p)m_B$. Rearrange. For disjoint cells their actual trace cover costs sum to at most $C$ since each needs one more visit than its step count.

## Limits

These are unconditional expectations. The argument does not create independent traces. The paper packs within bins by commute distance and sums lower deviations in $L^2$. I did not recheck the optimized tail constants.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No applicable clock. Visits by a sampling chain do not measure physical transfer time.
