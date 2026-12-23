---
name: Sparse witnesses with vanishing pair disturbance
does: Separate a diverging linear sample count from a vanishing quadratic disturbance.
use_when: One selection helps and two simultaneous selections at a prescribed interaction cause damage.
kind: counting
field: Combinatorics
status: claimed
checked: none
source: [T1:280–310](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/basic-semidefinite-threshold-np-hardness.pdf) and [T1:423–489](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/basic-semidefinite-threshold-np-hardness.pdf), [Methods L447–452](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L447-L452)
found: 2026-12-19
---

## Statement

Select $k$ sites independently with probability $k^{-2/3}$. If at most $Ck$ distinct-site pairs cause trouble, the selected count divided by $k^{1/3}$ tends to one in probability and the chance of any bad pair is at most $Ck^{-1/3}$. For a binary linear space of probes the indicator that some probe sees a fixed error equals twice the fraction detecting it.

## Why it works

The count has variance at most its mean. Each bad pair costs two successes. A nonzero binary functional splits a space equally.

## Limits

Quadratically many possible pairs remove the gain. Detection does not construct compatible corrections.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for a shrinking signal. Among disjoint squares the count scales as $kp^4$ and pair cost may scale as $kp^8$, but the observation density must remain fixed and a common bit supplies just one answer.
