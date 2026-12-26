---
name: An occupancy cutoff inside a unitary pair dressing
does: Preserve entropy and bound integrated local moments along a short-range correlation transformation.
use_when: A number-conserving approximation controls total density but could pile particles into one region.
kind: multiscale
field: Dilute quantum gases
status: proved
checked: Codex by hand, cutoff commutation, exponent budget and Gronwall implication
source: https://arxiv.org/pdf/2612.40757v1, §2 eq. (18), Remark 9, Lemma 12 eqs. (25)–(26), §4 Lemma 19
found: 2026-12-26
---

## Statement

PROVED for the trial state of §§1–2. The following states the local-moment step with its analytic input explicit. On a three-dimensional periodic box of side L write a_x for the bosonic annihilation field, N_R(w) for the particle count in a radius-R ball and n(w)=∫χ((w−x)/ℓ)a_x* a_x dx. Let χ and scalar Θ be smooth cutoffs between zero and one equal to one inside the unit ball and zero outside radius two. Put ℓ=ρ^(−1/3), l=ρ^(2ε−1/3), 0<ε<1/15, 0<δ<2/9−10ε/3, for sufficiently small ρ>0 and L large compared with ℓ. Use
$$D=-\tfrac12\int \Theta(\rho^\delta n((x+y)/2))\eta(x-y)\tau(x-u)\tau(y-v)
 a_x^*a_y^*a_u a_v\,dx\,dy\,du\,dv.$$
Take real even kernels supported within 2l and l respectively, with ‖η‖₂=O(l^{1/2}), ‖τ‖₂²=O(l⁻³). The paper uses η equal to a truncated scattering defect and τ a compactly supported moment-canceling mollifier.

Assume a well-defined number-preserving unitary exp(s(D−D*)), initial state with uniformly bounded local moments on ℓ-balls, and the Lemma 12 form estimate for F_p=∫⟨(n(w)+10)^p⟩_s dw along its conjugation of the state,
$$|F'_p|\le C_p \|\tau\|_2^2\|\eta\|_2\ell^{3/2}\rho^{-3\delta/2} F_p.$$
Then entropy is unchanged and ∫⟨(N_{Cℓ}(w)+10)^p⟩_s dw≤K_{C,p}L³ for every fixed C>0, integer p≥1 and 0≤s≤1, uniformly in ρ,L.

## Why it works

CHECKED. All four positions lie in the flat region of the same counting weight. The commutator coefficient is 1+1−1−1=0. Hence the cutoff can move through the monomial and bounds occupation on nearby half-radius balls on its support. PROVED. In (25) expand the power commutator, move the number factors through the fields, and use the cutoff on the other three legs in Cauchy–Schwarz. This gives the displayed input. CHECKED. Its scale is l^(−5/2)ℓ^(3/2)ρ^(−3δ/2)=ρ^(1/3−5ε−3δ/2), a positive power. Gronwall and covering by finitely many ℓ-balls give the assertion. Unitary conjugation preserves the density matrix spectrum.

## Limits

I checked the implication and scaling, not the unbounded-operator estimates, scattering expansion or final thermodynamic optimization. A typical occupation of order one is essential. The moment bound is spatially integrated. It permits errors proportional to volume.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Failed as a direct transfer. A unitary conjugation leaves the partition trace unchanged, and independent extensive variational errors are too large. A use would need a common transformation with cancellation on the two tori.
- Dilute Bose gas near the transition (2026-12-26). ARGUED. Test whether the same local moments hold for the interacting Gibbs state for a matching lower bound. Trial-state control alone cannot supply them.
