---
name: Subtracting a perturbation at a barrier maximum
does: Compares scattering to an energy-shifted exact reference with error smaller than the first correction.
use_when: An absolute semiclassical remainder swamps the effect and the reference frame grows at one point.
kind: comparison
field: Semiclassical analysis
status: proved
checked: Codex checked the variation-of-constants integral, order of limits and bias minimization
source: https://hexagonmath.org/2612.05848v1 §§3–4, equations (3)–(4), pp. 2–4
found: 2026-12-22
---

## Statement

PROVED · Transfer step, with the analytic inputs made explicit. Compare \(-h^2u''+(V_0+h^2W)u=Eu\) with \(V_0\) at \(E'=E-h^2W(0)\), \(E=V_*+hs\), \(s\) in a fixed compact set. Use real potentials and Lipschitz \(W\) near 0. Suppose a reference current frame in \((u,hu')\) consists of a solution and its conjugate with determinant of modulus 2 and \(|u(x)|\le C(|x|+\sqrt h)^{-1/2}\) near 0. Assume bounded reference port transfer, and at each fixed cut \(\pm\delta\) the two current bases and their inverses are bounded there and agree modulo diagonal phases to \(O_\delta(h^2)\). Then the reflection probabilities satisfy
\[
 R_W(E,h)=R_0(E',h)+o(h)
\]
uniformly, using unit current and a transmission denominator of modulus at least one. If \(R_0(V_*+hs,h)\to G(s)\) in local \(C^1\), the correction to \(R_0(E,h)\) is \(-hW(0)G'(s)+o(h)\).

## Why it works

CHECKED · Conjugating the lower left perturbation by the frame costs at most \(Ch|W(x)-W(0)||u(x)|^2\). The factor \(|x|\) makes its integral at most \(C'h\delta\), uniform in the cut. Gronwall gives \(O(h\delta)+O_\delta(h^2)\). Divide by \(h\), let \(h\) vanish **before** shrinking the cut. For two residuals with one adjustable additive bias the minimum maximum norm is half their difference in absolute value, attained by centering their midpoint. A nonzero common slope lets the paper implement that shift.

## Limits

Freezing fails at a jump. Without the subtraction, the same estimate loses a logarithm. CITED · The Weber comparison supplies the reference asymptotics. I did not audit its differentiated error, metric construction or far-field wave normalization.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open as a comparison strategy. Interpolate both Wilson tori at identical coupling and subtract the same infinite-volume local insertion before estimating the remainder. The bulk cancels exactly. Test for a scale-summable bound on the remaining insertion times \(D^4\), including winding terms. A merely uniform per-plaquette error fails. A group-dependent control on those tails is missing.
