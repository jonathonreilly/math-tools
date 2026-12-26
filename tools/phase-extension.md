---
name: Extending character congruences by a bounded dependence
does: Extends phase data from a finite tuple to all rational eigenfunctions with a single multiplier.
use_when: A filtered algebra has a Hilbert bound and a tuple with independent initial forms.
kind: algebraic
field: Valuations in birational geometry
status: proved
checked: Reader checked the count, lowest-term cancellation and invariant denominator. Existence of the uniform tuple in the geometric application was not verified.
source: §8, all rational semi-invariants https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-models-and-Mori-fibre-spaces-for-generalized-log-canonical-Q-pairs-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Minimal-models-and-Mori-fibre-spaces-for-generalized-log-canonical-Q-pairs-September-24-2026/build/sections/07-rounding.tex#L409-L482)
found: 2026-12-26
---

## Statement

PROVED · The paper uses this counting argument after rounding. CHECKED · A sufficient form is as follows. Let a finite cyclic group act on a complex domain \(A\) by algebra automorphisms. Fix a group element and write \(\theta_h\in\mathbb R/\mathbb Z\) for its eigenangle on a nonzero semi-invariant \(h\). Let \(v,w\) be real valuations of the fraction field, trivial on constants and nonnegative on \(A\), with \(v\) invariant and \(w\ge s v\) there for \(s>0\). Suppose
\[
\dim_{\mathbb C} A/\{v>T\}\le CT^n
\]
for large \(T\). Let \(f_1,\ldots,f_n\) be regular eigenfunctions with algebraically independent \(w\)-initial forms, \(b_i=w(f_i)>0\), and \(S b_i=\theta_{f_i}\) modulo one for a fixed positive integer \(S\). Here \(n\ge1\) is an integer. Choose an integer \(D\ge1\) with
\((D+1)(s/(2n))^n>C\prod_i b_i\)
and \(L=\operatorname{lcm}(1,\ldots,D)\). Then \(LSw(h)=L\theta_h\) modulo one for **every** rational semi-invariant \(h\).

## Why it works

CHECKED · For regular \(h\) choose \(T\) with \(Dw(h)\le sT/2\). Count indexed monomials \(h^jf^\alpha\), \(0\le j\le D,\ 0\le\alpha_i\le sT/(2nb_i)\) integral. Since \(\lfloor x\rfloor+1>x\), there are more indices than the quotient dimension. Project a dependence to one character. Each term has weight at most \(sT\) but the sum is zero or has higher weight. Its minimum-weight cancellation must involve different \(j\)'s by independence. Subtract their weights and angles. The difference \(j-j'\) kills \(Sw(h)-\theta_h\), hence so does \(L\). Multiply a rational \(h\) by the product of the translates of a denominator and subtract the invariant denominator's congruence.

## Limits

ARGUED · \(T\) may depend on \(h\), while \(D\) must be uniform. Rational relations among the weights are harmless only with independence of the initial forms. In the paper the growth bound scales inversely with the product of degree scales, offsetting growth in \(\prod b_i\).

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as an energy test. A center character records parity only. The vacuum and an arbitrarily slow neutral excitation have identical character. A common multiplier can even erase parity.
- Termination of flips (2026-12-26) · ARGUED, untested for more general pairs. Test uniformity of the product bound and preservation of the filtration before attempting the index argument.
