---
name: Reselecting heavy sets after removing independent bumps
does: Obtain simultaneous lower bounds for many zero mean tests without biasing their random signs.
use_when: The locations of large masses depend on the same randomness needed for anti-concentration.
kind: concentration
field: Gaussian multiplicative chaos
status: proved
checked: Codex checked the conditional selection and shifted fourth moment by hand.
source: https://hexagonmath.org/2612.07530v1 §5, pp. 7–9, equation (5)
found: 2026-12-27
---

## Statement

**PROVED** in the projection argument. **CHECKED** A finite version uses a random finite measure μ = exp(γΣ Z_i h_i) μ₀, γ>0, disjointly supported nonnegative bounded deterministic bumps h_i ≥ h > 0 on cores C_i, and independent standard Gaussians Z_i independent of μ₀. Select indices using μ₀ only with μ₀(C_i) ≥ a > 0. Partition them by this same information into k nonempty bins of sizes m_j in [m,2m]. Take bounded tests fixed by μ₀, equal to one on their bin’s selected supports and zero on the other selected supports. Except with conditional probability ≤ exp(−c k), at least c k of the integrals against μ have modulus ≥ c a sinh(γh)√m. Here c > 0 is universal. The bound also holds after fixing unselected coefficients.

## Why it works

**CHECKED** Conditional on magnitudes, each bin gives a constant plus a sum of independent signs with coefficients ∫sinh(γ|Z_i|h_i)dμ₀. With uniformly positive probability a fixed fraction have |Z_i|≥1 by the binomial second moment. The shifted sum has fourth moment ≤ three times the square of its second moment by expansion. Paley–Zygmund on its square gives constant success probability despite any shift. Bins are independent before exposing magnitudes, conditional on the remainder and discarded coefficients. Apply a binomial tail bound.

**PROVED** The original heavy disks show feasibility only. A uniform O(√log(1/r)) Gaussian maximum costs an arbitrarily small power of r. Reselect a first feasible separated family using μ₀ alone. Split projected bins by residue for isolation and dyadic size for comparability. Union bound over directions and colours including feasibility for each colour.

## Limits

**ARGUED** Conditioning on the winning colour or on the original large masses can reveal signs. A decreasing bump height changes the lower bound. The thickness and dispersion input uses local dimensions cited in the paper and a separate tube estimate, neither checked here.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested as a way to falsify uniform cancellation of localized source responses. Check that disjoint perturbations have a common sign response and are conditionally independent. A gauge symmetry forcing zero response or an interaction across supports kills that construction.
