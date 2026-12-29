---
name: Two-sided Gaussian covariance completion in local charts
does: Compare Gaussian fields by adding independently sampled smooth corrections to both laws.
use_when: A signed covariance difference is smooth after rescaling near the boundary but need not be positive.
kind: comparison
field: Gaussian free fields
status: proved
checked: Codex checked the frequency weights and covariance signs by hand.
source: https://hexagonmath.org/2612.07530v1 §2, Lemma 2, pp. 2–3
found: 2026-12-27
---

## Statement

**PROVED** in Whitney squares. **CHECKED** Let two centred Gaussian fields have covariance difference T = G−K. Assume T has a real symmetric chart expansion Σ t_{im,jl} φ_{im}(x)φ_{jl}(y), indices m,l ∈ ℤ². Supports in chart i have bounded overlap in i, are locally finite and have scale a_i > 0. For each k assume |a_i^k D^k φ_{im}| ≤ C_k(1+|m|)^k. Let |t_{im,jl}| ≤ C_N b_{ij}(1+|m|+|l|)^{−N} for every N, b nonnegative symmetric bounded as an ℓ² operator. There are centred smooth Gaussian corrections Z,U, independent of the respective input fields X of covariance K and Γ of covariance G, such that X+Z and Γ+U have identical laws. If overlapping scales are comparable, both corrections have uniformly bounded variances of every scaled derivative on each chart.

## Why it works

**CHECKED** Let e_j be the supremum of |t|/b over pairs with frequency sum at least j, ignoring zero b. Scale features by w_m = (e_{floor(|m|)}+exp(−|m|))^{1/4}. Their product dominates √(|t|/b). The divided coefficients define a bounded self-adjoint A by domination with b times a rapidly decreasing frequency kernel. The scaled feature vector Φ has bounded scaled derivatives in ℓ². Thus T=⟨Φ,AΦ⟩. Use independent Gaussian linear functionals on √C Φ and (CI−A)^{1/2}Φ for C>‖A‖. Then K+C⟨Φ,Φ⟩ = G+⟨Φ,(CI−A)Φ⟩ as kernels. Local Sobolev bounds give smooth versions.

## Limits

**PROVED** For planar Whitney squares the paper takes b_{ij}=a_i a_j/(|c_i−c_j|+a_i+a_j)² with centres c_i and Schur weights a_i^σ, 0<σ<1. **ARGUED** Ordinary local smoothness does not supply the array bound. I did not audit the boundary Green derivative estimates. This is equality after adding noise, with no inverse coupling supplied.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested for comparing Gaussian parts of two regulators. Check the rescaled covariance array including zero modes. Even success leaves the nonlinear action and pressure changes uncontrolled.
