---
name: Dualizing a nonconvex cost on overlap atoms
does: Compute the cheapest simultaneous average test from intersection volumes alone.
use_when: One input must satisfy many lower bounds and its pointwise cost is nonconvex.
kind: comparison
field: Harmonic analysis
status: proved
checked: CHECKED by Codex for the separation, strict margins and an atomic failure example
source: https://hexagonmath.org/2612.08350v1 · §2, optimized intersection test for native positivity
found: 2026-12-26
---

## Statement

PROVED (finite-list part). For finitely many measurable sets $R_i$ of positive finite volume in Euclidean space let σ be normalized Lebesgue measure on their union, $a_i=\sigma(R_i)$ and $p_J$ the σ-mass of membership pattern J. For a nonnegative finite nondecreasing gauge Φ with $\Phi(0)=0$ set $\Phi^*(s)=\sup_{t\ge0}(st-\Phi(t))$. Then
$$\inf_{g\ge0,\ \int_{R_i}g\,d\sigma>a_i/2}\int\Phi(g)\,d\sigma
=\sup_{u_i\ge0}\left(\tfrac12\sum a_i u_i-\sum_{J:p_J>0}p_J\Phi^*(\sum_{i\in J}u_i)\right)$$
for bounded measurable g. In the paper Φ is the indicator halo gauge and taking all lists gives the reciprocal best distribution constant at level one half.

## Why it works

CHECKED. Round down to simple inputs with a mesh finer than all strict margins. On each atom subdivide to realize any mixture of two simple value laws. The joint vector of margins and cost is convex even though Φ need not be. For a number strictly below the infimum separate from positive margins and lower cost. The cost multiplier is positive since a large constant beats every margin. Normalize it to one and minimize independently per atom. Fenchel's inequality proves the reverse direction.

## Limits

Atomless subdivision is essential. On one indivisible atom with $Phi(t)=1_{t>0}+t$, strict mean above 1/2 costs infimum 3/2 while the dual gives 1/2. The finite identity does not imply doubling. I did not audit the divergent-input construction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Could test finite lists of event constraints under nonatomic Haar law, but joint atom volumes would already encode the difficult correlations. No gap use identified.
