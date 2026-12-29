---
name: Canonical column prefixes with simultaneous row ordering
does: Certify safe symmetry pruning at every depth of a column search despite lexicographic constraints coupling fixed and free columns.
use_when: A binary matrix problem is invariant under row permutations and column permutations within a fixed profile.
kind: computation-to-proof
field: Extremal combinatorics
status: proved
checked: CHECKED (Codex) by proving that one global representative satisfies every prefix test. No proof logs or encoders replayed.
source: https://github.com/stjordanis/miplib2017-and-combinatorics-certified-papers/blob/455b57be30d733e8ee03d60bc3dc00bd4be6e583/combinatorics_and_graph_theory/25012034_zarankiewicz_z15_20_bound/files/zk33_v4_1.pdf pp. 7–9, Lemmas 6–9 and Thm 10, §8 on p. 11
found: 2026-12-28
---

## Statement

PROVED. Fix an ordered column-sum profile and a feasible class invariant under all row permutations and permutations among equal-sum columns. Assume the encoding admits every feasible matrix with rows in decreasing lexicographic order and equal-sum columns likewise, ties permitted. Branch by fixing entire successive columns. Start with the first column’s ones on top. Within each equal-prefix row run enumerate all possible leading-one counts adding to the next column sum.

Close a node by valid infeasibility evidence under its prefix, a directly forbidden pattern, a witness of noncanonicity as below, or closure of **all** its children. Closure of the root implies emptiness.

## Why it works

CHECKED. Read columns top to bottom, concatenating from left to right, one greater than zero. Choose the greatest full word in an orbit. Swapping two out-of-order rows increases this word at their first differing column. Swapping out-of-order columns of equal sum also increases it. Hence both ordering constraints hold. If permuting already fixed equal-sum columns and sorting rows lexicographically gives a greater prefix, extend the column permutation by identity and apply the same row permutation globally. This improves the full word regardless of the suffix, impossible. Thus some solution survives every level if any exists.

## Limits

CHECKED. Noncanonical nodes can be satisfiable. Do not certify their unsatisfiability from symmetry. An extra order selecting a different representative or a split that is not an initial segment of the comparison word needs a fresh compatibility proof. The paper’s older checker can accept an unsupported final empty clause (§2.1). The strict later runs do not repair all earlier dependencies.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. A finite spin truncation would first need controlled tails and a symmetry acting on the entire feasible set.
- Zarankiewicz problem (2026-12-28) — PROVED combinatorial pruning applies to fixed profiles in any forbidden rectangle problem. Test the chosen word order on fixed and free equal-degree columns first.
