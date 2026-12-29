---
name: Turning an algebraic conflict graph into orthogonal states
does: A negative Galois-conjugate inner product gives low-dimensional orthogonal projectors with improved common domination weights.
use_when: All conflicting pairs in an algebraic spherical configuration share one inner product.
kind: construction
field: Quantum control and spherical codes
status: proved
checked: CHECKED by Codex by deriving the lift and the strict weight gain algebraically
source: https://doi.org/10.5281/zenodo.25655941 §2 pp. 2–3, equations (12)–(15)
found: 2026-12-26
---

## Statement

PROVED. Let unit vectors e_i in dimension d have entries in a real number field. Suppose under a single real embedding all designated conflicting pairs have inner product −s, s>0. Denote the embedded vectors by e′_i. Set h=s/(1+s), v_i=(√h,√(1−h)e′_i), P_i=v_iv_i*. For 0<l<1 let ρ=diag(l,(1−l)I_d/d). Then P_iP_j=0 on conflicts, and the largest common w with wP_i≤ρ individually is
\[
w=(h/l+d(1-h)/(1-l))^{-1}.
\]
It exceeds 1/(d+1) whenever l lies strictly between h and 1/(d+1).

## Why it works

CHECKED. Conjugation preserves unit length and the new conflicting dot product is h−s(1−h)=0. Conjugate the domination inequality by ρ^{-1/2}. It is rank one and its eigenvalue is the reciprocal weight above. Multiplying the comparison with d+1 by l(1−l) gives the sign of (l−h)((d+1)l−1).

PROVED example. Take d=4, τ=(1+√5)/2, η=τ−1. Use the signed axes, all sign choices on (1,1,1,1)/2 and all even permutations with independent signs of (0,1,τ,η)/2. Among these 120 points the conflicts at inner product τ/2 become −η/2 under √5↦−√5. Thus h=√5−2, l=21/100 gives total individual weights above 24.

## Limits

These are separate domination inequalities, not a joint measurement summing to a state. The Gaussian policy and the unrestricted converse require further estimates. I did not audit the entire rare-event asymptotics.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use seen. A weight-preserving real embedding of a finite conflict configuration supplies no field dynamics.
- Spherical coding and entanglement-assisted packing, ARGUED. Check if all short distances map to the same negative inner product. Two different images kill the one-coordinate lift.
