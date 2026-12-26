---
name: Localizing a surface twist to one Steinberg symbol
does: Compute the change of a surface class under a diagonal centralizer twist from its eigenvalues alone.
use_when: Two representations differ by conjugation on one side of a cut and the desired invariant pairs with a two-cycle.
kind: algebraic
field: Algebraic K-theory and character varieties
status: proved
checked: Codex by hand, separating-chain sign and diagonal cocycle value
source: https://arxiv.org/pdf/2612.40715v1, §6, Lemmas 6.1–6.2, pp. 37–39, Cor. 6.3
found: 2026-12-26
---

## Statement

PROVED. In the separating case let Σ be a closed oriented surface of genus ≥2 and ρ a representation of its fundamental group into SL₂(F) over a characteristic-zero field. Let a separating oriented simple loop γ have holonomy D=diag(q,q⁻¹) in a chosen basis with q²≠1. Keep the side with oriented boundary −γ fixed and conjugate the side with boundary γ by S=diag(s,s⁻¹), s∈F×. For η the image of the fundamental class in stable K₂(F) under ρ then stabilization, the new class minus the old is 2{q,s}, with { , } the Steinberg symbol. The source also treats a nonseparating cut with a specified crossing convention.

## Why it works

CHECKED. Split the cycle into two chains. Inner conjugation differs from identity by ∂H+H∂. Only H on the boundary of the changed chain remains, giving [D|S]−[S|D] since S commutes with D. CITED. The cocycle of §6 on (g,h) is {x(gh)/x(h),x(gh)/x(g)}, x the lower left entry if nonzero and otherwise the lower right. Thus the two terms give {q⁻¹,s⁻¹} and its reversal, accounting for the factor two. Reversing the changed side reverses the sign.

## Limits

Requires the eigenbasis over the working field. Descent and division by two are separate issues. I did not verify the nonseparating collar signs, the skein embedding or its normalization at the root of unity.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Untested. A cut in flat SL₂ data gives an exact boundary invariant, but there is no order on these symbols bounding a positive transfer trace. No direct use seen.
