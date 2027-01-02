---
name: Folded charge detection with a separate kernel bound
does: Reduce a periodic minimum weight bound to a narrow transfer graph and short-cylinder tests for the charges lost in folding.
use_when: Overlay reduces cost but can erase only a specified subgroup of the conserved boundary labels.
kind: computation-to-proof
field: Quantum error correction
status: proved
checked: Codex checked the abstract implications, including reducible pieces and potential signs. Large finite searches not replayed.
source: https://arxiv.org/pdf/2612.37460v1 Lemma 1, (12)–(18), cases 1–2, Figure 1 and Appendices A–C, PDF pp. 2–7 and 9–11
found: 2026-12-29
---

## Statement

PROVED · Conditional counting argument used for the gross code, stated with its structural hypotheses exposed. Suppose a periodic binary configuration of height \(rH\), \(r,H\) positive integers, has Hamming weight and carries a nonzero cut label \(a\) in an abelian group \(A\). Use the following data for every orientation and type needed to detect every nontrivial configuration.

1. A cost-nonincreasing fold sends the cut label to \(\pi(a)\) under a homomorphism. If nonzero, the fold yields a closed walk of length \(rH\) in a fixed finite directed graph. Edge weights are lower bounds for the respective row costs. For every edge require \(w(s,t)\ge c+\psi(t)-\psi(s)\), \(c>0\).
2. A second nonincreasing fold preserves \(a\) and gives \(r\) disjoint height-\(H\) pieces each carrying that label in fixed cut coordinates. Each piece decomposes into disjoint internally valid irreducibles, with additive labels. An irreducible with nonzero label in \(\ker\pi\) costs at least \(cH\). Any irreducible with nonzero label costs at least \(cH/2\).

Then the original weight is at least \(crH\).

## Why it works

CHECKED · In the visible case vertex potentials telescope even when a single open cylinder is too cheap. CITED · Shortest paths from a new source with zero edges to every vertex supply \(\psi\) when \(w-c\) has no negative cycle. In the lost case ignore zero-label pieces. A lone contributor must lie in the kernel, while any two pay the full price together. This works for any decomposition.

PROVED · For binary local checks enumerate irreducibles below the cutoff by rooting at one occupied position up to translations, then choosing a violated internal check and branching on each unused position it contains. A target support extending the partial one must contain such a repair. Stopping at the first valid subset cannot miss an irreducible since a proper valid subset would leave a valid disjoint difference. For checks spanning \(B\) rows, keep the pending syndrome in \(B-1\) rows as state and minimize over single-row realizations for edges.

## Limits

PROVED · In the application, translations \(x,y\) act on \(A=\mathbb F_2[x^{\pm1},y^{\pm1}]/(f,g)\) for the two check polynomials. The original periods act trivially on \(A\). Overlay columns modulo 6 by XOR on a \(12r\) square. The invisible labels are \((1+x^6)A\). Width 12 preserves all labels. The paper uses \(H=12,c=1\), and the two cut directions. The finite potential and branch exclusions are paper results only. One cheap **open** path does not refute the periodic bound.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — Try separating the exchange-odd two-copy transfer into observed and discarded modes. Test two identical channels with opposite folded labels first. A cost per closed path alone ignores the number of such paths, so a sum bound and a separate estimate on discarded modes are essential. See coverage.md. Outcome open.
- ARGUED · Asymptotic distance of translation-invariant quantum codes (2026-12-29) — test whether a bounded-width fold detects all but a subgroup admitting a uniform cylinder estimate.
