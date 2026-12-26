---
name: Two normal bases for weighted multiplicity
does: Force algebraic tangencies by comparing the cost of two ways to span the same normal quotient.
use_when: A nested derivative locus stops dropping dimension while polynomial degrees and derivative costs have very different weights.
kind: bound
field: Algebraic geometry and zero estimates
status: proved
checked: CHECKED by Codex using a simplex covering and a finite unramified power substitution. Isolated Bézout and local analytic coordinates taken as standard inputs.
source: Local multiplicity comparison https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/sections/interpolation.tex#L63-L177 | Curve inequality, persistent component https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/build/sections/interpolation.tex#L288-L375
found: 2026-12-26
---

## Statement

PROVED. On an open part of \(\mathbb C^d\) use positive rational coordinate weights \(\rho_i\) and commuting holomorphic vector fields \(D_i\) forming a frame with positive rational costs \(\kappa_i\). Let \(Z\) be a codimension \(k\ge1\) irreducible component of the common zeros of finitely many polynomials \(f_\ell\) of weighted degree at most \(N>0\). Assume each \(D^\gamma f_\ell\) vanishes identically along \(Z\) for \(\kappa\cdot\gamma<\epsilon N\), with \(\epsilon>0\). Suppose at a common general smooth point the coordinate directions indexed by \(A\) and the frame directions indexed by \(B\) each give a basis of the tangent space modulo \(TZ\). Then
\[
 \prod_{a\in A}\rho_a\ \le\ k!\epsilon^{-k}\prod_{b\in B}\kappa_b.
\]
The stated lemma allows twice this constant. Its volume argument explicitly gives the sharper version.

## Why it works

Choose a point away from every other component. Flow normally from \(Z\) along \(B\). In the commuting flow parameters every term of weight below \(\epsilon N\) vanishes as a function of the base point on \(Z\). Slice parallel to the \(A\)-directions. The base variables now depend analytically on the flow coordinates, which cannot create any missing lower term. Thus the local quotient length dominates the number of nonnegative integer indices in the open weighted simplex. Rounding down covers the simplex by their unit cubes, giving length at least \((\epsilon N)^k/(k!\prod_B\kappa_b)\).

Choose \(k\) generic linear combinations retaining isolation. This can only increase the length. Clear denominators by \(M\) and substitute \(x_a=\lambda_a+z_a^{M\rho_a}\), with \(\lambda_a\) avoiding the point's coordinate. Each of \(\prod_A M\rho_a\) preimages has unchanged length. Ordinary isolated Bézout bounds their sum by \((MN)^k\). Cancel \(N^k\).

## Limits

Vanishing only at the chosen point misses the dependence on the base. In the paper the same component persists between two successive derivative thresholds, so all its earlier equations have the requisite vanishing. To force a specific differential identity, prohibit all bases omitting one direction by strict product inequalities. See [logarithmic jets](logarithmic-jets.md).

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). Gauge derivatives do not provide a commuting frame, and a finite cutoff polynomial degree alone gives no derivative persistence on a component.
- Multiplicity estimates for logarithms of algebraic numbers (2026-12-26, ARGUED, untested). Start by checking that the preferred commuting fields preserve the degree filtration, then test the products of normal weights.
