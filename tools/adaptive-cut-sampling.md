---
name: Sampling an adaptive cut under integrated moment bounds
does: Upgrade tests depending on one site each to the expected cut norm after all sites are seen.
use_when: Entries need not be uniformly small, but expected degrees are controlled conditionally and row squares are small on average.
kind: concentration
field: Random matrices and analytic number theory
status: proved
checked: CHECKED by Codex by recomputing the sampling, deletion and entropy losses. No check of the arithmetic row-multiplicity bounds.
source: Sampling the integral cut comparison https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-joint-Dickman-law-for-consecutive-integers-September-24-2026/build/sections/sampling.tex#L1-L442
found: 2026-12-26
---

## Statement

PROVED for the following scales. Let \(B\to\infty,\ M\asymp B^{0.32}\). Let \(S_i\) be independent finite-valued random types. Let \(K_{ij}=K_{ij}(S_i,S_j)\) be real symmetric with zero diagonal and symmetric nonnegative zero-diagonal envelope \(H_{ij}(S_i,S_j)\ge |K_{ij}|\). Uniformly in \(i\) require
\[
 E[\sum_j H_{ij}\mid S_i]\le C,\qquad \sum_j E H_{ij}^2\le C B^{-0.21}.
\]
Suppose for fixed \(a\ge0\), uniformly over deterministic functions \(g_i,h_i\) into \([-1,1]\),
\[
 M^{-1}\big|\sum_{ij} E K_{ij}g_i(S_i)h_j(S_j)\big|\le a+o(1).
\]
Then \(E[M^{-1}\max_{\epsilon_i,\delta_j=\pm1}|\sum_{ij}K_{ij}\epsilon_i\delta_j|]\le a+o(1)\). The normalization is by \(M\).

## Why it works

1. By conditional independence, the expected conditional variance of each envelope degree is \(O(B^{-0.21})\). A union bound gives all degrees at most \(d=C'B^{0.07}\) except with probability \(O(B^{-0.03})\). Markov gives \(\sum K_{ij}^2/M\le B^{-0.20}\) except with probability \(O(B^{-0.01})\). The average degree has bounded second moment, so these exceptions cost \(o(1)\).
2. Sample \(m=\lfloor MB^{-0.18}\rfloor\) columns without replacement from an optimal cut, keeping their signs. Use the signs of their signed row sums to predict row signs. Unbiased rescaling, the variance bound \((M/m)\sum_j K_{ij}^2\) per row and a factor two for sign errors give normalized loss at most \(2\sqrt{(M/m)B^{-0.20}}\) for some sample. Delete its indices on both sides at cost \(2md/M\).
3. For each **fixed** sample and sign assignment condition on sampled types only. Predicted signs on remaining rows are now single-site functions. Optimize remaining column signs by summing absolute column sums divided by \(M\). Replacing each sum by its mean conditional on its column type costs \(O(B^{-0.105})\) on average by independence and symmetry. The sign of that mean is an allowed test. Set deleted tests to zero.
4. On the induced degree event this objective is \(4d/M\)-Lipschitz in Hamming distance. Count changed rows and columns in both configurations. Cap at a fixed number above \(a+2\), extend by infimum of value plus distance times the constant, and cap again. The mean increases by \(o(1)\) since the induced degree event still has high probability. CITED bounded differences gives upper tail \(\exp(-t^2M/(8d^2))\). For fixed small \(t>0\), this beats \(\binom Mm2^m\) since its log is \(O(B^{0.14}\log B)\) versus order \(B^{0.18}\). Pay the original degree exception just once. Send \(t\) to zero.

## Limits

Conditioning on the optimizer would bias the sites. Union-bounding the polynomial degree failure over all assignments would also fail. A maximum over exponentially many external parameters needs fresh entropy estimates. A cut bound does not give operator norm or trace control. For instance, the normalized adjacency of a clique of \(k=\lfloor\sqrt M\rfloor\) vertices with all others isolated has degree at most one, row squares at most \(1/(k-1)\), cut norm \(k/M\) and eigenvalue one.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, failed as a trace criterion). Even if independent types could be obtained by conditioning separated blocks, the clique test allows a localized mode. Require a Wilson-specific exclusion of those modes before using adaptive tests for a full trace. The bounded observable conclusion remains useful.
- Sparse graph limit problems (2026-12-26, ARGUED, untested). Try on latent vertex models whose edge weights have rare large rows. Check the conditional mean degree first.
