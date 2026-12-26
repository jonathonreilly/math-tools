---
name: Two unexposed product blocks in a correlated list
does: Prove Fourier cancellation for exponentially many products made from only linearly many random factors.
use_when: Two list entries share most of their randomness but typically differ in many labeled positions.
kind: concentration
field: Analytic number theory
status: proved
checked: CHECKED by reader for conditional independence, atom exponents and the composite-modulus orthogonality step. The companion deterministic phase bound was not checked.
source: §4 random products https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/build/random.tex#L1-L157
found: 2026-12-26
---

## Statement

PROVED · For sufficiently large real \(S\), put \(m=\lfloor S/\log S\rfloor\). Take \(2m\) independent samples \(p_{j,b}\) with replacement from a uniform pool of at least \(S^{99}\) primes in \([S^{100},2S^{100}]\). For \(I\in\{0,1\}^m\) put \(t_I=\prod_j p_{j,I_j}\). If \(u,l\) are positive integers, \(10^5\log S\le V=\log u\le S,\ w=\min(m,V),\ l\le e^{0.005 w}\), then
\[
 \mathbb E\left|2^{-m}\sum_I e^{2\pi i l t_I/u}\right|^2\le e^{-0.01w}.
\]

## Why it works

PROVED · In the square, pairs differing in fewer than \(m/4\) positions have proportion at most \(2^{m/4}(3/4)^m\le e^{-m/16}\). For every other pair select two disjoint groups of \(s=\lfloor0.75V/(100\log S)\rfloor\) differing positions using only the labels. Expose all except the first word's samples there. The other word is fixed, the first is \(U_0U_1U_2\) with the last two independent fresh products.

CHECKED · Reduce \(lU_0/u=c/q\). To have \(q<u^{0.9}\) needs at least \(\lceil0.08V/(101\log S)\rceil\) exposed factors hitting prime divisors of \(u\). A union bound over at most \(S\) positions, each hitting with probability at most \(S^{-98}\), costs at most \(u^{-0.05}\). Otherwise each product is at most \(u^{0.7575}<q\). Its largest atom is at most \(s!/S^{99s}\le S^{-98s}\le u^{-0.7252}\) by unique factorization and \(s\ge0.74V/(100\log S)\). For residue laws \(a,b\), orthogonality and Cauchy give a bilinear bound \(\sqrt q\|a\|_2\|b\|_2\le u^{-0.2}\). Add all three errors.

## Limits

CHECKED · Equal values are harmless. Shared sample labels are not. The conditional division into groups cannot inspect sample values. The bound is a second moment over the pool draws, so simultaneous conclusions require further counting.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Two fresh portions of a loop do not give this bilinear kernel. For group multiplication the corresponding character of a product can even factor in a one-dimensional representation.
