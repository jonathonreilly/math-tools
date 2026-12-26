---
name: Adaptive fingerprinting of increments only
does: Limit collision costs to new differences even when old entries are large and the probes are adaptive.
use_when: A recursive computation hashes addresses after accumulating an accurate baseline.
kind: bound
field: Space complexity
status: proved
checked: CHECKED by Codex by separating old representatives from the support of a new sum
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Derandomization-of-Logarithmic-Space-L-equals-RL-equals-BPL-September-23-2026/paper.pdf §9, independence of the clean block, witness envelopes and bucket algebra
found: 2026-12-22
---

## Statement

PROVED · Compare rows $a,c$ on the same finite ID set, stored as defaults plus representatives. Write $\Delta_a,\Delta_c$ for one group's exact per-ID sums of new increments in the actual and reference calculations. At most $k$ actual descriptors occur. Hash only the new sums. Give a bucket's total to **each** existing representative with that key. If none exists, give it to the first new ID in the bucket, initialized at the old default. Leave all other values in place. The reference adds by exact ID.

Let $E$ contain the old actual representatives and all actual candidates, even zero increments. With $C_E$ the event of a collision between distinct IDs of $E$, before compression the discrepancy is at most
$$
 \|a-c\|_\infty+(k+1)
 \big(\|\Delta_a-\Delta_c\|_\infty+1_{C_E}\|\Delta_c\|_\infty\big).
$$
If an envelope of size $\le m$ is determined before the current hash salt, and each fixed pair collides with probability at most $p$ conditionally on that information, use $\binom m2p$ for the collision probability. Charge escapes from the envelope separately.

## Why it works

CHECKED · Without a collision the update is exact. With one, a representative receives at most $k\|\Delta_a\|_\infty$. Subtract one reference sum and apply the triangle inequality. In neither case does an old value change addresses.

PROVED · To get a salt-independent envelope, replace every comparison within the current recursion block by exact equality, including structural choices. Include the boundary list and the supports of broader reference witnesses along every possible path. An exposed actual step must have witness one. At the first step outside reference support it pays a unit witness discrepancy. This catches even a zero increment that changes who represents a bucket.

## Limits

CHECKED · Applying the union bound directly to adaptive addresses is invalid. Merging old representatives can cost their full height even for zero increments. To get a norm gain from the probability, the reference height must also be controlled conditionally. I did not check the paper's full induction bounding escaped paths.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct use. A compressed correction to a common free energy would need a rigorous bound on the sum of all discarded increments. A per-ID error repeated on $D^4$ plaquettes already fails the cutoff test.
