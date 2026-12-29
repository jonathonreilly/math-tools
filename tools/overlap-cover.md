---
name: Finite covers by descent and quadratic lower bounds
does: Certify a strict lower bound for a nonconvex minimum by mixing local projection bounds with descent regions.
use_when: A single averaging measure is too weak and each averaged quadratic has finite rank after smoothing.
kind: computation-to-proof
field: Variational analysis
status: proved
checked: Codex checked both cover implications and the topology of the strict tests by hand.
source: https://hexagonmath.org/2612.07534v1 §§14.1 and 14.4, Theorems 14.1 and 14.9, pp. 47 and 51–52
found: 2026-12-27
---

## Statement

**PROVED** Take X={0≤g≤J=1_{[−1,1]}, ∫g=1}, optionally even, extended by zero. For y∈[−2,2] let C_{g,k}(y)=∫g(t)(J−k)(t+y)dt, C_g=C_{g,g}, B(g,k)=(C_{g,k}+C_{k,g})/2. Take W a nonnegative trigonometric polynomial of integral one on the period-four circle. Put Q_W(v)=∫ W(y)∫v(t)v(t+y)dt dy, and Q_W⁺ its positive spectral part on mean-zero L² of the source interval with the chosen symmetry. Set L_W(z)=min_{k∈X}∫(2B(z,k)−C_z)W. Then b < min_{g∈X} max C_g iff X has a finite cover by sets of either form, with z,k in X and W allowed to vary,
\[
 Q_W^+(g-z)<L_W(z)-b,\qquad \max B(g,k)<\int C_g W .
\]

## Why it works

**CHECKED** Expansion gives max C_g ≥ L_W(z)−Q_W(g−z). The second test excludes minimizers by moving slightly toward k and expanding the mixed quadratic. Conversely fix g. If max B(g,k)<max C_g for some k, approximate a point mass at a maximizing shift by Fejér densities. Otherwise minimax for k and shift probabilities gives a probability with ∫B(g,k) ≥ max C_g for every k, with equality at g. Smooth it by Fejér convolution. Uniformity in k follows by translating the fixed g or J−g in L¹. Thus L_W(g) approaches max C_g>b. Both tests are weakly open by finite rank and compactness of the translates of a fixed L² function. Weak compactness gives the finite cover.

## Limits

**ARGUED** Restrict the quadratic form before taking its positive part. This existence result gives no feasible rank or number of sets. I did not verify the separate finite numerical certificates.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, worth testing for a fixed-scale variational relaxation of a doubled seam. Seek a compact admissible class and finite-rank bounds on the unfavourable quadratic part. Stop if the required rank grows with the fine lattice or if excluding the relaxed optimizers needs the desired gap. No Wilson reduction obtained.
