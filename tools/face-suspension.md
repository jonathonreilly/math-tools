---
name: Suspending nonprincipal faces by line bundles
does: Realizes the relative cohomology of a curve path pair as an explicit projector summand of ordinary cohomology on a smooth variety.
use_when: A comparison theorem accepts ordinary cohomology but the desired periods come from paths with several boundary faces.
kind: construction
field: Algebraic geometry and periods
status: proved
checked: CHECKED by hand here for the local Jacobian, face contractions, projector and degree shift over the complex numbers. Integral and arithmetic realization comparisons were not checked.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L15216-L15287 (§24, relative path presentation and simultaneous suspension)
found: 2026-12-27
---

## Statement

**PROVED.** Let \(X\) be a smooth affine curve over \(\mathbb Q\), \(a\ne b\) rational points, \(d\ge1\). In \(B=X^d\) take the \(d+1\) faces \(D_i\) given by \(x_1=a\), the successive equalities \(x_i=x_{i+1}\), and \(x_d=b\), and write \(D=\bigcup D_i\). Let \(s_i\) be the canonical section of \(\mathcal O(D_i)\). Over \(B\) impose all equations \(u_i v_i=s_i\), with \(u_i\) scalar and \(v_i\) in that line bundle, obtaining \(Z\). Let \(e_i\) replace just this pair by \((1,s_i)\), and \(e=\prod_i(1-e_i^*)\). Then \(Z\) is smooth and in rational cohomology
\[
 eH^{2d+1}(Z)\simeq H^d(B,D)(-d-1).
\]
The Tate twist records \(d+1\) torus factors. Over the complex numbers one may ignore it when considering just vector spaces.

## Why it works

**CHECKED.** Any intersecting subset of faces is a forest of chains with at most one fixed endpoint per chain. Hence its differentials are independent. Only equations with both \(u_i,v_i\) zero require a base differential in the Jacobian. The retractions commute. Over an intersection containing face \(i\), \(u_i v_i=0\) contracts through the origin to \((1,0)\), so \(1-e_i^*\) kills that cohomology. The finite closed cover and idempotence kill the entire boundary contribution.

In the relative pair one may remove all \(u_i=0\). Locally at a face intersection trivialize the bundles and use the vanishing \(s_i\) as part of the coordinate system. Scale those \(v_i\) and the corresponding base coordinates to zero together, fixing \(u_i\). This contracts into the inverse boundary and works also on the open part, so both relative complexes have zero local cohomology there in the sense of stalks over the base. Away from the boundary they agree. With all \(u_i\ne0\), the pair becomes \((B,D)\times(\mathbb G_m)^{d+1}\), and the projector keeps degree one from every torus coordinate. This gives the shift.

**CITED.** §24 combines the face suspension in [OddZetaPeriods], Lemma 3.3, with the line-bundle construction in [PeriodOrbit], Lemma 8.1. Deligne–Goncharov and the companion *Periods, heights and regulators* [IV], §8 supply the preceding path-module presentation. The result prepares a compatible ordinary presentation for the [orbit argument](disjoint-weights.md).

## Limits

**CHECKED.** The local equations need not be global functions. A failure of transversality can make \(Z\) singular at simultaneous zero pairs. Coincident endpoints already break the independence argument. Compatibility of integral subquotients requires additional saturation choices.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), no direct use seen.** A Wilson integral needs metric and size information, which this cohomological summand does not preserve.
- **ARGUED · Grothendieck period conjecture (2026-12-27), untested.** For iterated integrals on curves, test whether the period statement can be restricted to the displayed ordinary summand. A collision of imposed faces requires a new resolution first.
