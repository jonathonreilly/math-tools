---
name: Decoupling determinant signs with a single free row
does: Prove asymptotic independence of edge signs even when many differences share a matrix.
use_when: A mixed moment can be attacked at a vertex of low selected degree while all nonincident factors stay fixed.
kind: concentration
field: Random symmetric matrices
status: proved
checked: Author of this entry checked the conditioning order, nullity exponent and Fourier bound by hand.
source: §4.1 symmetric counts https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/transverse.tex#L38-L108 | §4.3 joint determinant signs https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/transverse.tex#L447-L589
found: 2026-12-22
---

## Statement

**PROVED** for the manuscript's graph of maximum degree six and even \(D\ge12\). **CHECKED** extension by the same proof. Fix a finite simple graph such that every nonempty edge subset has a vertex incident to between 1 and \(d\) of those edges. Let \(D\) be fixed and even, \(N=D-1>d\), and \(b(N-d)>d\) for \(b(u)=u(u+1)/2\). Assign independent uniform symmetric \(D\times D\) matrices \(X_i\) over \(\mathbb F_q\) for odd primes \(q\). With \(\chi\) the quadratic character, \(\chi(0)=0\), the law of
\[
 (\chi(\det(X_i-X_k)))_{ik\in E}
\]
differs from independent fair signs by \(O_{D,E}(q^{-1/2})\) in total variation, including zero outcomes.

## Why it works

**CHECKED.** For a nonempty product of edge signs select such a vertex \(i\) of degree \(s\) in the product. Write \(X_i\) in blocks \(a_i,z_i^T,z_i,W_i\) with \(a_i\) scalar. Given \(W_i\), the \(M_k=W_i-W_k\) for selected neighbors are independent uniform. Except on an event of probability \(O(q^{-1}+q^{s-b(N-s)})\), they are invertible and every nontrivial combination of their inverses has rank at least \(s+1\). Indeed first use independent unrestricted symmetric matrices for the inverses. Any fixed nonzero combination is uniform. Counting possible \(u\)-dimensional radicals gives probability \(O(q^{-b(u)})\) for nullity at least \(u\). Union bound and then condition on invertibility.

Now fix everything except \(z_i\). The determinant factors into \(\det M_k\) times \(h_k=a_i-a_k-(z_i-z_k)^TM_k^{-1}(z_i-z_k)\). Every nonzero additive Fourier coefficient of the \(s\)-tuple of \(h_k\)'s has modulus at most \(q^{-(s+1)/2}\). Squaring and differencing with a uniform shift kills all shifts outside the quadratic radical. Parseval and Cauchy–Schwarz give total variation at most \(q^{-1/2}/2\) from uniform. Uniform character products have zero mean, proving the mixed moment bound. Replace zero outcomes by one at cost \(O_E(q^{-1})\), then invert the sign moments.

## Limits

**ARGUED.** Constants can grow exponentially in the graph size when moments are inverted. A high degree vertex is harmless if every selected subgraph still offers a low degree vertex. Marginal balance alone does not give the conclusion.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No application identified. An incidence with one free Haar variable is a useful local test, but the Gibbs weight changes its conditional law and the large-field parameter has no counterpart.
