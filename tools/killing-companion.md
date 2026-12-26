---
name: Finite commutator closure in a timelike chart
does: Converts a nonstationary Killing field into a vector satisfying a constant time evolution and an elliptic spatial system.
use_when: A locally timelike symmetry exists but does not commute with the symmetry being continued.
kind: rigidity
field: Lorentzian geometry
status: proved
checked: Codex derived finite closure and the spatial principal symbol, without replaying the global formalization
source: https://hexagonmath.org/2612.08101v1 §2.2, local extension proposition, Case B and companion equation
found: 2026-12-26
---

## Statement

**PROVED** reduction, restricted to the local step. On a connected smooth Lorentzian four-dimensional domain of signature $(-+++)$ let $K$ be a timelike Killing field and $Z$ any Killing field there. The real span of $(\operatorname{ad}K)^j Z$ has dimension at most 20. In flow coordinates $K=\partial_t$ a basis $V$ obeys $\partial_t V=CV$ for a constant real matrix. Its Killing wave equations reduce on the slice to a linear elliptic system with principal symbol $g^{ij}\xi_i\xi_j I$ for spatial indices $i,j$.

## Why it works

**CHECKED.** Restriction to geodesics gives Jacobi fields, hence first jet evaluation is injective by propagation in normal neighbourhoods. Even the ambient jet space gives $4+16=20$ (skew symmetry sharpens it to 10). Brackets preserve the Killing equation. Take the first linear dependence over the reals and bracket it repeatedly. The components evolve by $e^{tC}$. Taking a divergence of Killing's equation leaves a wave operator plus Ricci terms. Replace time derivatives by $C$ and mixed derivatives by $C\partial_i$. Covectors annihilating $K$ have positive squared length unless zero.

## Limits

**ARGUED.** No uniform control of $C$ follows as the chart degenerates. This only supplies the derivative reduction. Extending a solution through a boundary still needs the coupled continuation argument. The authors describe Lean dependencies in §6. I did not replay them or check the chart model, nontrapping hypothesis or horizon assumptions.

## Tried on

- **Yang–Mills (2026-12-26), failed as a direct reduction.** Iterated time derivatives of arbitrary local fields need not close. Already a free field with arbitrarily many distinct frequencies defeats any fixed companion dimension by Vandermonde independence.
- **Smooth black hole rigidity (2026-12-26), open beyond these assumptions.** Try local timelike generators on overlapping patches. A patch with no such generator defeats this elliptic reduction.
