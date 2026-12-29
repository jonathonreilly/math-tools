---
name: Perfect linking forms from a skew presentation
does: Construct the full torsion dual from one rational matrix inverse and a unit test at the augmentation.
use_when: A Laurent presentation is nonsingular at one and conjugate transpose changes it by a unit.
kind: algebraic
field: Knot theory
status: proved
checked: Codex derived well-definedness, Hermitian symmetry and surjectivity over the integral Laurent ring. Geometry and the S-equivalence classification were not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/blanchfield-s-equivalence.html §§5–6 and 8, BP 2.12–16, 3.19
found: 2026-12-28
---

## Statement

**PROVED** for Seifert matrices with a **CITED** nonsingularity step. Let \(V\) be any square integer matrix with \(\det(V-V^t)=\pm1\). Put \(R=\mathbb Z[T,T^{-1}],\, Q=\mathbb Q(T)\), with bar sending \(T\) to \(T^{-1}\). Set \(A=TV-V^t,\ B=V-TV^t,\ M=R^n/AR^n\). Then
\[
\lambda([x],[y])=(T-1)x^tB^{-1}\bar y\bmod R\quad\text{in }Q/R
\]
is well-defined, Hermitian and perfect. The map \(y\mapsto\lambda(-,y)\) is a conjugate-linear isomorphism onto \(\mathrm{Hom}_R(M,Q/R)\). The geometric convention in §6 reverses the slots.

## Why it works

**CHECKED.** Evaluation at one makes both matrices invertible over \(Q\). Since \(A^t=-B,\ \bar A=T^{-1}B\), relations in either slot contribute Laurent polynomials. Also \(\bar B^t=-T^{-1}B\), exactly compensating the conjugate of \(T-1\).

A functional lifts on the free generators to a column \(v\in Q^n\) modulo \(R^n\). Descent is \(A^tv\in R^n\), so these columns form \(B^{-1}R^n/R^n\), identified by \(B\) with \(\mathrm{coker}\,B\). Conjugation sends \(M\) bijectively onto this cokernel. The remaining multiplier \(T-1\) is invertible there. Indeed \(\det B=\pm1+(T-1)h\) annihilates the cokernel by the adjugate formula. This gives an explicit inverse multiplier \(\mp h\).

## Limits

Over \(R\) mere nonvanishing at one is insufficient. For \(V=\left(\begin{smallmatrix}0&2\\0&0\end{smallmatrix}\right)\) the cokernel of \(B\) is \((R/2)^2\), on which \(T-1\) is not onto. A rational rank computation misses this. The implication from isometry to integral S-equivalence uses the separate lattice argument BP 3.16–17.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), no use identified.** A periodic direction suggests a shift variable, but a zero at the trivial character defeats the unit test. Algebraic perfection does not estimate an inverse in norm.
