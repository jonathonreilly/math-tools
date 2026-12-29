---
name: Cofinal ideals from a matrix recursion
does: Detect every nonzero ideal and organize the finite irreducible dimensions into geometric tails.
use_when: A recursive embedding misses only a finite quotient of the ambient matrix algebra and has simple limit.
kind: algebraic
field: Operator algebras
status: proved
checked: CHECKED by the reader, finite-stage fullness, ideal sandwich and unique predecessors.
source: https://arxiv.org/pdf/2612.40202 §2, Theorem 2.1 and Propositions 2.3–2.4, pp. 17–20
found: 2026-12-26
---

## Statement

**PROVED** Let $A$ be a separable unital C*-algebra, $d\ge2$ and $\psi:A\hookrightarrow M_d(A)$ an injective unital *-homomorphism. Iterate entrywise to $\psi_n:A\to M_{d^n}(A)$ with $\psi_0=1_A$ as identity map. Suppose the inductive limit of these matrix stages is simple and a nonzero proper closed ideal $D$ has finite codimension and $M_d(D)\subset\psi(D)$. Then $D_n=\psi_n^{-1}(M_{d^n}(D))$ decrease strictly to zero and every nonzero ideal contains one. Thus $A$ is infinite dimensional, its finite-dimensional quotients separate points and every nonzero ideal has finite codimension. Apart from finitely many exceptions its finite irreducible dimensions, with multiplicity, are finitely many geometric tails of ratio $d$.

## Why it works

**CHECKED** Iteration gives $\psi_n(D_n)=M_{d^n}(D)$ and $\psi(D_{n+1})=M_d(D_n)$. The quotients embed in matrices over $A/D$. For $0\ne a\ge0$ in an ideal $J$, approximate the limit unit to error below one by a finite sum of two-sided multiples of $a$ in a common stage $V$. Invertibility there makes $b=\psi_n(a)$ full. Sandwich $VbV$ by $I=M_{d^n}(D)$ to get $I=\overline{\operatorname{span}}IbI\subset\psi_n(J)$. Fullness also rules out $a$ belonging to every $D_n$, and a plateau would persist forever.

**CITED** Irreducibles nonzero on an ideal correspond by restriction and unique extension to its irreducibles. Thus $D_1\simeq M_d(D)$ gives a bijection from those nonzero on $D$ to those nonzero on $D_1$, multiplying dimensions by $d$. Each backward path terminates in the finite difference between the two sets.

## Limits

Simplicity of the limit alone does not give the common ideal. I did not check the later realization and ordered K-theory classification.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No use seen. The usual commutative algebra of continuous functions on a connected link space does not admit the required full noncommutative matrix ideal.
