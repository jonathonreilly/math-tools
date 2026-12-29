---
name: A leading coefficient obstruction to projective isomonodromy
does: Exclude a compatible Euler derivative up to scalars by comparing two Laurent coefficients at infinity.
use_when: A rank-two multiplicative difference system has a singular highest coefficient with nonzero trace.
kind: algebraic
field: Difference equations and enumerative combinatorics
status: proved
checked: Codex verified the paper's affine companion case and shortened the argument using tracelessness. The higher-degree version is a hand deduction.
source: https://hexagonmath.org/2612.06834v1 §4 formal Laurent lemma in the fixed-parameter staircase proof
found: 2026-12-26
---

## Statement

PROVED for the staircase matrix with rows $(0,1)$ and $(-1/y,(1+y-qx)/y)$, $y\ne0$, $0<|q|<1$. CHECKED extension. Let $q\ne0$ be complex and not a root of unity. Let $A(x)$ be a complex two-by-two polynomial matrix of degree $r\ge1$, invertible over $\mathbb C(x)$, whose top coefficient $A_r$ has rank one and nonzero trace. Then even over $\mathbb C((x^{-1}))$ there is no matrix $B$ and scalar $c$ with
$$
 B(qx)A-AB=xA'+cA.
$$

## Why it works

CHECKED. Multiply on the right by $A^{-1}$ and take traces. Subtracting half the trace times the identity from $B$ replaces $c$ by $-x(\det A)'/(2\det A)$. Write $d=\deg\det A<2r$. The right side now has leading coefficient $(r-d/2)A_r$ at degree $r$. In a constant basis $A_r=\operatorname{diag}(0,\lambda)$, $\lambda\ne0$.

If traceless $B$ has positive top degree $K$ with coefficient $C$, then $q^K CA_r=A_rC$ forces both off-diagonals and the second diagonal of $C$ to vanish. Tracelessness kills the last entry. Otherwise the degree $r$ coefficient of the left side is a commutator with $A_r$, hence has zero diagonal. Both cases are impossible.

## Limits

A nilpotent leading coefficient defeats diagonalization. With $A=xI$ a scalar correction already works. Failure of compatibility alone does not prove differential transcendence. The paper also needs ordinary difference Galois group information and external parametrized Galois results, not checked here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. The dyadic box change does not provide a rank-two rational system. Even excluding one would give no sign for the pressure difference.
