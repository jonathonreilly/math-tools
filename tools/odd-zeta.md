---
name: Odd projection of an equivariant zeta order
does: Recover a twisted rank order by projecting the total space of a Weil restriction onto the inversion sign.
use_when: An equivariant divisor-order formula is available and even fiber cohomology masks the degree-one factor.
kind: algebraic
field: Arithmetic geometry
status: conditional
checked: Codex · checked the dual representation, degree shift and signs in the order comparison
source: https://hexagonmath.org/2612.09407v1 §9, first proposition on inversion, and §3 on the Artin twist
found: 2026-12-29
---

## Statement

PROVED · Conditional reduction for the identity endomorphism. Let $K$ be finitely generated over its prime field, $D$ its transcendence degree plus one in characteristic zero and just the transcendence degree otherwise. Let $A/K$ be a positive-dimensional abelian variety, $L/K$ finite Galois of group $G$, and $\tau$ a complex irreducible representation. Work on a regular integral affine arithmetic model with good abelian scheme and finite étale cover after shrinking. Use geometric Frobenius and inverse determinant Euler factors.

Put $C=\operatorname{Res}_{L/K} A_L$, $g=\dim C$, acting by coefficient automorphisms and inversion, $\rho=\tau^\vee\boxtimes\mathrm{sgn}$. Assume meromorphic continuation through $D+g-1$ of the $\rho$-zeta of its total space over the finite group quotient and order there equal to $\rho$-multiplicity of units minus that of the divisor class group. Then the product on the base for $H^1(A)\otimes\tau$ has order $\dim_\mathbb C\mathrm{Hom}_G(\tau,A(L)\otimes\mathbb C)$ at $D$.

## Why it works

CITED · Inversion acts by parity on cohomology. It fixes units, vertical classes and Néron–Severi, and negates the connected Picard part. Use a group-invariant polarization. The divisor calculation gives negative point multiplicity. The two commuting actions on the regular module pair a representation with its dual, so one multiplicity space gives one twist.

CHECKED · In the relative trace formula the highest surviving degree $2g-1$ is degree one twisted by $-(g-1)$, hence evaluated at $D$ and inverted because the degree is odd. Remaining odd codegrees $i\ge3$ have log terms bounded locally by $O(q^{-(D-1+i/2+\Re z)})$ after shifting by $z$, summable for $\Re z>-1/2$. Thus the two minus signs cancel.

## Limits

This argument recovers orders, not a zero-free half plane. It does not treat an arbitrary endomorphism idempotent. The paper gives a separate trace quotient route. I did not check the deep inputs to its zeta formula.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct use. A parity projection of a transfer trace could discard the lightest even state. A sector estimate cannot certify the full-field gap alone.
- ARGUED · Directly relevant to the rank clause of Birch–Swinnerton-Dyer. It supplies no leading coefficient formula.
