---
name: Periodic approximation to harmonic progression avoidance
does: Compare an extremal harmonic sum with finite extremal densities and a periodic bounded-step problem.
use_when: Finite constructions must be combined without creating forbidden patterns across blocks.
kind: comparison
field: Additive combinatorics
status: proved
checked: CHECKED by Codex by checking crossing triples, truncation losses and the periodic buffer length.
source: https://doi.org/10.5281/zenodo.25645238 reciprocal-density.pdf §§1–3, Theorems 1–3, pp. 1–2.
found: 2026-12-28
---

## Statement

**PROVED.** Fix \(k\ge3\). Let \(r(N),H(N)\) be the largest cardinality and largest reciprocal sum, respectively, among subsets of \(\{1,\ldots,N\}\) avoiding length-\(k\) progressions of positive integer step. Write \(a_j=2^{-j}r(2^j),\ S(N)=\sum_{0\le j\le\lfloor\log_2N\rfloor}a_j\). Let \(\beta(D)\) be the supremal density of periodic subsets of \(\mathbb Z\) avoiding those progressions with steps at most \(D\). For \(D=\lfloor(N-1)/(k-1)\rfloor\),
\[
 S(N)/12\le H(N)\le S(N),\qquad
 \beta(D)\le r(N)/N\le (1+D/N)\beta(D).
\]
Every infinite avoiding set has convergent reciprocal sum iff \(\sum_{D\ge1}\beta(D)/D<\infty\).

## Why it works

**CHECKED.** The dyadic upper bound sums intervals starting at \(2^j\). For each \(M=4^j\) put an extremizer on \([2M,3M-1]\). Earlier occupied points are at most \(3M/4-1\). In a crossing consecutive triple ending in this block, an earlier middle point has double smaller than the last point. A middle point in this block forces the first to be at least \(M+1\). Both are impossible. Every crossing longer progression contains such a triple.

When \(3\cdot4^J-1\le N<3\cdot4^{J+1}-1\), these blocks give at least \(\sum_{j=0}^J a_{2j}/3\). Halving intervals makes \(a_j\) nonincreasing, so \(S(N)\le4\sum_{j=0}^J a_{2j}\). Handle \(N=1\) directly. The same infinite union works for divergence. Average periodic sets on length-\(N\) windows in one direction, and repeat an extremizer with exactly \(D\) empty sites between copies in the other. Dyadic condensation for the monotone periodic density completes the comparison.

## Limits

**CITED** the dyadic equivalence itself is classical. These constants give no decay. The separate v3 density synthesis assumes structural input, including the prepared inverse step and polynomial recurrence. No independent proof of that input or replay of the Lean packages here.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No direct use. Exact avoidance by a deterministic buffer is unavailable for the Wilson measure.
- Erdős's progression and reciprocal-sum question (2026-12-28), ARGUED. A finite-range formulation for quantitative estimates. Any finite table without a bound on the tail fails to establish summability.
