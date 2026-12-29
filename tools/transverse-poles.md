---
name: New polar divisors obstruct directional differential equations
does: Prove differential transcendence along an irrational power curve from one new transverse divisor per selected section.
use_when: Rational sections develop distinct polar curves but a linear PDE may persist in the full multivariate series.
kind: rigidity
field: Differential algebra and generating functions
status: proved
checked: Codex checked the transversal derivative, the primitive component and the counterexample. The formulation via generic points is a hand extension.
source: https://hexagonmath.org/2612.06834v1 §2 multivariate moving-hypersurface proposition and sharpness remark
found: 2026-12-26
---

## Statement

PROVED for $1-x^\alpha y^{\beta_k}$ on its positive branch, with fixed positive integer $\alpha$ and increasing positive integers $\beta_k$. CHECKED in the following form. Let $F=\sum_{n\ge0}H_n(x,y)z^n$ converge as a power series in a polydisk about zero with rational $H_n$. Let $a,b,c>0$ be linearly independent over $\mathbb Q$ and $D=ax\partial_x+by\partial_y$. Suppose for infinitely many $N$ an irreducible polynomial $g_N$ divides the reduced denominator of $H_N$ and none earlier, and $g_N\nmid Dg_N$. Then $F(t^a,t^b,t^c)$ satisfies no algebraic differential equation over $\mathbb C(t)$ near $0^+$.

## Why it works

CHECKED. Use $\theta=t\partial_t$. A relation implies an autonomous one since $t$ itself solves $\theta t=t$ and differential algebraicity is transitive (CITED). All exponents $ai+bj+ck$ are distinct and locally finite, so lifting a relation to $F$ with $T=D+cz\partial_z$ is injective by the first nonzero term. Choose an autonomous relation of least total jet degree. Take $v$ the smallest $z$-order of its evaluated partial derivatives and $A_m$ their coefficients at $v$. As in [new-section-poles](new-section-poles.md), the order $N+v$ for $N>v$ forces
$$
 \sum_{m=0}^M A_m(D+cN)^m H_N
$$
to be regular on $g_N$ at a generic point, where $A_M\ne0$. Exclude finitely many divisors of the fixed denominators and of the numerator of $A_M$. Each differentiation increases pole order by exactly one since $Dg_N$ is a unit at the generic point. The last term alone has the highest pole. In the paper take the factor with exponents divided by their gcd. It is irreducible by a unimodular monomial change on the torus.

## Limits

CHECKED. For $\sum_{k\ge1}z^{2k}/(1-x^2y^{2k})$ take the new factors $1-xy^k$. Every monomial satisfies $(2y\partial_y-(x\partial_x)(z\partial_z))F=0$. Thus one new divisor obstructs the directional equation while allowing a PDE. Coincident powers can invalidate the lift.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct application. No rational section expansion with these first poles has been identified for the Wilson integral.
- Anisotropic lattice polygon enumeration (2026-12-26) — ARGUED. Check the first new divisor in a finite-width transfer formula before attempting arithmetic control of all its specialized roots. This does not settle the isotropic case.
