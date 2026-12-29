---
name: Representing relation liftings by one predicate-pattern space
does: Finite support on the left alone gives a Kantorovich presentation for a monotone pullback-stable relation lifting.
use_when: A test over arbitrary codomains seems too large or the right functor has elements of infinite support.
kind: logic
field: Coalgebra and categorical logic
status: proved
checked: CHECKED by Codex in independent Lean 4.37.1 proof PredicateTests.presentation with no axiom dependencies
source: https://doi.org/10.5281/zenodo.25655906 §§4–5 pp. 5–7 for the two-finitary construction, work/PredicateTests.lean for the stronger version
found: 2026-12-26
---

## Statement

PROVED in the paper for F and G finitary. CHECKED stronger statement here. Let F,G be set functors. For every set X and a∈FX assume a=F(f)u for some f:[n]→X, [n]={0,…,n−1}, u∈F[n]. There is no support condition on G. Suppose L takes r⊆X×Y to Lr⊆FX×GY monotonically and, for all maps f:X′→X, g:Y′→Y,
\[
 a\,L((f,g)^{-1}r)\,b \iff F(f)a\,Lr\,G(g)b .
\]
For each n,u define Ω as the set of predicates on [n], E(i,c) meaning c(i), and for n predicates A_i on X put R_A(x,c) iff for every i, A_i(x) implies c(i). Define
\[
 \lambda^u_X(A)(a)\iff
 \forall d\in G\Omega,\quad a\,L(R_A)\,d\ \Rightarrow\ u\,L(E)\,d ,
 \qquad
 \rho^u_Y(B)(b)\iff u\,L((i,y)\mapsto B_i(y))\,b .
\]
Both liftings are monotone in their predicates and natural under inverse images. Then
\[
 a\,Lr\,b\iff \forall n,u,A,\quad
 \lambda^u_X(A)(a)\Rightarrow \rho^u_Y(r[A])(b),
\quad r[A]_i(y)\iff\exists x,\ A_i(x)\land r(x,y).
\]

## Why it works

CHECKED. Larger A shrinks R_A, making the implication easier. Pulling back predicates pulls back R_A exactly, giving naturality. Given a Lr b, send y to its pattern g(y)={i : r[A]_i(y)}. Then r⊆(id,g)^{-1}R_A. Apply the left test at G(g)b and pull membership back along g. Conversely write a=F(f)u and take A_i={f(i)}. The left test holds since R_A(f(i),c) implies c(i). The right test is precisely the pullback of r along f. This argument avoids representing b by a finite generator.

The paper instead quantifies over all finite target sets on the left and uses finite support of b to justify that restriction. [Independent Lean proof](../work/PredicateTests.lean) and [kernel log](../work/predicate-1.log). Each test includes proofs of monotonicity and naturality. The theorem quantifies over canonical indices directly. Only identity preservation is needed in addition to the two laws for L.

## Limits

Finite arity need not mean finitely many tests. Constructively Ω is the predicate type, with no assumption that membership is decidable. Even classically the quantifier over GΩ may be large. I did not replay the paper's imported benchmark.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen. A general gauge-invariant boundary law has no such finite support and the theorem gives no contraction factor.
- Relational-connector representation question, CHECKED. This removes the right-hand finitariness hypothesis for the stated presentation. No claim of priority.
