---
name: Ordered sampling through Borel evaluation codes
does: Select an unconditional sequence from pointwise almost-everywhere vanishing functionals without swapping arbitrary power-set integrals.
use_when: A norming vector depends on later indices and the available measure has no symmetric product rule.
kind: construction
field: Banach space theory and set theory
status: proved
checked: Codex checked the prefix conditioning, Borel pushforward and suppression constant.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Relative-independence-of-the-separable-quotient-problem-September-23-2026/paper.pdf §3.3, Borel coding and ordered sampling
found: 2026-12-26
---

## Statement

PROVED. Let X be a real Banach space and $E\subset X^*$ closed separable containing no isomorphic $\ell_1$. Let $\mu$ be a countably additive probability on **all subsets** of I, zero on singletons. Let $D=R_E(B_X)$, $R_E x(e)=e(x)$. For $h_i\in E^{**}$ suppose $\mu\{i:h_i(y)\ne0\}=0$ for every $y\in D$, while $f_i=h_iR_E$ obey $0<\epsilon\le\|f_i\|\le M<\infty$ for every i. There exist distinct $i_j$ such that $(f_{i_j})$ is basic with every finite coordinate suppression of norm ≤ 2, hence unconditional.

## Why it works

CITED. Odell–Rosenthal gives sequences $c_i\in E^{\mathbb N}$ converging weak-star to $h_i$. Evaluation $\Phi(c,y)=\lim y(c_n)$, zero on divergence, is Borel on the product of the norm-sequence space (product topology) and the weak-star dual ball K. The convergence set is given by the Cauchy test. Push $\mu$ to the law $\eta$ of c. Then $H(y)=\eta\{c:\Phi(c,y)\ne0\}$ is Borel and zero on D.

CHECKED. Integrate tuples in a fixed order, first index outermost. For rational coefficients and a subset S choose a half-norming x in $B_X$ for its partial sum using only S-indices. For a missing position i, freeze the earlier indices. Push the ordered law of later indices to the law $\nu$ of $R_E x$, independent of the i-th index. The probability that the i-th term sees x equals $\int H\,d\nu=0$, by ordinary Borel Fubini on the two code spaces. Even if D is non-Borel, the inverse image of $\{H\ne0\}$ is empty. Thus the full sum evaluated at x equals the partial sum there. This yields factor 2 simultaneously for countably many tests. At each prefix preserve conull continuation sets for **all** larger finite lengths, by countable intersection. Extend coefficients by continuity. Bounded prefix projections give a basis and uniform suppressions give unconditional convergence.

## Limits

The hypothesis on the full power set cannot be replaced in this proof by ordinary Lebesgue measurability of fixed tests. The choices of normers must be measurable on the later tuple domain. The paper uses a stronger real-valued measurability hypothesis upstream. I did not verify the forcing argument.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct use. On a separable physical space one countable dense test set would force these bounded functionals to vanish simultaneously, contradicting the lower norm bound.
