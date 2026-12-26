---
name: Turning modular zero sums into a rational additive basis
does: Cover an interval by bounded sums of divisors of one integer with individual positive integer denominators.
use_when: A common multiplier may be removed after lifting a congruence, and the set has many distinct small-prime reductions.
kind: construction
field: Additive number theory
status: proved
checked: CHECKED by reader for positive lifting and a three-product refinement via Parseval. The prime input is cited only.
source: §8 common divisor supply https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/build/prescribed.tex#L226-L380
found: 2026-12-26
---

## Statement

PROVED · For all sufficiently large integers \(m\) let \(Y=m^4,\ L=\log\log m,\ P(v)\) be the product of the first \(\lceil4\log_2 v\rceil\) primes and \(K=P(Y)^2\lfloor L\rfloor!\). Then \(K>m,\ \log K\le(32/\log 2+o(1))\log m\log\log m\). Every integer \(1\le s\le Y\) is a sum of at most **16** terms \(e_i/t_i\) with positive integral \(e_i\mid K,\ t_i\ge1\), allowing repetitions. CHECKED · With the same cited inputs, **10** terms suffice by the following refinement. A separate [composite-modulus argument](rough-pair-lift.md) gives a proposed six-term version. Its primorial divides the one here for large inputs.

## Why it works

PROVED · For large odd \(u\) take all \(N\ge u^4\) divisors of \(P(u)\). If their residues occupy at most \(p^{3/4}\) classes for \(p\le u\), at least \(N^2/(2u^{3/4})\) ordered distinct pairs coincide there. Each difference has at most \(\log_2 P(u)\) prime factors. Thus there are at most \(2u^{3/4}\log_2 P(u)\) exceptional primes. CITED · The prime number theorem gives \(\log P(u)=O(\log u\log\log u)\) and the stated size estimate. Quantitative Vinogradov gives \(\gg u^2/\log^3 u\) ordered prime triples for odd \(u\). Each exceptional prime spoils at most \(3u\), so a triple avoids them all.

For each good prime let \(H\) be the residue set, \(h=|H|>p^{3/4}\). A sum of products of two members of \(H\) equal to zero modulo \(p\) lifts to a **positive** sum of divisors of \(P(u)^2\). Divide them by the sum divided by \(p\). PROVED · The manuscript uses five products. CHECKED · If zero is available use one. Otherwise the product law \(\mu\) of two independent uniform members has maximum atom at most \(1/h\). For \(\widehat\mu(r)=\sum_x\mu(x)e^{2\pi i rx/p}\), bilinear orthogonality gives \(|\widehat\mu(r)|\le\sqrt p/h\) off zero. Hence
\[
 \sum_{r\ne0}|\widehat\mu(r)|^3
 \le (\sqrt p/h)(p\sum_x\mu(x)^2-1)
 \le(\sqrt p/h)(p/h-1)<1 .
\]
Fourier inversion gives a zero sum of three products. The polynomial implication from \(h^4>p^3\) is checked over rationals in parsevalMargin. The real inequality follows by the same comparison of nonnegative squares. See the [Lean source](../work/openai/b36/Checks.lean) and output. Three primes cost nine terms. For even \(s\) apply to \(s-1\) and add one. Small exceptions divide the factorial eventually.

## Limits

CHECKED · The three denominators for the three primes can differ. No distinctness or useful bound on the multipliers follows. The threshold for the triple theorem must be independent of \(m\).

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. There is no operation dividing a positive Wilson configuration by the integer multiplier supplied after lifting.
- Erdős–Straus conjecture (2026-12-26) · ARGUED, untested. For \(4/n\), the divisors must divide \(n\) itself and the budget is three. A prime \(n\) already defeats the large residue-set premise of this design.
