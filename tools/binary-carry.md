---
name: Changing a compact group law while preserving the Fourier algebra
does: Encode an equivariant linear image in doubling on the dual without changing the crossed product algebra.
use_when: Group invariants must differ while Haar measure and the action on the dual space stay fixed.
kind: algebraic
field: Group algebras
status: proved
checked: Codex checked associativity, lifting, doubling and Fourier inversion by hand.
source: https://hexagonmath.org/2612.07531v1 §4, equations (3)–(7), pp. 8–10
found: 2026-12-27
---

## Statement

**PROVED** For discrete 𝔽₂-vector spaces W,V with actions by a discrete group K and equivariant F: W → V, let Q be the span of w⊗w in W⊗W. On X=V* × Q* (pointwise topology) add the first coordinates λ,λ′ as usual and add to the second-coordinate sum the restriction of (λF)⊗(λ′F) to Q. Let A_F be its discrete character group. Then 2A_F is the image of im F under v ↦ [(λ,q) ↦ (−1)^{λ(v)}]. All group star algebras of A_F ⋊ K over ℤ[i,1/2] agree preserving trace and augmentation.

## Why it works

**CHECKED** The carry is bilinear and symmetric on the spanning squares. This proves the cocycle law, commutativity and exponent dividing four. Fibre translations preserve product Haar probability. A lift of w⊗w is the character i^{λ(Fw)}(−1)^{q(w⊗w)} because the carry cancels the extra sign from adding bits. Its square is the character for Fw. The lifts generate modulo characters of V*, giving equality for doubling. On finite cylinder quotients Fourier inversion needs only fourth roots of unity and powers of two as divisors. It gives the locally constant function algebra on the common space X. The action of K is unchanged. Integrating the identity coefficient gives trace, and summing coefficients at the origin gives augmentation.

## Limits

**ARGUED** The basis of group elements changes. Profinite agreement and property (T) require other arguments which I did not check.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. An algebra with trace alone need not identify a prescribed Wilson transfer element. First test whether its Fourier weight is held fixed.
