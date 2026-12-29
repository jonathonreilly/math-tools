---
name: Conditional grid maxima with random normalizers
does: Control a continuum of scale increments without spending a fixed power on the parameter dimension.
use_when: High conditional moments are available relative to a random past bound with few unconditional moments.
kind: concentration
field: Random measures and harmonic analysis
status: proved
checked: Codex checked the moment order, interpolation and projection exponent by hand.
source: https://hexagonmath.org/2612.07530v1 §3, pp. 4–5 and §4, equation (4)
found: 2026-12-27
---

## Statement

**PROVED** for line integrals. **CHECKED** Let 0<s<1. On a compact parameter set take a deterministic mesh s^N with ≤ C s^{−dN} nodes. Suppose past-measurable A_i ≥ 0 bound the conditional L^B norms of continuous random F at nodes by C_B A_i for arbitrarily large fixed B. If E Lip(F) ≤ C s^{−m}, then
\[
 E\sup|F| \le C_B C^{1/B}s^{-dN/B} E\max_i A_i + C s^{N-m}.
\]
The same nodal term holds with maximum replaced by any deterministic monotone norm of the node vector on both sides. Interpolation to a continuum norm then needs its own error bound.

## Why it works

**CHECKED** Divide only at nodes, setting zero on A_i=0 since the conditional moment forces F_i=0 there. Bound the conditional moment of the largest ratio by the sum and pull out the past norm before taking expectation. Interpolate F itself. Choose N first for the desired additive accuracy, then B>dN/ε. No inverse moment of A_i is used.

**PROVED** Three colours make line segments of length s independent within each colour given previous bands. Conditional square summation, then ℓ² ≤ ℓ^p for 1<p≤2 and Jensen, cost s^{p−1} times a line integral of the pth power of the old density. Sum over offsets before maximizing direction. **CHECKED** A Gaussian moment of size s^{−γ²p(p−1)/2} leaves exponent (p−1)(1−pγ²/2)/p before ε.

## Limits

**ARGUED** C_B may grow arbitrarily with fixed B. Exponentially many tests, a derivative cost growing with B in the interpolation step, or unavailable high conditional moments can destroy the estimate. I did not verify the full finite-range construction.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, worth testing for a fixed-dimensional family of coarse boundary sources. Check conditional centred band moments at unbounded fixed orders before gridding. A separate test per microscopic boundary assignment makes the grid exponential. No control of the trace tail or abelian distinction yet. Open.
