---
name: Damped denominator clearing on a punctured Fourier grid
does: Recover an interior rational value from exponentially accurate root samples without paying the full denominator norm.
use_when: Bounded powers of many different factors 1−z^d make ordinary clearing too expensive.
kind: bound
field: Inverse problems and analytic combinatorics
status: proved
checked: Codex checked the disk norm, degree, missing sample and downward induction by hand.
source: https://hexagonmath.org/2612.07525v1 §3.1, equations (6)–(7), pp. 4–5
found: 2026-12-27
---

## Statement

**PROVED** in the coefficient extraction. **CHECKED** Fix B,C,c > 0 with B integral. Let n be prime, M = floor(δ√n). Let U be rational, denominator dividing ∏_{d≤M}(1−z^d)^B, numerator degree ≤ CM². Suppose |U(ζ)| ≤ n^C exp(−cM) at all nontrivial nth roots. For sufficiently small fixed δ > 0 and each fixed x in (0,1), |U(x)| ≤ C_x exp(−cM/2) for large n. The same holds for a fixed triangular system of these sample bounds with U_j replaced by U_j plus fixed linear combinations of (z∂_z/n)^s U_h for h > j and bounded orders s.

## Why it works

**CHECKED** Clear with V = ∏_{d≤M}[(1−z^d)Σ_{r=0}^{l−1}(τ z^d)^r]^B. Choose τ < 1 near one and then l large so [2(1+τ^l)/(1+τ)]^B ≤ exp(c/4). The maximum modulus bound for (1−w)/(1−τw) follows by squaring on the unit circle. Thus ‖V‖∞ ≤ exp(cM/4) there, while V(x) ≥ ∏_{d≥1}(1−x^d)^B > 0. Degree of VU is at most CM²+BlM(M+1)/2 ≤ n−2 by choosing δ last. The missing sample at 1 costs at most n−1 times the other maximum by the vanishing Fourier coefficient n−1. Inversion costs at most twice that other maximum per coefficient. For the triangular form start at the last row. Polynomial derivatives cost only powers of n, as do logarithmic derivatives of V at the roots since |1−ζ^d| ≳ 1/n. Apply the product rule and descend.

## Limits

**ARGUED** This needs exponentially small errors before clearing. The paper gets them by isolating a single length-n gap, discarding gaps beyond M in a fixed surrounding window. No analytic continuation through the unit circle is needed. I did not verify all averaged singular expansions.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested for rational character recursions. Count degrees after clearing and locate every pole first. A continuous transfer spectrum or multiplicities growing with the cutoff defeats the fixed B argument.
