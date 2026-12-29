---
name: Recovering small sets by intersecting projection lifts
does: Eliminate the fiber-size loss of a quotient cover by controlling collisions on the surviving candidate set.
use_when: Quotients almost preserve the target but lifting one cover admits many spurious preimages.
kind: local-to-global
field: Finite geometry
status: proved
checked: Codex checked the recurrence, the original-support loss and the dimension threshold.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-Logarithmic-Exponents-for-Fixed-Off-Diagonal-Ramsey-Numbers-September-24-2026/paper.pdf (§3, repeated projection) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-Logarithmic-Exponents-for-Fixed-Off-Diagonal-Ramsey-Numbers-September-24-2026/build/sections/02-geometry.tex#L206-L322
found: 2026-12-28
---

## Statement

PROVED in the projective case. CHECKED abstract form. Start from \(S\subseteq A_0\) finite. At step \(i\) intersect \(A_{i-1}\) with the preimage of a set of at most \(m\ge1\) labels under \(\pi_i\), omitting any undefined points. Assume the lift misses at most \(\epsilon_i |S|\) of the **original** target. Suppose first fibers have size at most \(q\) and at later steps at most \(C|A_{i-1}|^2/N\) unordered distinct pairs in the current domain have equal defined images. Put \(\rho=\sqrt{2Cm/N}\). For \(t\ge2\),
\[
 |A_t|\le m\sum_{r=0}^{t-2}\rho^r+qm\rho^{t-1},\qquad
 |A_t\cap S|\ge (1-\sum_{i=1}^t\epsilon_i)|S|.
\]

## Why it works

For nonempty retained fibers of sizes \(k_i\), Cauchy–Schwarz bounds the excess above one per label by \(\sqrt{m\sum k_i(k_i-1)}\). Thus each later size is at most \(m+\rho |A_{\rm old}|\). The other inequality is a union bound. The target does not need independent misses.

PROVED use. Project \(\mathrm{PG}(j,q)\) from a point to dimension \(j-1\), cutting dual hyperplanes through that point. A pair collides only for centers on its joining line, probability \(O(q^{1-j})\). A fresh center can meet simultaneous Markov bounds for the current candidates and the original support. With \(j\ge4\) fixed and \(m\le q^{(j+1)/2+o(1)}\), take \(N=q^{j-1}\) to get \(\rho\le q^{(3-j)/4+o(1)}\). Eight calls with loss below .02 each leave over half the target and \(O(m)\) candidates. A quotient cap covering .99 of the images loses at most .01 of the original size plus the number of collapsed excess points and a possible center.

## Limits

At \(j=3\) this exponent gives no contraction. A collision guarantee averaged on the initial space need not hold on the survivors. In the paper centers are picked before fresh validation randomness. The low-dimensional description theorem was not independently checked.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, untested. For a finite truncation of a slab, ask whether several gauge-invariant projections recover the same low-energy subspace labels. Kill if a fiber contains many indistinguishable orthogonal states at all projections or \(m/N\) stays large. This cardinality bound has no spectral weights.
- Finite-field projection problems (2026-12-28) — ARGUED, test the estimate for correlated directions by bounding collisions on each retained set.
