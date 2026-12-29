---
name: Rigidity from a fixed coisotropic fiber
does: Force an action on repeated symplectic summands to be trivial by fixing the kernel of one projection inside a large subspace.
use_when: A stabilizer fixes many lifts of one vector and the moving directions repeat across several equivalent summands.
kind: rigidity
field: Finite group representations
status: proved
checked: CHECKED by the reader, the dimension argument and threshold by a two-copy counterexample.
source: https://arxiv.org/pdf/2612.40255 §8.1, Lemma 8.2, pp. 18–19, final dimension argument
found: 2026-12-26
---

## Statement

**PROVED** (linear step isolated). Let a finite group $H$ of order invertible in the field act symplectically on a finite-dimensional space $L$, an orthogonal direct sum of $q\ge3$ isomorphic $H$-modules with nondegenerate alternating forms. Let $\pi$ be projection onto the first summand $F$. If $X$ is invariant and coisotropic ($X^\perp\subset X$), and $H$ fixes $X\cap\ker\pi$ pointwise, then $H$ acts trivially on $L$.

## Why it works

**CHECKED** Averaging gives the orthogonal splitting $L=L^H\oplus M$, where $M=\sum_h(h-1)L$. The projection of $X$ onto $M$ is $X\cap M$, coisotropic in $M$ because any vector of $M$ perpendicular to the projection belongs to $X^\perp$. Write $a=\dim\sum_h(h-1)F$. Then $\dim M=qa$. The restriction of $\pi$ to $X\cap M$ is injective by the fixed-kernel hypothesis. Thus $qa/2\le a$, forcing $a=0$.

**PROVED** Over $\mathbb F_p$ one can obtain the kernel premise by fixing more than $1/p$ of one nonempty affine fiber in $X$. Such a set affinely spans, since a proper affine subspace has at most that fraction. In the source each forbidden subgroup removes at most one lift by cycling the eigenspaces.

## Limits

**CHECKED** Two copies suffice for failure. Take $F$ a symplectic plane in odd characteristic, the second copy with opposite form, $X$ the diagonal and $H=\{\pm I\}$ acting on both. The projection has zero kernel on $X$ yet the action is nontrivial. I did not verify the full exceptional-case analysis.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — Check whether a proposed linearized gauge constraint gives at least three equivalent moving copies and trivial action on one projection kernel. Independent motion on any omitted copy kills the argument. No direct estimate of the pressure follows.
