---
name: A slow coherence witness from triangular decay chains
does: Prove eventual pair entanglement using only one positive coherence and the decay rates of excited populations.
use_when: Partial transpose isolates a difference between observables obeying separate positive triangular systems.
kind: decay-and-gaps
field: Open quantum systems
status: proved
checked: Codex by hand, witness, seed coefficient, rates and polynomial prefactor
source: https://arxiv.org/pdf/2612.40739v1, §II eqs. (3)–(5) and §IV B eqs. (14)–(16), pp. 2 and 4
found: 2026-12-26
---

## Statement

PROVED. For finite N≥2 identical two-level systems, consider only collective Lindblad decay with jump J₋=Σ_i |g⟩⟨e|_i and dimensionless time τ in units of the inverse decay rate. Start from the N-fold product of √(1−p)|g⟩+exp(iφ)√p|e⟩ with 0<p<1. Every pair has a partial transpose with a strictly negative eigenvalue at all sufficiently large finite τ. A common rotation removes φ.

## Why it works

CHECKED. In the symmetric excitation basis put h_k=k(N−k+1). Entries ρ_{m,n} receive √(h_{m+1}h_{n+1})ρ_{m+1,n+1} and decay at (h_m+h_n)/2, with absent terms zero. All entries stay real nonnegative after phase removal. The singlet in the partial transpose of the pair has eigenvalue μ=R_{SS}/2−R_{ee,gg}, S the symmetric one-excitation state. Tracing out N−2 particles gives R_{SS}/2=Σ k(N−k)ρ_{kk}/[N(N−1)]. All participating populations and their feeders decay at rates ≥N. Integrating the triangular equations from the top bounds them by a polynomial times exp(−Nτ), even with repeated rates.

The r=0 contribution from ρ_{2,0} to R_{ee,gg} has weight 1/√binom(N,2), hence is at least p(1−p)^{N−1} exp(−(N−1)τ). All other contributions are nonnegative. Their omission gives an upper bound for μ that eventually turns negative.

## Limits

No uniform onset time follows. The seed vanishes at the endpoints and phase averaging destroys the witness. Negativity is sufficient. Necessity for N>2 and the short-time and numerical claims were not checked here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. The observable exploits a slower channel, while the pressure test needs suppression of all excited channels with multiplicity. Untested.
