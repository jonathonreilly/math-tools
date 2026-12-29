---
name: Orbit counts before cyclic difference completion
does: Separate a resolution-preserving symmetry search into a small incidence matrix and an exact difference assignment.
use_when: A fixed parallel class uses some pair orbits before development of the moving classes.
kind: counting
field: Block designs
status: proved
checked: Codex checked the fixed-class count, pair capacities and converse. Enumeration and the alternate classification path were not replayed.
source: https://doi.org/10.5281/zenodo.25642750 §§3–5, pp. 3–6, Lemmas 3.1–3.3 and Propositions 4.1–4.2
found: 2026-12-28
---

## Statement

**PROVED.** A resolvable design on 45 points with blocks of size five covering every pair once, with an order-five permutation preserving the resolution, is equivalent to a completion of the following data. There are zero or five fixed points $F$ and the remaining point orbits are copies of $\mathbb Z/5$, translated together. One parallel class consists of $F$ if present, whole orbits of type O and, optionally, five transversals taking equal coordinates across five other orbits of type T. All orbits are of these types.

Choose two groups of nine base columns. Use a row for each fixed point and for each moving orbit. Nonnegative integer entries sum to five per column and to row size per group. O entries are at most one. T entries are at most two with exactly two twos per row across both groups. Distinct row dot products must be zero for two fixed points, one for a fixed point and a moving orbit, four for two T rows, five otherwise.

Replace each moving entry by a subset of $\mathbb Z/5$ of that size, partitioning the residues in each row and group. The two doubles of a T row must use distinct unsigned differences. Across each pair of moving rows, take all ordered coordinate differences in common columns with row order fixed. No difference may repeat, and zero is forbidden for two T rows. Develop each group by all five translations and add the fixed class.

## Why it works

**CHECKED.** Two fixed points force their block to be fixed pointwise. Any outside point lies in 11 blocks, bounding the fixed subsystem by 11 points, and the design parameters and congruence leave zero or five fixed points. The 11 classes have $1\bmod5$ fixed classes, each consuming at least four of at most nine fixed blocks. Thus there is exactly one. Its five moving blocks, if present, are transversals after relabeling origins. Other classes form two five-cycles.

**CHECKED.** A moving orbit has two internal pair orbits and two different moving rows have five cross pair orbits. Whole-orbit blocks exhaust the internal pairs. Transversals consume difference zero between T rows. Counts therefore give the stated dot products. A T triple would use three pairs against capacity two. Once totals are saturated, forbidding repetitions forces complete coverage. The row partitions give resolvability independently.

## Limits

**PROVED** as a reduction. The paper reports no completions by a computer search. **ARGUED** the reduction alone makes no nonexistence claim. Independent translations of T origins would destroy the prescribed zero difference.

## Tried on

- **ARGUED · Existence of a resolvable 2-(45,5,1) design (2026-12-28), open in the source.** The method tests a preserved resolution. An order-five action moving all resolutions bypasses the search.
- **ARGUED · Yang–Mills (2026-12-28), no use seen.** Translation symmetry does not impose an exact pair-cover capacity on fluctuating plaquettes.
