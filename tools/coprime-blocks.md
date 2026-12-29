---
name: Fixed count rounding in coprime digit bases
does: Round two constant blocks to exact counts with logarithmic interval error and squared logarithmic variance of translated overlaps.
use_when: Many shifts of separately rounded blocks must all approximate product counts.
kind: construction
field: Discrepancy and additive combinatorics
status: proved
checked: Codex checked conditional orthogonality, count repair and the block balance by hand.
source: https://hexagonmath.org/2612.07534v1 §§9.3–9.4, Lemma 9.1 and Theorem 9.2, pp. 20–23
found: 2026-12-27
---

## Statement

**PROVED** Fix η>0 and finitely many distinct primes b>1+1/η. For all sufficiently large L and integer 0≤r≤L there is a random length-L binary word X in each base with exactly r ones, E X_i=p=r/L, every interval of t letters having tp+O(log(2L)) ones, and E X_i(1−X_j) ≤ p(1−p)+η for i≠j. For independent words X,Y in different bases with densities p,q and any fixed pair of forward intervals of common length t, the aligned 10 count Z has mean tp(1−q), absolute deviation and variance both O(log²(2L)). Constants depend on the bases and η.

## Why it works

**CHECKED** Start identically p. In the single fractional residue class of value u mod b^{i−1}, randomly permute floor(bu) ones, the fractional remainder and enough zeros across its b subclasses. Stop at ceil(log_b L), round the possible last bit, repair the total by O(log L) flips and rotate uniformly. Each level increment has zero conditional mean per site and zero sum of its residue coefficients. Its interval sum costs ≤ b. For two different bases, each pair of residues occurs with count error ≤1 by the Chinese remainder theorem. Hence each cross-level sum costs ≤ bb′. Distinct level pairs are orthogonal by conditioning on one word and the earlier history of the other. Include linear terms as level zero. There are O(log² L) terms. Rotations cut the comparison into at most three pieces. Repairs add O(log L) to the root mean square. At the first split different digits have covariance ≥ −1/[4(b−1)] by sampling without replacement. Equal digits are jointly one with probability at least floor(bp)/b before repair. The random rotation exposes a fixed pair to O(log L/L) repair probability.

**PROVED** For the overlap application put different primes on consecutive groups shorter than any competitive lag. Colour block-pair comparisons into boundedly many disjoint families. Bernstein gives leading error O(√((N/L)log N) log L). Matching the O(L) sampling cost gives L of order N^{1/3} log N.

## Limits

**ARGUED** Same-base nearby shifts require separate slack. The expectation is for fixed alignments, without data-dependent selection. I did not verify the variable block refinement or numerical constants for extremal profiles.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use identified. Product means and coprime translated indices do not represent correlations of the Wilson field.
- Erdős minimum overlap (2026-12-27) — PROVED application when the zero-lag continuum value is strictly below the peak. A peak at zero would remove the short-shift margin.
