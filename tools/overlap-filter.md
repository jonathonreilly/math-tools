---
name: Nonnegative filters on replica overlaps
does: Preserves positivity of covariances of spin products under arbitrary nonnegative reweighting by the overlap.
use_when: A replica event is essential but lacks monotonicity.
kind: comparison
field: Ferromagnetic Ising models
status: proved
checked: Codex checked the conditioning, extended it to sign monomials and constructed the SU(2) counterexample.
source: https://hexagonmath.org/pdf/2612.07009v1#page=4, Lemma 2.2
found: 2026-12-25
---

## Statement

PROVED (Goel). Let $\sigma,\tau$ be independent copies of the zero-field critical nearest-neighbour Ising model on a finite free box of $\mathbb Z^3$. Write $\sigma_X=\prod_{i\in X}\sigma_i$. For any subsets $X,Y$ and any nonnegative function $F$ of the pointwise product,
\[
 \mathbb E[(\sigma_X-\tau_X)F(\sigma\tau)(\sigma_Y-\tau_Y)]\ge0 .
\]
CHECKED. This extends to any finite sign system with mass proportional to $\exp\sum_A J_A\sigma_A$ and $J_A\ge0$.

## Why it works

CHECKED. Given $\omega=\sigma\tau$, the remaining spin law has couplings $J_A(1+\omega_A)\ge0$. The two differences contribute $(1-\omega_X)(1-\omega_Y)\sigma_{X\triangle Y}$. Expand each exponential into a positive scalar times $1+\sigma_A\tanh[J_A(1+\omega_A)]$. Summing against independent uniform signs kills unpaired monomials and leaves nonnegative terms.

## Limits

CHECKED. Both the character identity and nonnegative couplings matter. The filter may depend arbitrarily on the overlap alone. The argument gives no decay rate.

## Tried on

- Yang–Mills (2026-12-25) — CHECKED, worked for a sign plaquette ferromagnet and failed for general Wilson traces. Independent Haar SU(2) petals $U,V$ have $\operatorname{Cov}(\operatorname{tr}(UV)/2,\operatorname{tr}(UV^{-1})/2)=-1/8$ by the four equal quaternion variances. Already $F=1$ fails. Test the signs of the conditional plaquette couplings in a proposed smaller cone.
