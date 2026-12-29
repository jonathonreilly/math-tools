---
name: Exact intersection by conditional endpoint quantiles
does: Finds an extreme constraint in expected constant first-failure queries, even with atoms and adaptive history.
use_when: A feasible point is known and each hidden interval has an independent conditional law.
kind: computation-to-proof
field: Geometric query complexity
status: proved
checked: CHECKED by Codex for atoms, strict comparisons and restarting without conditioning the count on the chosen pivot.
source: https://hexagonmath.org/2612.07645v1 §4.3, pp. 21–22, endpoint step of Theorem 2
found: 2026-12-28
---

## Statement

**PROVED endpoint subroutine.** Given a common feasible origin, a public bound \(R\ge0\) finite and finitely many independent hidden closed intervals containing zero, write \(U_i\in[0,\infty]\) for their upper endpoints. Suppose the product law is known, conditional probabilities are free, and a query at any nonnegative point on any sublist either passes or reports the first interval failing to contain it, whose endpoint can then be read at constant cost. Then \(\min(R,\min_i U_i)\) can be found exactly with uniformly bounded expected cost and a geometric tail on the number of attempts. Reflection handles the other end.

## Why it works

**CHECKED.** If \(\sum_i P(U_i<R)\le1\), use candidate \(R\). Otherwise take the first \(z<R\) with \(\sum_i P(U_i\le z)\ge1\), so strict mass below \(z\) is at most one. Pick \(\eta>0\) with total mass in \((z,z+\eta]\) below \(1/100\). Probe \(z+\eta\). With probability at least \(1-e^{-1}-1/100\) it discloses an endpoint at most \(z\). Restart otherwise. Probe the candidate repeatedly, retaining the candidate and removing failed rows after recording their endpoints. Restart at eight failures. On a pass return the least recorded bound including the candidate.

The event of a valid candidate and eight shortenings lies inside the event of eight endpoints strictly below \(z\) (or \(R\)), of probability at most \(1/8\) before pivot selection. Thus success probability is bounded below even though the pivot is sampled adaptively. Retain all answers and recompute the product law on restarting. A fixed first-failure transcript is a product of individual restrictions.

## Limits

**CHECKED.** The model discloses a failed index and permits reading its bound. Membership alone is weaker. A feasible point is a premise of this subroutine. The paper separately finds it or certifies emptiness by balancing misses at an endpoint median.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No use seen for interacting plaquettes. The first test is product conditioning after a failed query, generally unavailable on shared links.
