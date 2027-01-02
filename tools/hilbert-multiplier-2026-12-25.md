---
name: Nullspace amplification by Hilbert multipliers
does: Convert a vanishing weighted mean into independent null vectors or limiting traces using a conditionally negative kernel.
use_when: An energy has low nullity but only approximate zero modes are available on an exhaustion.
kind: rigidity
field: Neumann spectrum and potential theory
status: proved
checked: Codex checked polarization, the trace dimension argument, noncollinearity and the one-link sign by hand.
source: https://hexagonmath.org/2612.07528v1 §§3–6, pp. 3–7 and https://github.com/openai/math/blob/25d68c071b/preprints/Strict-hot-spots-and-absence-of-interior-critical-points-on-smooth-simply-connected-planar-domains-September-24-2026/main.pdf §§2–6 via prior library entry
found: 2026-12-27
---

## Statement

**CITED** Exact form from the earlier library entry. On a compact metric space S with finite nonatomic full-support measure let g be a continuous real vector field, E a positive semidefinite quadratic form on Lipschitz multiples of g, E(g)=0. Assume for real Lipschitz b
\[
 E(bg)=\tfrac12\iint N(s,t)(b(s)-b(t))^2 g(s)\cdot g(t)\,ds\,dt.
\]
Let N be measurable symmetric positive finite off diagonal, K bounded measurable strictly positive. Suppose D(s,t)=K(s)K(t)/N(s,t) off diagonal, zero on it, is conditionally negative (every zero-sum finite quadratic form is ≤ 0) and D ≤ C dist². There is a Lipschitz injective Hilbert map b of squared distances D and Σ_j E(b_j g) = |∫ K g|²/2. If that mean vanishes and the image of {g ≠ 0} has affine dimension at least k, nullity is ≥ k+1.

**PROVED** New application. On every simply connected open planar set of finite positive area, if the infimum of ∫|∇v|²/∫v² over nonzero mean-zero real H¹ functions is attained, every minimizer has nonzero gradient at every interior point.

**CHECKED** Limiting criterion used in that proof. Let T ∈ H^{−1/2} on the circle have at least three support points and belong to a finite-dimensional distribution space V. Suppose b_n are uniformly bounded uniformly Lipschitz Hilbert maps with Gram kernels converging uniformly to that of β. Assume no three distinct images under β are collinear and β is injective. Let Z_n be Hilbert-indexed fields with Σ_j ‖Z_{n,j}‖² bounded, Σ_j E_n(Z_{n,j}) → 0 absolutely convergently for each n, and E_n ≥ −ε_n‖·‖², ε_n ↓ 0. Assume the column maps to the form domains are continuous from the index spaces in the shifted form norm, and traces of ⟨b_n(t),Z_n⟩ tend distributionally to ⟨β(t),β(·)⟩T for each t. If every such bounded sequence of fields with energy tending to zero has all trace limits in V, then dim V ≥ 3.

## Why it works

**CHECKED** Anchor at s₀. The Gram kernel (D(s,s₀)+D(t,s₀)−D(s,t))/2 is positive by balancing the coefficients at s₀. Complete the span. Sum squared coordinate differences by domination with D. Affine independence gives an invertible finite coordinate minor, hence independent multiples in the nullspace.

For the limit apply Cauchy–Schwarz to E_n+ε_n‖·‖². Every bounded column combination has energy tending to zero. Thus all the limiting multiples belong to V. A Lipschitz function killing T vanishes on its support by local division. Any triple annihilating the values of 1 and all ⟨β(t),β(·)⟩ at three support points has zero sum and makes the corresponding combination of β vectors both in and perpendicular to their span. Noncollinearity forces all coefficients zero.

**PROVED** The forcing −Δv_r = μ(u−mean_r u) on smooth inner domains tracks a chosen minimizer u even with multiplicity. The energy sums contain a polarization error bounded by o(1)(1+‖Z_r‖). A trace estimate absorbs it. For limiting noncollinearity use an interior point x approaching the anchor after the exhaustion limit. For any alleged affine dependence, the weighted sum of mixed squared distances is O(|x|(1+|log |x||)) by the Poisson kernel gradient estimate. Boundedness at fixed x kills the cross term in the limit, so the same coefficients annihilate squared norms. On a line this contradicts the Vandermonde determinant. The space of differentiated boundary traces has dimension at most two by the alternating-sign argument.

## Limits

**CHECKED** Atoms of mass p_i subtract Σ p_i²K_i²|g_i|²/2 from the exact identity. An approximate null vector requires control of E(g,‖b‖²g). I did not reprove the mixed Green estimates, trace closure on rough domains or the cited reciprocal inertia theorem. No eigenvalue attainment follows from this result.

## Tried on

- Yang–Mills (2026-12-27) — CHECKED, failed for the direct SU(2) class kernel. For β>0 at 0, π/2, π the conjugacy average of exp(β Re tr(UV*)/2) has middle entry s = sinh(β)/β and middle-to-end entries one. The entrywise reciprocal on the normalized symmetric endpoint vector and middle vector has determinant 2(cosh(β)/s−1)>0 since (β cosh β−sinh β)′ = β sinh β. It has two positive directions. Even with K_i equal to the middle row entries, the zero-diagonal ratio test on (1,−2,1) gives 2(exp β−4s)>0 for β ≥ 2. See the library’s reciprocal-resolvent.md. Blocked spatial kernels remain untested.
- Hot spots (2026-12-27) — PROVED by the paper for this planar attained case. ARGUED, for other geometries first test the mixed reciprocal inertia and low trace dimension.
