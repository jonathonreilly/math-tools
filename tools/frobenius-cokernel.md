---
name: A monomial quotient obstructing weak Lefschetz
does: Forces a high-degree cokernel after generic slicing while keeping the original complete intersection integral.
use_when: A shared factor in relations between p-th powers survives slicing in positive characteristic.
kind: counterexample
field: Commutative algebra
status: proved
checked: CHECKED by Codex the free basis, dense chart, quotient direction and strict degree threshold. Standard Hilbert series and rank semicontinuity are CITED.
source: https://arxiv.org/pdf/2612.41352 §10, Theorem 10.1 p. 31
found: 2026-12-26
---

## Statement

PROVED. For any field \(k\) of characteristic \(p>0\) and integer \(m>2p/(p-1)\), the standard graded ring
\[
 B=k[x,y_1,\dots,y_m,z_1,\dots,z_m]/(y_i^p-x^{p-1}z_i:1\le i\le m)
\]
is a complete intersection domain. In every quotient \(A\) by a linear system of parameters, no linear form gives maximal rank in every degree. In fact multiplication into degree \(D=m(p-1)-p\) is never onto.

## Why it works

CHECKED. Each equation is monic in a new variable. The powers \(y^a,\ 0\le a_i<p\), form a free basis over \(k[x,z]\). Thus \(x\) is regular and inverting it eliminates all the \(z_i\) into a Laurent polynomial ring, proving integrality.

Over the generic coefficient field the \(m+1\) parameters leave a polynomial ring on \(x,l,w_1,\ldots,w_{m-2}\) before imposing the equations. Modulo \(l\), Frobenius puts all the equations inside \((x^{p-1},l,w_1^p,\ldots,w_{m-2}^p)\). Thus \(A/(l)\) maps **onto** that monomial quotient where \(x^{p-2}\prod w_i^{p-1}\) survives in degree \(D\). The Hilbert series \((1+\cdots+t^{p-1})^m\) is symmetric unimodal, and \(D>m(p-1)/2\), so maximal rank would imply surjectivity. Full rank is open on the parameter locus, hence failure at the generic point rules out any successful specialization, including over a finite base field.

## Limits

At equality in the threshold the dimension comparison need not force surjectivity. Without characteristic \(p\) the mixed powers can survive the chosen monomial quotient.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use. A rank obstruction after reduction modulo a prime need not persist in the real transfer spectrum.
