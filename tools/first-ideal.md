---
name: Testing a first cell ideal by central freeness
does: Force the coefficient ring and column rank of a candidate matrix bimodule and obstruct the ideal using a Laurent invariant ring.
use_when: The generic algebra is a full matrix ring but a free integral cell structure is in doubt.
kind: algebraic
field: Affine Hecke algebras
status: proved
checked: Codex checked the generic endomorphism argument and two coprime norms
source: https://hexagonmath.org/2612.08371v1 §8, Lemma 8.1 and Theorem 8.2, pp. 40–41
found: 2026-12-26
---

## Statement

PROVED. Let $T$ be a complex Laurent polynomial ring in finitely many variables, $W$ a finite group of automorphisms, $Z=T^W$, $K=\operatorname{Frac}Z$, $L=\operatorname{Frac}T$, $[L:K]=N$. Let $H\supset T$ be unital, finite and torsion-free over its center $Z$, with $H_K\simeq M_N(K)$. Suppose a nonzero ideal is identified linearly with $M_m(B)$, $m\ge1$, $B$ a commutative unital complex algebra, with the two actions of $H$ by left and right matrix multiplication over $B$. Then $Z\to B$ by central action is an isomorphism, $m=N$, and the left column $B^m$ is free of rank one over $T$. In particular $T$ is free over $Z$.

## Why it works

CHECKED. $P_zX=XQ_z$ for every matrix forces a common scalar by testing the identity and matrix units. This embeds $Z$ by torsion-freeness, making $B$ finite torsion-free. On the generic ideal, which is the full matrix ring, scalar multiplication injects $B_K$ into the bimodule endomorphisms $K$. Normality of $Z=T\cap K$ gives $B=Z$. Dimensions force $m=N$.

The column embeds as a fractional ideal of $T$ by its generic dimension over $L$. Clear denominators and divide the generators by their gcd to obtain $I\subset T$ without a common prime factor. Pick nonzero $f\in I$, then $g\in I$ avoiding the finitely many prime factors of $\prod_{w\in W}w(f)$ by finite subspace avoidance. Both orbit products lie in $I\cap Z$ and are coprime in $T$. Coordinates of any $h\in T$ in a $Z$-basis of $I$ lie in $K$ and become integral after multiplying by either product. Unique factorization puts them in $T\cap K=Z$, proving $I=T$.

## Limits

This gives necessity for a first ideal. A full chain or an involution-compatible construction needs additional arguments. I did not check the root-datum classification.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A generic simple matrix algebra with Laurent polynomial subring is not supplied by the transfer construction.
