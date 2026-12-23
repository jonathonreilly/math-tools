---
name: Punctured finite-field Gram cancellation
does: Exhibit global rank left by deleting points from locally cancelling line sums.
use_when: Polynomial weights live in positive characteristic.
kind: counterexample
field: Finite algebra
status: claimed
checked: 2511 T7 checked positivity and parity controls
source: [T4:400–478](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/kaplansky-direct-finiteness-characteristic-two.pdf) and [Methods L465–470](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L465-L470), [check C140–145](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L140-L145)
found: 2026-12-19
---

## Statement

On $\mathbb F_q^n$, $n\ge1$, take column polynomial vectors $u,v$ with every product $u_i v_j$ of total degree at most $q-2$. The sum of $uv^T$ on each complete affine line and hence globally vanishes. If removed points have outer products $e_i e_i^T$ once per coordinate, the remaining total is $-I$.

## Why it works

Every restricted monomial sums to zero, including the constant since $q=0$ in the field. Parallel lines partition the space.

## Limits

A punctured line need not retain cancellation. Real positive Gram sums cannot vanish nontrivially. Further incidence repairs in the trace are unverified.

## Tried on

- Yang–Mills mass gap (2026-12-19): Failed for positive bridge variances. For signed comparisons even and odd parity laws agree on every proper marginal while their full supports are disjoint.
