---
name: Closing gaps by the next digit’s oscillation
does: Certify a finite union of intervals for the range of a perturbed mixed-radix expansion.
use_when: Cylinder values are discrete at one level but the next level can bridge their largest gap.
kind: local-to-global
field: Arithmetic distributions
status: proved
checked: Codex checked both endpoints and the nested compactness argument. No replay of the finite prime table.
source: https://doi.org/10.5281/zenodo.25655657 §5 pp. 5–7, Lemma 10 and Proposition 11
found: 2026-12-26
---

## Statement

PROVED in this abstract form in the argument. Let $f$ be continuous on a countable product of nonempty finite discrete spaces. At each prefix beyond and including depth $k_0$, fix one common tail after the next two digits. Suppose on this slice
$$f(r,s)=C+A_r+B_s+E_{rs},\qquad 0\le E_{rs}\le e.$$
Require the largest consecutive gap of sorted distinct $A_r$ (zero for a singleton) to be at most $\max B-\min B-e$. Then every cylinder from depth $k_0$ on has interval image, and the entire range is a finite union of compact intervals.

## Why it works

CHECKED. Each child's **hull** contains $C+A_r+[\min B+e,\max B]$ by testing the two extremizers of $B$. Hence consecutive hulls meet, so their union equals the parent hull. Descend along children whose hulls contain the target. Continuity on the compact product forces these hulls to shrink to a singleton. With signed errors of size $e$, lose $2e$ instead.

## Limits

A disconnected test slice does not disprove connectivity. For the paper's primes 11 and 13 the chosen crude test fails. To certify exactly $h$ components above the cutoff, separate $h$ outer groups and provide a connected union of inner intervals meeting every cylinder in each group. The paper reports such numerical enclosures. Their arithmetic is unverified here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Filling attainable action values gives no lower bound on their probability.
- Subsum sets of positive series (2026-12-26) — ARGUED, try the same test on interacting digits in the interval versus Cantor-set problem. Large signed mixed differences consume the overlap.
