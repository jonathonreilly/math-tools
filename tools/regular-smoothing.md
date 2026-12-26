---
name: Energy approximation using relative ball masses
does: Approximate a finite-energy probability by measures with stronger energy exponents on the same rough support.
use_when: Pushing forward an extremizer loses integrability but small-ball averages stay on the allowed set.
kind: comparison
field: Potential theory
status: proved
checked: Reader checked near and far domination and the order of limits. Quantitative motion estimates not checked.
source: https://arxiv.org/pdf/2612.40132v1 §2, Lemma 2.11 and Propositions 2.10 and 2.12, pp. 10–11
found: 2026-12-26
---

## Statement

PROVED. Let E⊂ℝᵈ be compact of positive diameter with finite full-support σ such that \(\sigma(B(x,2r))\le D\sigma(B(x,r))\) for x∈E, r>0 and \(\sigma(B(x,r))/\sigma(B(x,R))\le A(r/R)^q\) for 0<r≤R≤diam E. For any probability μ with finite \(I_s=\iint |x-y|^{-s}d\mu(x)d\mu(y)\), 0<s<q, replace each mass at x by the normalized restriction of σ to B(x,ε). The resulting μ_ε has bounded density relative to σ, finite I_t for all 0<t<q and \(I_s(\mu_\varepsilon)\to I_s(\mu)\).

## Why it works

CHECKED. For fixed ε compactness bounds all denominators below. Annuli give \(\int_{B(u,R)}|u-v|^{-t}d\sigma(v)\le C_t R^{-t}\sigma(B(u,R))\) since q>t. For |x−y|≥4ε, averaged s-kernel ≤\(2^s|x-y|^{-s}\). Otherwise for u in the first ball the second sits in B(u,6ε) of mass ≤D⁴σ(B(y,ε)). The annular bound gives O(ε⁻ˢ), dominated by a constant times the original kernel. Use ε<diam E/16. Dominated convergence works since finite energy excludes atoms.

## Limits

The density bound need not be uniform in ε. For maps close to identity satisfying |h(x)−h(y)|≥c|x−y|^β uniformly, take the motion limit at fixed ε with sβ<q before removing smoothing.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. For a growing-dimensional boundary the factor D⁴ is already a cutoff hazard.
