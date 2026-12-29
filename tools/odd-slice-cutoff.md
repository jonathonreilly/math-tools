---
name: Odd-slice amplification of a Haar projection estimate
does: Convert a one-link polynomial approximation into an operator norm bound on a whole transfer spectral window.
use_when: Conditional integration factors on alternating slices and the physical norm is a reflection quotient.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: CHECKED by Codex by hand for the reflection insertion, odd-slice moment and spectral inversion. Finite-time SU(2) adaptation recorded separately.
source: https://doi.org/10.5281/zenodo.25656942 §§2–4, pp. 4–8, Lemma 2.1 and Prop. 4.1
found: 2026-12-26
---

## Statement

PROVED. Use SU(3) Wilson weight \(\exp(\beta\Re\operatorname{tr} U_p/3)\) per plaquette in four dimensions, \(\beta>0\), infinite integer time. Space is the cubic torus of side ≥3 in its vacuum chain, or the infinite lattice with a gauge-invariant Gibbs law stationary and reflection invariant in time and site-reflection positive on gauge invariants. Let S be the self-adjoint one-step contraction in the reflection Hilbert space (finite space transfer divided by its top eigenvalue). On N spatial links B at time zero let \(P\) retain all coefficients with \(p+q<n\) per link, integral \(n\ge1\). For \(b\ge0\),
\[
 \|(I-P){\bf1}_{[e^{-b},1]}(S)\|\le
 \min(1,2e^{b+3\beta}\sqrt N (9\beta/8)^n/n!).
\]
No isolation or dimension assumption on the window.

## Why it works

PROVED. For one link split its conditional weight as \(D_-D_+\) with four half spatial and one whole temporal weight on each side. Insert a Haar projection \(\Pi\) as \(D_+^{-1}\Pi D_+\) on forward representatives. Moving the Haar operator across the conditional integral gives its adjoint for the reflection form. Write Q for the complementary physical projection. Each log weight ranges in \([-3\beta/2,3\beta]\). Interpolate the exponential at n rescaled Chebyshev zeros. The monic nodal sup is \(2(9\beta/8)^n\), so both Haar residuals have norm ≤ \(d=2e^{3\beta}(9\beta/8)^n/n!\).

CHECKED. In \((SQS)^m\) a cylinder and its translate by 2m avoid the m marked copies at odd times. No plaquette touches two. Each conditional insertion is
\[
 \frac{\langle(I-\Pi)D_-,(I-\Pi)D_+\rangle}{\int D_-D_+}.
\]
Jensen makes the denominator ≥1 since each trace has zero Haar mean. Thus the positive moment is bounded by \(\|F\|_\infty^2 d^{2m}\). Any spectral mass above \(d^2\) would violate this as m grows. Density yields \(\|QS\|\le d\). Sum squared errors of commuting projections, then invert S only on the window at cost \(e^b\).

## Limits

A window norm alone does not bound a partition trace with unbounded multiplicities. No claim that the estimate controls an energy gap. At fixed n it becomes trivial as β grows. CITED representation input is that degree <n in entries and conjugates lies in the retained band. I did not reconstruct the infinite-volume Gibbs limit.

## Tried on

- Yang–Mills mass gap (2026-12-26). CHECKED by hand for a finite trace variant in the accompanying coverage report. Use SU(2), \(2j<n\), and grow n until the two-volume log error is below the remaining margin. A growing cutoff kills any fixed-state implementation. The remaining finite trace estimate is open and must use more than local approximation to exclude U(1).
