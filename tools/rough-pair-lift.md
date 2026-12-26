---
name: Lifting a zero sum over a composite modulus by controlling every divisor
does: Represent every integer up to a cutoff by six positive rationals whose numerators divide one relatively small integer.
use_when: A prescribed numerator is difficult modulo a particular prime, but two complementary summands can both avoid all exceptional divisors.
kind: construction
field: Additive number theory
status: claimed
checked: CHECKED by reader as a hand derivation. Only scalar implications are checked in Lean. The composite-modulus argument is new to this report and has no external review.
source: §8 prime-modulus construction being extended https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/build/prescribed.tex#L226-L380 | §8 use in grouping https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/Short-Egyptian-fractions-September-25-2026.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Short-Egyptian-fractions-September-25-2026/build/prescribed.tex#L381-L497
found: 2026-12-26
---

## Statement

CHECKED · This is a proposed improvement of the method in [rational-divisors](rational-divisors.md). PROVED · The manuscript uses three primes, five products per prime and a possible parity correction. The result below uses two rough integers, including composite ones.

Fix \(0<\epsilon<1/8\), \(\theta=3/4+\epsilon,\ \lambda=3/4+2\epsilon\). Let \(P(X)\) be the product of the first \(\lceil\lambda\log_2 X\rceil\) primes, \(X\ge2\). For every sufficiently large integer \(u\) (threshold depending only on \(\epsilon\)), there are at most six positive terms
\[
 u=\sum e_i/t_i,\qquad e_i\mid P(2u)^2,\quad t_i\in\mathbb Z_{>0}.
\]
Repetitions are allowed. Thus for any fixed integer \(A>1\), \(Y=m^A,\ L=\log\log m\), all \(1\le u\le Y\) can use divisors of a single
\[
 K=P(2Y)^2\lfloor L\rfloor!,\qquad
 \log K\le(2\lambda A/\log 2+o(1))\log m\,L
\]
for all sufficiently large \(m\). The factorial covers the finitely many small exceptions. CITED · The prime number theorem as used in §8 gives the size bound and the fact that the largest prime in \(P(X)\) is \(O(\log X\log\log X)\).

## Why it works

**1. Control many moduli together.** CHECKED · Put \(X=2u,\ z=\log\log X,\ y=\exp(z^4),\ n=\lceil z^2\rceil\). Let \(B\) consist of all \(N=2^{\lceil\lambda\log_2 X\rceil}\ge X^\lambda\) divisors of \(P(X)\). Write \(\mu_d\) for the residue law of a uniform member of \(B\) modulo \(d\), \(c_d=\sum_a\mu_d(a)^2\). Call squarefree \(y<d\le X\) with at most \(n\) prime factors bad if \(c_d>d^{-\theta}\).

Each bad \(d\) has more than \(N^2d^{-\theta}/2\) ordered collisions of **distinct** divisors for large \(X\), since \(N^{-1}\le X^{-\lambda}\). Each nonzero difference has at most \(\log_2 P(X)\) distinct prime factors, so is divisible by at most \((1+\log_2 P(X))^n=\exp(O(z^3))\) squarefree integers of this kind. Double counting yields
\[
 \sum_{\rm bad} d^{-\theta}\le2(1+\log_2 P(X))^n,\qquad
 \sum_{\rm bad}1/d\le\exp\big(-(1-\theta)z^4+O(z^3)\big).
\]
It is the reciprocal sum that allows us to forbid **multiples** of bad moduli.

**2. Find two simultaneous good summands.** CHECKED · For \(1\le s<X\) remove the classes \(0,X\bmod p\) for every prime \(p\le y\). Let \(a_p\) be the number of distinct classes removed. Since \(X\) is even, \(a_2=1\) and no local factor vanishes. At least \(X z^{-C}\) choices remain for an absolute \(C\) and all large \(X\). Here are the details to avoid a short-interval or uniform sieve assumption.

Take the odd Bonferroni truncation of order \(k\in\{n,n+1\}\). By the Chinese remainder theorem the count for a subset of primes is \((X-1)\prod(a_p/p)\) up to absolute error at most \(\prod a_p\). The sum of endpoint errors is at most \((1+2y)^k=\exp(O(z^6))\). Write \(b=\sum a_p/p\). Since \(p^{1/\log y}\le e\) for \(p\le y\), the finite Euler product at \(1+1/\log y\) and integral comparison give \(b\le2e\log(1+\log y)=O(\log z)\). The omitted main-term proportion is at most \(\sum_{j>k}b^j/j!\), smaller than every fixed inverse power of \(z\). Indeed the successive ratio is at most \(1/2\) eventually and \(k!\ge(k/e)^k\). The full product is at least \(e^{-3b}\), since \(a_p/p\le2/3\). This proves the assertion.

Discard choices where either \(s\) or \(X-s\) is divisible by a bad modulus, by a square of a prime \(>y\), or has more than \(n\) distinct prime factors. The losses are bounded respectively by
\[
 2X\sum_{\rm bad}1/d,\qquad 2X\sum_{j>y}j^{-2},\qquad
 2X(1+\log X)\,2^{-n}.
\]
For the last inequality sum the number of squarefree divisors by interchanging the divisor and multiple. All losses are \(o(X z^{-C})\). Choose a surviving pair.

**3. Pay for all additive frequencies.** CHECKED · Let \(v\) be either summand. Every \(d>1\) dividing it satisfies \(c_d\le d^{-\theta}\), and \(B\) consists entirely of units modulo \(d\) because \(y\) exceeds the largest prime in \(P(X)\). Let \(\nu_d\) be the law of a product of two independent inputs of law \(\mu_d\). As an average of multiplicative permutations, \(\sum\nu_d^2\le c_d\). With the unnormalized character transform, Cauchy and additive orthogonality give for every \((a,d)=1\)
\[
 |\widehat\nu_d(a)|^2
 \le c_d\sum_{b\bmod d}|\widehat\mu_d(ab)|^2=d c_d^2.
\]
Parseval gives \(\sum_a|\widehat\nu_d(a)|^2\le d c_d\). Group each nonzero frequency modulo \(v\) by its reduced denominator \(d\). It contributes at that denominator via the pushforward law \(\nu_d\). Consequently
\[
 \sum_{a=1}^{v-1}|\widehat\nu_v(a)|^3
 \le\sum_{d\mid v,\ d>1} d^{3/2} c_d^2
 \le 2^n y^{-2\epsilon}<1.
\]
Fourier inversion now yields three positive products of members of \(B\) with sum \(v t\) for a positive integer \(t\). Each product divides \(P(X)^2\). Divide the three by \(2t\) to represent \(v/2\). Combining the two halves gives \(u\).

## Limits

CHECKED · Controlling only \(c_v\) misses frequencies induced from proper divisors. The powers must satisfy \(3/4<\theta<\lambda\) in this proof. The cutoff \(y\) leaves room for the sieve error because \(\log X=e^z\) eventually dominates \(z^6\), while \(z^4\) beats the \(O(z^3)\) collision loss. No effective onset, optimality or literature priority is claimed. The analytic estimates and Fourier argument are hand proofs. [Lean source](../work/openai/b36/DivisorChecks.lean) and kernel log check the rational collision budget, the sum of cubes over rows and the final positivity implication given their scalar hypotheses.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no application seen. The argument uses a single finite cyclic modulus with a divisor lattice and abundant units. It does not bound all spins of a compact gauge group.
- Erdős–Graham prescribed denominators (2026-12-26) · CHECKED, worked in the hand derivation of the improved length bound in [reserved denominator](reserved-denominator.md). The last test is whether the common numerator supply divides one integer of the stated size. Using a different non-nested supply for each summand could invalidate it.
