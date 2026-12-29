---
name: Auditing an unlabelled triple enumeration by deletion mass
does: Checks completeness of linear triple systems with restricted short cycles using only extension counts and automorphism orders.
use_when: An exhaustive search produces orbit representatives and missed isomorphism classes would invalidate the result.
kind: computation-to-proof
field: Combinatorics and quantum foundations
status: proved
checked: Codex checked the deletion bijection, short-cycle cases and factorials by hand.
source: https://doi.org/10.5281/zenodo.25647268 §4, Proposition 4.1, p. 8, with Definition 2.4 on p. 4.
found: 2026-12-26
---

## Statement

PROVED. Let \(\mathcal S(n,b)\) contain one representative of each isomorphism class of \(b\) triples covering \(n\) points, with at most one shared point per pair of triples. In their union of triangles require no 4-cycle and no other triangle. Include the empty structure at \((0,0)\). Let \(e_i(A)\) count unordered \(i\)-subsets whose points are pairwise at graph distance at least four, allowing infinity. Then for \(b\ge1\)
\[
 b\sum_{B\in\mathcal S(n,b)}\frac1{|\mathrm{Aut} B|}
 =\sum_{j=0}^{\min(3,n)}\frac1{j!}
 \sum_{A\in\mathcal S(n-j,b-1)}\frac{e_{3-j}(A)}{|\mathrm{Aut} A|}.
\]

## Why it works

CHECKED. Mark a triple in a labelled structure, remove it and delete its \(j\) private vertices. Its old vertices must be far apart, since distances 1, 2, 3 would repeat an edge, add a triangle, or close a 4-cycle. Conversely any new short cycle using one or two of the added edges would supply just such a path. Using all three gives the intended triangle. Choose the private labels in \(\binom nj\) ways and divide the labelled count by \(n!\), leaving \(1/j!\). The single triple check gives \(1/6\) on each side.

## Limits

Equality certifies completeness only after validity, nonduplication, correct automorphism sizes and completeness of the smaller layers are established. The paper's Kochen–Specker bound explicitly assumes enumeration and certificate checks. I did not rerun them.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use seen. An orbit audit of finite polymers still needs a cutoff-uniform tail.
- Minimum Kochen–Specker cardinality (2026-12-26) — PROVED recurrence in the source. ARGUED, useful for auditing larger searches, with geometric realizability still separate.
