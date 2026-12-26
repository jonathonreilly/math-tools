---
name: Jet interpolation by scaling and a second cover
does: Upgrade very free point interpolation on the projective line to prescribed jets with arbitrarily positive tangent splitting.
use_when: Jets contract to their values and the inverse rescaling can be interpolated by a global self-map.
kind: construction
field: Algebraic geometry
status: proved
checked: Codex by hand, restriction surjectivity, inverse jet scaling and degree bound
source: https://arxiv.org/pdf/2612.40710v1, Cor. 1.3, proof p. 9
found: 2026-12-26
---

## Statement

PROVED. Over an algebraically closed field, let U be smooth quasi-projective and suppose a very free map from the projective line exists through any finite prescribed list of values at distinct points. For any nonempty finite subscheme F of the line, morphism τ from F to U and integer m≥1, there is an extension g with every line summand of g*TU of degree ≥m.

## Why it works

CHECKED. Choose infinity outside F. Scale each local coordinate t by c to define μ_c on F. Every μ_c extends to a polynomial self-map of any degree e≥length F by interpolation modulo the defining polynomial plus a multiple fixing the leading term. Precompose a very free interpolant to the values by such a lift of μ₀. Each tangent summand now has degree ≥length F, so twisting by −F kills H¹. CITED. Smoothness of restriction at this map and openness of ampleness put τ∘μ_c in the image of very free maps for some nonzero c. Precompose that map by a lift of μ_{1/c} of degree ≥max(m,length F). The prescribed jets return and each positive degree multiplies by the cover degree.

## Limits

The inversion is on F only. A positive-genus source may lack the needed high-degree self-maps. Smoothness of the Hom schemes was not independently reconstructed.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No application seen. The step uses algebraic source self-maps, with no uniform estimate on transported norms. Untested.
