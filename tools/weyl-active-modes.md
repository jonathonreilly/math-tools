---
name: Commutation by active modes in the Weyl algebra
does: Decide whether two skew monomial generators commute by checking mode overlap and their unbalanced factors.
use_when: Normal-ordering all lower terms of a bosonic commutator would be costly.
kind: algebraic
field: Bosonic control theory
status: proved
checked: CHECKED here by an independent charge grading of the top commutator.
source: https://arxiv.org/pdf/2612.39956 Appendix A (A4)–(A5), Theorem 56 and Corollary 57, pp. 49–51
found: 2026-12-26
---

## Statement

**PROVED.** Work in the complex polynomial Weyl algebra with \([a_i,a_j^\dagger]=\delta_{ij}\) and like operators commuting. For a normally ordered monomial \(M=(a^\dagger)^\alpha a^\beta\) take \(i(M^\dagger+M)\) or \(M^\dagger-M\), with \(\alpha\ge_{\rm lex}\beta\) and strict inequality for the second. Call \(j\) active when \(\alpha_j\ne\beta_j\), occupied if \(\alpha_j+\beta_j>0\). Delete all balanced modes from \(M\) to form the active part, retaining the choice of sign convention.

Two such generators commute iff either neither active set meets the other's occupied set, or their active parts including sign convention are identical.

## Why it works

**CHECKED.** Balanced factors are falling factorials in number operators. This proves sufficiency. For necessity grade by charge \(r=\alpha-\beta,\ s=\alpha'-\beta'\). If one charge is zero and an active mode meets its support, a single contraction in that mode has nonzero top coefficient. For two nonzero charges the top brackets in the \(r+s\) and \(r-s\) channels have coefficients up to signs
\[
 \alpha_j\beta'_j-\beta_j\alpha'_j,\qquad
 \alpha_j\alpha'_j-\beta_j\beta'_j .
\]
Different contracted modes lower different total mode degrees, so cannot cancel. When \(r\ne s\) the four signed channels are distinct by the lex convention. At any active occupied overlap the two coefficients cannot both vanish (the two-by-two determinant has magnitude \(|\alpha_j^2-\beta_j^2|\) for a first active mode). When \(r=s\), vanishing of the first coefficient forces identical exponents on active modes. Then opposite sign choices add the nonzero charge-zero commutator instead of cancelling it.

## Limits

**ARGUED.** A sum of generators may cancel across terms. This is an algebraic test on basis elements, and deciding which brackets vanish alone does not decide finite dimensionality. I did not audit the full classification algorithm.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED, no direct use.** Gauge-invariant interaction terms are sums. A nonzero bracket between two individual monomials can disappear after imposing the invariant combinations.
- **Bosonic centralizer conjecture (2026-12-26), ARGUED.** For the source's Conjecture 1, p. 19, this decides the abelian side when the residual generators are individually available basis elements. For the converse a noncommuting pair needs an infinite sequence of independent descendants. The resonant sector may lack the frequency separation used in [the persistent-term test](persistent-weyl-term.md).
