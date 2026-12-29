---
name: Finite generation around a correction that disappears under pullback
does: An integrable metric strict on one patch puts finitely many directions into a common adjoint ring.
use_when: A limiting divisor need not have sections, but a correction that vanishes under a later map can be added in every degree.
kind: algebraic
field: Birational geometry
status: proved
checked: CHECKED by Codex for the shared perturbation, rational identifications and invariant cone deduction
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integrable-metrics-and-effectivity-with-controlled-boundary-September-26-2026/build/source/sections/correction-ring.tex#L11-L115 (§ on nearby adjoint rings) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-orders-and-invariant-anticanonical-linear-systems-September-26-2026/build/source/sections/controlled-cone.tex#L307-L402 (§ on the invariant multigraded cone)
found: 2026-12-26
---

## Statement

**PROVED.** On smooth projective complex $Y$ of positive dimension let $A_0$ be rational and suppose $B=-K_Y+A_0$ admits a semipositive singular metric with locally integrable squared frame norms, smooth with strictly positive curvature on a nonempty ordinary open set. Given finitely many rational divisors $P_i$, some rational $\epsilon>0$ and integer $k>0$ give Cartier $B_i=k(A_0+\epsilon P_i)$ with finitely generated algebra
$$\bigoplus_{a\in\mathbb N^s}H^0(Y,\mathcal O(\sum_i a_i B_i)).$$

## Why it works

**PROVED.** The patch makes $B$ big by the curvature volume criterion (**CITED**). Mix its original weight with a small fraction of a globally strict algebraically singular metric from a big decomposition. Strong openness for the first and small-power integrability for the second give unweighted integrability by Hölder. Subtract a common small ample $H'$ and perturb in all directions by the same $\epsilon$, using smooth metrics. The weighted resolution argument with distinguished divisor zero realizes $B+\epsilon P_i-H'$ by effective klt $\Delta_i$. Apply multigraded adjoint finite generation (**CITED**, Corti–Lazić) to $K_Y+H'+\Delta_i$. Clear denominators and actual rational equivalences simultaneously. Products of the identifying functions to powers $a_i$ make the identification multiplicative.

**CHECKED, variant in the exact-orders paper.** Given a rational polytope around $[A_0]$ in a finite dimensional linearized Picard space, with finitely generated ring for a common multiple of its vertices, pass to torus invariants. Split generators into weights and take generators of the nonnegative integer zero-weight kernel. For any invariant effective divisor $D$, express $[A_0]+t[D]$ in the polytope for small rational $t>0$, assuming $A_0$ invariant effective with its divisor linearization. Clearing denominators and torsion gives an invariant section. A nonzero monomial of that multidegree suffices. Any linear map killing $[A_0]$ therefore sends all such $[D]$ into the cone of the finitely many invariant generator degrees.

## Limits

Weighted integrability of one vanishing section would only bound a signed correction. Finite generation is for the scaled divisors, with no effective bound on generator degrees. The geometry producing a suitable polytope and the finite-generation theorem were not independently verified.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** No use identified. Finite generation on each fixed lattice need not give a common list of generators over refinements.
