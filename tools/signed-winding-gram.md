---
name: Winding Gram matrices with signed path amplitudes
does: Recover a positive quadratic winding response despite signed individual trajectories.
use_when: Two species share a path space and their coupling is an exponential of a positive cross kernel.
kind: comparison
field: Statistical mechanics
status: proved
checked: CHECKED by Codex · rederived the factorization and a sufficient injectivity test for strictness
source: https://hexagonmath.org/2612.09601v1 · Winding Positivity on Finite Graphs, signed hopping Gram theorem and drag formula
found: 2026-12-29
---

## Statement

PROVED in the source for finite capped two-species paths with equal particle counts, a difference-density bath, finite site reorganization measures, \(\beta>0\), real hopping and nonpositive relaxed interspecies cost. Here is the usable kernel form (CHECKED). Let \(\mu_w\), \(w\in\mathbb Z\), be finite real signed measures on a common space and \(b(x)\) a measurable bounded map to a separable real Hilbert space. Put
\[
 K_{wv}=\iint e^{\langle b(x),b(y)\rangle}\,d\mu_w(x)d\mu_v(y).
\]
Every finite principal matrix is positive semidefinite. It is strictly positive definite if the corresponding pushforwards under \(b\) are linearly independent. If \(\sum_w(1+|w|^2)\|\mu_w\|_{TV}<\infty\), then \(\sum_{w,v\in\mathbb Z}wvK_{wv}\ge0\) (sum over both integer indices).

## Why it works

Absorb each one-path damping and sign into its measure. A negative squared distance in the exponent contributes a positive cross inner product after removing the diagonal terms. CHECKED. Expand the exponential. The quadratic form is a sum of squared tensor moments of the combined measure divided by factorials. If all vanish, every one-dimensional projection has all moments zero and bounded support, so all finite-dimensional projections vanish. This proves the independence test. Truncate the linear winding vector to obtain the last assertion. The source uses rational-time occupation records to distinguish jumps, signs and winding for strictness.

## Limits

No entrywise positivity follows. A free-energy statement also needs a positive partition sum, handled separately by thermal reflection in the paper. I did not audit the occupation reconstruction or the repulsive pair-phase bounds.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · A possible test for signed surface expansions would be to factor the two halves through the same boundary feature. Kill the proposal if the mixed kernel has a negative principal minor. Even success supplies no small upper bound and holds for Abelian examples too. Untested.
