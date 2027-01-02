---
name: Forcing transverse collisions by an energy recurrence
does: Lower-bound the mass of pairs meeting at a good angle from retained mass and a bad-direction cap.
use_when: Pruned paths may repeatedly arrive at the same endpoint almost parallel.
kind: concentration
field: Hyperbolic geometry and Diophantine approximation
status: proved
checked: Codex checked the invariant-kernel version and the finite-horizon geometric sum.
source: https://hexagonmath.org/2612.09438v1 §3 recurrence for pairs of paths, lines 342–394
found: 2026-12-29
---

## Statement

**PROVED.** On a finite measure space of mass V>0 take a probability kernel \(P_z(du)\) preserving μ. Let \(w_0\ge0\) be square integrable. At step j take measurable \(0\le g_j(z,u)\le w_{j-1}(u)\) and \(w_j(z)=\int g_j(z,u)P_z(du)\). A symmetric bad relation on pairs u,v at z has every section of \(P_z\)-mass at most \(a<1\), \(a\ge0\). Put \(E_j=\int w_j^2\,d\mu\). Integrate \(g_j(z,u)g_j(z,v)\) over good pairs against \(\mu(dz)P_z(du)P_z(dv)\) to get \(M_j\). Then
\[
 M_j\le E_j\le\min(E_{j-1},M_j+a E_{j-1}).
\]
For \(0\le k<n\) some j in (k,n] has
\[
 M_j\ge\frac{1-a}{1-a^{n-k}}\left[(\int w_n\,d\mu)^2/V-a^{n-k} E_k\right].
\]

## Why it works

**CHECKED.** Jensen gives monotonicity. On bad pairs replace the product by half the sum of predecessor squares. Integrate the other variable first and use invariance. Iterate and apply Cauchy–Schwarz at n. In the paper a uniform annular step upstairs gives \(a=\theta/\pi\) for incoming angles below θ. Unfolding over lifts supplies invariance on the quotient.

## Limits

This counts densities, not a positive probability of exact coincidence for continuous endpoints. A bound averaged over u may fail after weighting. I did not check the later height exponents. Retained mass must beat the initial energy loss.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Open. For two incoming histories at a fixed slice, call nearly commuting parallel transports bad after basing both loops at one vertex. Test the conditional angular cap on near-central holonomies first. Identity holonomy commutes with everything, so a uniform cap using the raw commutator fails there and needs a separate weighted estimate. Even good collisions need a signed gain.
- Zaremba's conjecture (2026-12-29) — ARGUED · A collision with a prescribed denominator would be valuable. This recurrence permits a range of denominators and does not isolate one.
