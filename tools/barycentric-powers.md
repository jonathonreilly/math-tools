---
name: Pure leading powers from barycentre constraints
does: Produces a finite free basis from nonlinear equations and transfers multiplicities through singular fibres.
use_when: Every competing monomial has its indices centred on the index of the equation.
kind: algebraic
field: Integrable quantum systems
status: proved
checked: Codex — checked the order, monic reductions and characteristic polynomial argument
source: https://hexagonmath.org/2612.08327v1 §3 last paragraph and §5 global proof
found: 2026-12-26
---

## Statement

PROVED mechanism, stated for a finite point configuration. Let \(R\) be a commutative domain, \(P\subset\mathbb Z^d\) finite with variables \(x_p\) on \(I\subset P\) and specialized scalars on the rest. For each \(p\in I\) have one equation with leading candidate \(x_p^N\), coefficient one, \(N\ge2\). All remaining terms are scalars or products of \(N\) entries at points of \(P\) averaging to \(p\), not all equal. Then the quotient \(A\) is free over \(R\) on monomials with every exponent below \(N\), rank \(D=N^{|I|}\).

If \(A\) is a domain and acts unitally on a free \(R\)-module of rank \(D\), the action is faithful. In each geometric fibre the dimension of each simultaneous generalized eigenspace equals the length of the corresponding local algebra.

## Why it works

CHECKED. Choose integer \(C>\max_P|p|^2\). Assign variables weight \(C-|p|^2\). Before specialization the weight deficit is \(\sum|p_i-p|^2\), strictly positive. Specializing only lowers weight. Refine by a monomial order. Coprime monic leading powers resolve every overlap by substituting both disjoint powers, giving unique normal forms over the base ring.

Over the fraction field the generic algebra is a field of degree \(D\), so the module is its regular module. Equality of characteristic polynomials for the universal linear combination of coordinates descends coefficientwise. Specialize and choose a combination separating the finitely many fibre points. In the regular module each local factor contributes its length since subtraction of its eigenvalue leaves a nilpotent.

## Limits

The domain assumption for multiplicities is separate. Freeness of the quotient alone gives no faithfulness or diagonalizability. I did not verify the full cyclic determinant identity, inverse spectral construction or normality argument.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Look at a finite truncation of Wilson loop identities for a closed set of monic equations with conserved barycentres. A split or join producing an uncontrolled longer loop kills that truncation. Even exact multiplicities still need uniform control of eigenvalue ratios.
