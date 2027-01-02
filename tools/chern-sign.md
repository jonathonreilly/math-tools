---
name: Two-circle obstruction to reversing multiplication
does: Rules out a natural positive operation by forcing its exterior square to have negative determinant.
use_when: Pointwise invariants agree but a proposed operation reverses the Bott class.
kind: counterexample
field: Operator K-theory
status: proved
checked: Codex checked the mixed Chern sign and the rank propagation coefficient
source: https://arxiv.org/pdf/2612.37334 §4 Lemma 4.1 and (15)–(19), pp. 9–10
found: 2026-12-29
---

## Statement

PROVED · rational cohomology test. Let \(a,b\) be generators from two parameter circles and \(x_1,x_2,x_3\) a basis of \(H^1(T^3;\mathbb Q)\). It is impossible to have virtual bundles \(v_{ij}\) on \(T^2\times T^3\) for every \(i<j\), with shared classes \(g_i\in H^1(T^3;\mathbb Q)\) satisfying
\[
c_2(v_{ij})=0,\quad c_1(v_{ij})=ag_i+bg_j,\qquad
[\operatorname{ch}_2(v_{ij})]_{ab}=x_i x_j .
\]
The bracket extracts the coefficient with both parameter classes on the left.

## Why it works

CHECKED. Since \(c_2=0\), the mixed coefficient of \(c_1^2/2\) is \(-g_i g_j\) by anticommutation. Therefore the exterior square of \(x_i\mapsto g_i\) is \(-I_3\), whose determinant is negative, whereas an exterior square in dimension three has determinant \((\det g)^2\).

PROVED. Start with lines of first class \(ax_i+bx_j\). Reversing the Bott contribution changes the negative mixed sign to positive while naturality forces common \(g_i\). To detect \(c_2=0\) even after stabilization, at a rank doubling from \(r\) to \(2r\) use a new projective factor with generator \(s\) and \(s^r\ne0\). If total Chern class becomes \(f^*c(v)(1+s+b')^r\) with the pulled-back terms and \(b'\) independent of \(s\), the coefficient of \(s^r\) in \(c_{2r+1}\) is \(f^*c_{r+1}(v)\). With injective pullback, eventual positivity forces the original rank-one excess class to vanish.

## Limits

ARGUED. Rank alone for virtual bundles does not imply vanishing. The common circle classes and the positivity test are indispensable. I did not audit the construction of the diagonals or the cited K-theory functor results.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no use seen. Orientation of an operation does not quantify transfer contraction.
