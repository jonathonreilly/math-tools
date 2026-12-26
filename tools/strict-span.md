---
name: A strict span penalty for dependent edge spaces
does: Turn any linear dependence among spaces attached to distinct edges into an extra dimension in the sum of endpoint ranks.
use_when: A dimension count just balances unless one can separate direct families from partially dependent ones.
kind: counting
field: Incidence geometry
status: proved
checked: Author of this entry checked minimal dependence, the direct-family exponent cancellation and the residual upper bound by hand.
source: §7.4 span and residual counts https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/tail.tex#L515-L655 | §5.1 containment https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-Sidorenkos-conjecture-September-23-2026/build/sections/orbits.tex#L91-L142
found: 2026-12-22
---

## Statement

**PROVED.** Place finite-dimensional subspaces \(H_e\) of one vector space over any field on the edges of a finite simple graph. Put \(k=\dim\sum_e H_e,\ k_i=\dim\sum_{e\ni i}H_e\). Then \(\sum_i k_i\ge2k\), with equality exactly for a direct family. If a minimal nondirect subfamily ends at \(e\) in some ordering of that subfamily and \(H_e\) meets the sum of its predecessors in dimension \(\delta\), then \(\sum_i k_i\ge2k+\delta\).

**PROVED** in the paper's application and **CHECKED** with general fixed edge dimensions. Take independent uniform Lagrangians \(L_i\) in a symplectic \(2D\)-space over \(\mathbb F_q\) for odd primes \(q\), with graph and \(D\) fixed. For prescribed \(h_e\ge0\), the probability that there exist direct \(H_{ij}\subseteq L_i\cap L_j\) of dimensions \(h_e\) is \(O(q^{-\sum_e h_e(h_e+1)/2})\). For nondirect witnesses, on each stratum of ranks \(k,k_i\) an upper bound is
\[
 O\left(q^{-D-k^2+\sum_e h_e(k-h_e)+\sum_i\binom{k_i}2}\right).
\]

## Why it works

**CHECKED.** Each edge increases either endpoint span by at least its increase of the global span. Expose a minimal dependence first. One endpoint of its last edge misses another edge of the dependence by simplicity. This endpoint sees a proper, hence direct, subfamily and gains the full last dimension. The extra \(\delta\ge1\) persists under all later additions.

For the dependent count choose the ambient span and then its edge spaces in at most \(O(q^{k(2D-k)+\sum h_e(k-h_e)})\) ways. Local containment costs \(O(q^{-Dk_i+\binom{k_i}2})\) by symplectic reduction, or gives zero if the local span is not isotropic. Apply the strict inequality. For direct families choose all basis vectors in sequence. Orthogonality to earlier vectors of the same or incident edges imposes independent equations by nondegeneracy. Dividing by basis counts gives exponent
\(2D\sum h_e-\sum h_e^2-\sum\binom{h_e}2-\sum_{e\sim f}h_eh_f\)
with unordered adjacent pairs. Local containment cancels the linear \(D\) terms and all cross terms.

**PROVED.** The source's remaining dimensions are 0 or 2. For \(m\le33\) nonzero pairs, \(\sum_i\binom{k_i}2\le618\). Even after restoring weight \(q^{2m}\), the dependent exponent is at most \(-D+m^2-2m+618\le-D+1641\), and the direct one is at most \(-m\).

## Limits

**CHECKED.** Two parallel edges carrying the same nonzero line give equality without directness. Pairwise zero intersection is weaker than directness. Local isotropy does not imply global isotropy. The count assumes the residual dimensions as input.

## Tried on

- ARGUED · Yang–Mills (2026-12-22) — No direct estimate. Linearized defect directions could have a span penalty, but the factor \(q^{-D}\) comes from independent high-dimensional finite geometry. Try a three-line dependence at a single gauge orbit first and discard if the density has no dimension penalty.
