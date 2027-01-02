---
name: Simultaneous descent by transverse local lines
does: Drops two dual Selmer dimensions together while protecting a marked class.
use_when: A local change can make both old localization maps onto lines and has transverse replacements.
kind: local-to-global
field: Arithmetic geometry
status: conditional
checked: CHECKED by the reader for the annihilator calculation and last parity implication, not the prime choices.
source: https://github.com/elliotglazer/cubic-rational-solubility/blob/3dbb8cdfbc3a904d3e6630cfb79b9e2b65cc8150/output/pdf/cubic-cyclic-covers-draft-B.pdf §4 Lemma 4.1 and Proposition 4.2, §5 pp. 5–6
found: 2026-12-26
---

## Statement

PROVED linear step. Let finite-dimensional spaces $V_i$ over $\mathbb F_3$ ($i=0,1$) be in perfect duality. Let relaxed spaces $R_i$ map into them with mutually annihilating images. Let the old local lines $L_i$ be exact annihilators of each other, and suppose $C_i=\operatorname{loc}_i^{-1}(L_i)$ surject onto them. Replace $L_i$ by $L_i'$ disjoint from $L_i$ except at zero, changing no other condition. Then the new spaces are the strict kernels on both sides. Both dimensions fall by one. A marked $\eta\ne0$ with zero localization survives. Thus if the difference of dimensions is one and such changes remain available while $C_1\ne0$, the terminal pair is $(\langle\eta\rangle,0)$.

## Why it works

CHECKED. The opposite image contains its old line, so each relaxed image lies in the annihilator of that line, exactly its own old line. This excludes new classes. In the draft, restrictions of two unprotected cocycles surject onto nonisomorphic simples. A submodule projecting onto both must be the product, since a proper one would give a common nonzero quotient. This enables simultaneous nonzero readings at one Frobenius. CITED inputs include Poitou–Tate and Chebotarev.

For the last step suppose the two 3-primary obstruction groups have maps $\lambda_i$ to the other with composite $-3$ and kernels quotients of $C_i$. Then the first group's 3-torsion equals its $\lambda_0$-kernel and has dimension at most one. If the first group is finite with perfect alternating pairing, elementary divisors come in pairs, forcing vanishing.

## Limits

A perfect pairing on the full finite group need not restrict perfectly to 3-torsion. Draft B assumes finiteness for principally polarized fivefolds over quadratic extensions, a number field missing cube roots of unity of order three and a smooth cubic surface with line image containing $W(E_6)^+$. The global construction and the CITED cubic descent are not checked. The library's silent-twist maintains dimensions instead.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen. A disappearing finite-dimensional obstruction group has no immediate bearing on a positive lower spectral edge.
- Brauer–Manin sufficiency for cubic surfaces (2026-12-26) — ARGUED, open. Check whether the two localization images still separate for a smaller line group.
