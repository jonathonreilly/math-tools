---
name: Local occupation moments from a split pairing kernel
does: Bound every fixed local number moment at the interparticle scale without a global pointwise bound on anomalous correlations.
use_when: A quasi-free state has finite density but a few infrared modes are strongly occupied.
kind: bound
field: Mathematical physics
status: proved
checked: Codex by hand, Fourier split and integral power counting in the pairing graph
source: https://arxiv.org/pdf/2612.40757v1, §2.1, Lemmas 10–11, eqs. (20)–(24), pp. 12–14
found: 2026-12-26
---

## Statement

PROVED for the paper's trial state. CHECKED sufficient hypotheses. On a three-dimensional torus of side L take a centered translation-invariant bosonic quasi-free state with finitely supported momentum data γ_k≥0, |α_k|²≤γ_k(1+γ_k), and L⁻³Σγ_k≤ρ, ρ>0. Here normal and anomalous two-point kernels are the Fourier series of γ and α normalized by L⁻³, and higher moments obey Wick pairing. On any ball B of radius ρ^(−1/3) let N_B be the particle number there. For each integer m≥1 the expectation of N_B^m is bounded by a constant depending only on m. The same holds after a constant coherent displacement of squared amplitude ≤ρ per unit volume.

## Why it works

CHECKED. The normal kernel is bounded by ρ. On γ≤1 the anomalous Fourier coefficients have squared modulus ≤2γ, giving global squared L² norm ≤2ρ by Parseval. On γ>1 their modulus is ≤√2γ, giving sup norm ≤√2ρ, hence local squared L² norm O(ρ) on any translate of B.

Normal ordering expresses moments as sums of factorial moments. Each integrated variable has one creation and one annihilation leg. Bound each ordinary pairing by ρ. The remaining anomalous graph has degree at most two and no loops. Integrating a vertex of degree two costs O(ρ) by Cauchy–Schwarz, degree one costs O(1), isolated costs O(1/ρ). Thus with j vertices and a anomalous edges the integral costs O(ρ^{a−j}), exactly offset by the j−a ordinary pairings. A pair of displaced legs costs at most ρ in place of an ordinary pairing.

## Limits

No uniformity in moment order is asserted. A larger physical ball costs additional volume factors. I did not verify every estimate on the paper's Bogoliubov coefficients.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested. For a Gaussian reference field test the translated local squared kernel bound at physical block size. An ultraviolet divergence or a connected cumulant with more than two unsuppressed legs defeats this argument.
