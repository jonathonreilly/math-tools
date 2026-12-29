---
name: Reading a twisted unit equation on fixed-subgroup cosets
does: Extract parity constraints on every coset from a single group-ring equation in characteristic two.
use_when: An involution exchanges off-diagonal factorizations while the diagonal fibres have a geometric meaning.
kind: algebraic
field: Group rings
status: proved
checked: CHECKED by Codex by reversing a pair and identifying each diagonal fibre
source: https://doi.org/10.5281/zenodo.25656483 TwoSided.pdf Theorem E p. 5
found: 2026-12-26
---

## Statement

PROVED. Let τ be an involutive automorphism of a group G, H its fixed subgroup, A finite, a=Σ_{v∈A}v in F₂[G] and a*=Σ_{v∈A}v^{−1}. If a τ(a*)=1 then |A∩uH| is odd for u∈H and even otherwise. In particular if A^{−1}A∩H⊆{1} then a is one group element in H.

## Why it works

CHECKED. Test the coefficient of g=uτ(u)^{−1}. Since τ(g^{−1})=g, vτ(w)^{−1}=g implies wτ(v)^{−1}=g. Off-diagonal pairs cancel. The diagonal condition is τ(u^{−1}v)=u^{−1}v. The last hypothesis allows at most one representative per coset.

## Limits

Uses the actual twisted inverse and characteristic two. Repeated products alone do not imply the equation. For a subgroup of SL₂(C) stable under inverse conjugate transpose, H is the intersection with SU(2).

## Tried on

- Yang–Mills (2026-12-26), CHECKED. On SU(2) itself this involution is the identity and the coset test reduces to total parity. No useful sector separation.
- Kaplansky's unit conjecture over F₂, ARGUED. First check if the proposed inverse is an involution-twisted adjoint. For arbitrary inverse supports the pairing need not exist.
