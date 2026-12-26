---
name: Polynomial degree from a budget of exceptional factors
does: Bound mixed differences after retaining just enough tags to justify a common evaluation.
use_when: Local choices depend on the finite diagram and forgetting all auxiliary data would kill the desired term.
kind: rigidity
field: Gauge theory and topology
status: proved
checked: Codex checked the order bound and rational gluing argument. Lean checks the integer rearrangement in work/Purity.lean.
source: "[Mixed differences](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-app.tex#L137-L228) · [Rational extension](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-app.tex#L310-L346) · [Corner compatibility](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-faces.tex#L346-L358)"
found: 2026-12-26
---

## Statement

PROVED, algebraic form. Consider $f:\mathbb N^k\to V$ over characteristic zero. For every $r$-fold forward difference at zero suppose there is a finite expansion grouped by charge decompositions with one base factor and $r$ ordered difference factors. Within each group one may keep at most $s$ exceptional difference factors and forget the other decorations without changing the evaluation. Assume total scalar charge $Q$, each exceptional and base factor has charge at least $-L$ with $L\ge0$, and every remaining difference contributes at least $\delta>0$ whenever its grouped term survives. Then
$$\deg f\le s+\lfloor(Q+(s+1)L)/\delta\rfloor$$
in the binomial basis, a negative bound meaning identically zero. If the ordinary factors together cost at most $B$, the simpler bound is $s+\lfloor B/\delta\rfloor$.

## Why it works

CHECKED. A surviving group forces $Q\ge-(s+1)L+(r-s)\delta$. Expand each shift as $1+\Delta_i$. The paper selects witnesses to negativity in three coordinates and their sum once per decomposition, before summing signs. Each forgotten difference has zero constant term and no negative coordinates. With $(Q,s,\delta)=(-3,4,1)$ the bound is $\lfloor5L+1\rfloor$. The initial factor also costs $L$.

PROVED extra flexibility. If rational linear constraints on unknown scalars including these vanishing differences have a real solution on every finite subsystem, choose a simultaneous rational solution. Prescribe the right sides on coefficient vectors in the free rational vector space. Every dependence is finite so this defines a linear functional on their span. Extend to a basis.

## Limits

The tag set must work across both signs of each grouped term. A bound $L$ growing arbitrarily with $r$ is useless. Finite solvability gives no analogous rational assertion for nonlinear constraints. I did not check transversality, orientations or all corner identifications.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed for bare neutral histories. Repeating a pair of opposite fluxes costs zero signed charge. A positive additive cost after cancellation would be needed at every cutoff.
- Smooth four-dimensional Poincaré problem (2026-12-26) · CITED application via degrees on connected sums.
