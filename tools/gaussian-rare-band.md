---
name: Normal band localization at negative correlation
does: Confine almost all of a rare Gaussian set to a thin slab from a relative noise stability bound.
use_when: The stability is within a fixed factor of that of a half-space of the same small measure.
kind: concentration
field: Gaussian probability
status: proved
checked: CHECKED by Codex on transport reweighting and the entropy coefficient cancellation
source: https://hexagonmath.org/2612.09567v1 pp. 2, 19–28, Theorems 1.1, 3.4 and 3.11
found: 2026-12-28
---

## Statement

**PROVED.** Fix \(-1<\rho<0,\ C\ge1,\ \epsilon>0\). There exist \(L<\infty,p_0>0\) independent of dimension such that for standard Gaussian \(X,Y\) jointly Gaussian with cross covariance \(\rho I\), every measurable \(A\) of mass \(0<p=\bar\Phi(b)\le p_0\) satisfying
\[
 \Pr(X,Y\in A)\le C\Pr(X_1,Y_1\ge b)
\]
has a unit direction \(u\) with \(\Pr(X\in A,\ |b(u\cdot X-b)|>L)\le\epsilon p\). Here \(\bar\Phi\) is the standard normal upper tail and the right-hand probability uses both coordinates above the threshold.

## Why it works

**CHECKED.** If \(T\) transports one standard Gaussian to the conditional law on \(A\) and \(w\) is the joint density relative to independent Gaussians, the stability equals \(p^2 E_\rho[w(TX,TY)/w(X,Y)]\). Jensen keeps a quadratic difference in the exponent. **PROVED.** A first transport bound aligns with the centroid and removes the part well below \(b\). For the retained set first transport transverse coordinates according to normalized fiber masses, then quantiles within fibers. The transverse relative entropy \(D\) costs \(8\rho^2 D\) in the quadratic numerator. The longitudinal second moment returns \(2(\rho^2-\rho)\alpha D\), exactly the same for \(\alpha=-4\rho/(1-\rho)\). The remaining gain controls the fraction below \(b-L/b\). The upper side follows from the tail ratio.

## Limits

A slab is weaker than approximation by a half-space. No uniformity as correlation approaches an endpoint. I did not audit all fiber constants or replay formalizations.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. An ordinary reflection-positive covariance does not provide the fixed negative coupling and Gaussian conditional transport assumed here.
- **ARGUED** Standard Simplex Conjecture (2026-12-28) — worked asymptotically for fixed negative correlation in the source. A multiplicative asymptotic cannot settle equality at fixed cell count.
