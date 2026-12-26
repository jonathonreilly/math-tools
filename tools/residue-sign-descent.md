---
name: Removing sign residues before arithmetic descent
does: Force a rational function field K₂ class to be killed by two after sparse horizontal and vertical residue tests.
use_when: A symbol computation leaves only signs along coordinate divisors and is integral at constant primes.
kind: algebraic
field: Algebraic K-theory
status: proved
checked: Codex by hand, correction residues in all variables and vertical primes
source: https://arxiv.org/pdf/2612.40715v1, §7, Props. 7.3–7.4 and Thm. 7.5, pp. 47–48
found: 2026-12-26
---

## Statement

PROVED in the source's case. CHECKED formulation. Let L=ℚ(t₁,…,t_n) in independent variables. Suppose z∈K₂(L) has trivial tame symbol at every monic irreducible in ℚ(t_j for j≠i)[t_i] for each i, except possibly t_i²+1 where it is r_i∈{±1}. Require also trivial residues at every Gauss valuation above a rational prime, with t_i units and algebraically independent reductions. Then
$$z-\sum_i\{r_i,t_i^2+1\}\in\operatorname{im}K_2(\mathbb Z),\qquad 2z=0.$$

## Why it works

CHECKED. Each indicated pair has precisely the target sign at its own divisor, is constant in every other coordinate and has two units at all vertical primes, including 2. Remove these pairs. CITED. Bass–Tate exactness descends the remainder one variable at a time. A polynomial irreducible over the smaller coefficient field remains so upon adjoining independent variables, and residue units inject. Consequently each later stage inherits the needed trivial residues. Vertical tests descend by the same injection. Localization at rational primes places the constant in K₂(ℤ), of order two as a group. Bilinearity kills twice each correction.

## Limits

Arbitrary residues in a variable can introduce new divisors in another variable. A trivial logarithmic differential alone is insufficient. I did not rederive the source's complete exceptional-prime list, the localization sequences or the computation of K₂(ℤ).

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. Torsion elimination is exact and qualitative. It gives no bound on Wilson weights. Untested.
