---
name: Noncommuting quadratic covariance correction
does: Cancel a symmetric first variation by choosing the reference covariance.
use_when: An indefinite matrix defect prevents a positive square estimate.
kind: algebraic
field: Convex geometry
status: claimed
checked: 2511 T7 checked the projection counterexample
source: [T10:1450–1481](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/symmetric-and-general-mahler-conjectures.pdf) and [T10:1711–1781](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/reasoning_traces/symmetric-and-general-mahler-conjectures.pdf), [Methods L477–485](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L477-L485)
found: 2026-12-19
---

## Statement

For symmetric real $C,D$, $\lambda>0$, solve $\lambda T^2+(CT+TC)/2=-D$ with symmetric $T$. Equivalently $(T+C/(2\lambda))^2=C^2/(4\lambda^2)-D/\lambda$. A PSD right side gives a candidate by principal square root and subtraction. Require $I+T>0$ for a nonsingular covariance.

## Why it works

Expand the square without interchanging the factors. Retain the residual for the subsequent positivity test.

## Limits

Solvability does not bound spectral-layer remainders. Projections onto $(1,0)$ and $(1,1)/\sqrt2$ do not commute.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. The local square-root diagonal optimizes the one-step comparison. Different orders need compatible prefix laws or explicit likelihood corrections.
