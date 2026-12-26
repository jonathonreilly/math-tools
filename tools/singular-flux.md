---
name: Scattering zeros at a singular matching condition
does: Separate a transmission zero from a real pole even where the current identity loses its multiplier.
use_when: Two real trace maps share a vanishing determinant factor and ordinary flux cancellation divides by zero.
kind: comparison
field: Wave scattering
status: proved
checked: CHECKED the range argument and the opposite-current contradiction by hand.
source: https://arxiv.org/pdf/2612.40304v1 §III.A (25)–(29) and Appendix A.2–3 (A13)–(A15), pp. 5 and 15
found: 2026-12-26
---

## Statement

**PROVED** in reduced form. At a fixed real frequency let two complex Cauchy data $z_\pm\in\mathbb C^2$ obey $B_+ z_+=B_-z_-$ with real two-by-two maps of determinant $c_\pm P$, $c_\pm>0$. Suppose the outgoing and ingoing homogeneous modes carry opposite strict signs of $J(z)=\Im(\bar z_1 z_2)$ whenever their amplitudes are nonzero. Assume zero data leave no internal homogeneous mode. When $P=0$ require that in some real nonsingular choices of input coordinates the two maps have invertible difference. Then the outgoing homogeneous system is injective, including at $P=0$. If the square scattering system depends smoothly on frequency and its transmission numerator is a nonvanishing smooth multiple of $P$, a simple zero of $P$ gives a simple transmission zero.

## Why it works

**CHECKED.** For $P\ne0$, $J(Bz)=\det(B)J(z)$ forces both currents to vanish. At zero, invertibility of the difference forces the sum of the two images to have dimension two. Both are lines, so the common value vanishes. Each datum lies in the complex span of a real vector and again has zero current. Real coordinate changes preserve vanishing. Cramer's rule now separates numerator from denominator.

**PROVED.** The paper first factors the exterior Wronskian out of the numerator. In proper frequency squared the remaining monic quadratic has negative constant term, hence exactly one positive simple root. I did not rederive the fluid junction coefficients.

## Limits

Equal range lines defeat the argument. For example two copies of $\operatorname{diag}(1,0)$ match $(1,i)$ and $(1,-i)$ despite opposite currents. Complex trace maps need a new flux identity.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. Euclidean positive transfer has no pair of radiation conditions with opposite strict currents. Pole exclusion alone would also miss a continuum accumulating at zero.
