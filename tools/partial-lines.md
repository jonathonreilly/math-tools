---
name: Forcing rational intercepts from partial modular incidences
does: Find one polynomial containing all sufficiently incident lattice points and charge off-intercept incidences on its lines.
use_when: Each point passes only some prime tests, each test permits a small pencil of slopes, and the point set is too large for curved components.
kind: rigidity
field: Inverse sieve
status: proved
checked: CHECKED by reader for the finite height threshold, nonlinear component summation and the pair count. The sampling argument producing sparse slope sets was not checked.
source: §8 lattice points https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-quadratic-bound-for-Jacobsthals-function-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-quadratic-bound-for-Jacobsthals-function-September-25-2026/build/sections/inverse.tex#L151-L237 | §8 interpolation and intercepts https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-quadratic-bound-for-Jacobsthals-function-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-quadratic-bound-for-Jacobsthals-function-September-25-2026/build/sections/inverse.tex#L590-L847
found: 2026-12-26
---

## Statement

PROVED · The following finite version isolates the interpolation and collision steps. Let \(S\ge1,\ D\ge1\) an integer degree, \(M=\binom{D+2}2\), and take lattice points \((q,b_q)\in[0,S]^2\) with distinct abscissae. Each prime \(p\) in a finite pool of size \(n\) with \(p\ge R>1\) specifies \(a_p\) and \(K_p\) allowed slopes modulo \(p\). Incidence means \(b_q=a_p-sq\bmod p\) for an allowed \(s\). Put
\[
 H=\left\lceil\left(\prod_p p^{(D+1)K_p}\right)^{1/M}\right\rceil .
\]
All points whose incident primes have product \(>MHS^D\) lie on one nonzero integral polynomial of degree at most \(D\). Except for \(O(D^4(1+S^{2/3}))\) points they lie on at most \(D\) lines. Any such line carrying \(N\ge2\) points has equation \(D'b_q=A'q+B'\), \(\gcd(A',D')=1,\ 1\le D'\le S/(N-1)\). Write \(B'/D'=A_0/D_0\) reduced with positive denominator. For primes \(p\nmid D'\) with \(D_0a_p\ne A_0\bmod p\), their total incidences \(I\) on these \(N\) points satisfy
\[
 I^2\le\Big(\sum_p K_p\Big)\big(N(N-1)\log S/\log R+I\big).
\]
Thus if each has at least \(h\) incidences, at least \(h-I/N-\log D'/\log R\) pool primes agree with the intercept.

## Why it works

CHECKED · Vanishing identically on each modular line costs at most \(D+1\) linear congruences. The coefficient box \([0,H]^M\) has more integer vectors than possible residues of those tests. Subtract colliding vectors. Every rich evaluation is divisible by more than its absolute bound. A nonlinear irreducible factor of degree \(d\) splits after cutting at singularities, tangencies, boundary and inflections into \(O(d^3)\) monotone strictly curved graphs and marked fibers by Bézout. Nonreal factors meet their distinct conjugates in at most \(d^2\) points. On each graph successive integer differences have distinct slopes and total length at most \(2S\) in the one-norm. The \(m\) shortest distinct vectors cost \(\gg m^{3/2}\). Summing even gives \(O(D^3(1+S^{2/3}))\).

For each unaligned prime each slope now permits at most one residue of \(q\). Cauchy on these classes and primes yields the inequality, since two abscissae can coincide modulo at most \(\log S/\log R\) primes. Writing \(g=\gcd(B',D')\), the equation gives \(g\mid q\). If \(q\) is squarefree and \(b_q\equiv a_l\bmod l\) for every prime \(l\mid q\), every nonaligning \(l\) divides \(g\). Thus \(D_0\) times their product is at most \(D'\).

## Limits

CHECKED · Fix all slope sets first. Sparse constraints per prime do not help unless each retained point has sufficient prime product. Distinct abscissae rule out a vertical line carrying the entire sample. No uniformity over different sampled lists follows automatically.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. Small real residuals cannot replace divisibility by a product of distinct primes.
- Inverse sieve problems (2026-12-26) · ARGUED, untested. Check whether a partial incidence hypothesis affords a degree balancing the two height costs before trying to classify the residual lines.
