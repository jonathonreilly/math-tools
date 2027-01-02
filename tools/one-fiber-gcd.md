---
name: A single fiber certifies a rational parametrization
does: Prove that two rational functions generate the full function field using a polynomial identity and one degree-preserving gcd.
use_when: A proposed inverse to a finite cover is available but symbolic elimination is expensive.
kind: computation-to-proof
field: Algebraic geometry
status: proved
checked: CHECKED here by the multiplication matrix and minimal polynomial argument
source: https://arxiv.org/pdf/2612.36415 §8.4, pp. 19–20
found: 2026-12-27
---

## Statement

PROVED in the rational cover construction. CHECKED sufficient version. Let $j=J/K$ in lowest terms over $\mathbb Q$, of degree $d\ge1$, and $R=H/V$ with $V\ne0$. Write
$$A(t,T)=J(t)K(T)-K(t)J(T),\qquad B(t,T)=H(t)V(T)-V(t)H(T).$$
Suppose some rational $T_0$ has $K(T_0)V(T_0)\ne0$, $\deg_t A(t,T_0)=d$, and $\deg\gcd(A(t,T_0),B(t,T_0))=1$. Then $\mathbb Q(j,R)=\mathbb Q(t)$. In particular a monic degree-$d$ polynomial over $\mathbb Q(j)$ annihilating $R$ by **identity** is irreducible and presents that field.

## Why it works

CHECKED. Reduce multiplication by $B$ modulo $A$ in the power basis. The matrix has no pole at $T_0$ because the leading coefficient survives. Kernel dimension equals the gcd degree by factoring out the gcd. A nonzero specialized minor stays nonzero generically, so generic nullity is at most one. The common factor $t-T$ makes it exactly one. Over $\mathbb Q(j(T),R(T))$ the minimal polynomial of $T$ divides both normalized equations, hence has degree one. Finally $[\mathbb Q(t):\mathbb Q(j)]=d$ by the degree of a rational map.

## Limits

A degree drop can lose common roots at infinity. The group-specific certificates additionally control smooth fibers and twists. I did not run their code. A numerical sample cannot replace the annihilating identity.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen without a finite rational cover of the observable family.
