---
name: Complement symmetry by summing unordered corner labels
does: Converts a global boundary complement into local equalities of weights for a four-colour face model.
use_when: Every edge has one chosen endpoint, opposite corners carry complementary pairs and chosen vertices have one, two adjacent or four incident faces.
kind: counting
field: Enumerative combinatorics
status: proved
checked: Codex checked the local multiplicities, the induction and an explicit three-corner failure by hand.
source: https://doi.org/10.5281/zenodo.25647057 §§4–6, Lemma 5.3, Proposition 5.5 and Theorem 6.1, pp. 5–9.
found: 2026-12-26
---

## Statement

PROVED. Take the square faces with lower-left coordinates \(0\le j<i\le m\). Colour edges from \(\{1,2,3,4\}\). On each face \((k,k-1)\) prescribe distinct west and north colours, with unordered pair \(U_k\). The number of extensions making each face rainbow is invariant under simultaneous \(U_k\mapsto U_k^c\), independently of the input orders. It also equals the count for the rule that the south and east colours are a permutation of the **same** distinct west and north colours, with the original inputs.

## Why it works

CHECKED. Forget the order of each prescribed pair, multiplying the count by \(2^m\). At vertices with \(x-y\) even record the two colours of each face corner. Opposite recorded corners must be complementary. Each edge has one even endpoint, so multiplicities factor over these vertices. A single corner costs 2, two consecutive corners cost the intersection size, both complement invariant. Four cyclic pairs cost 2 if identical and otherwise at most 1 since some shared colour is forced. A realizable nonconstant cycle is, up to rotation and renaming, \(a,b,a,c\) or \(a,b,c,d\). Complemented pairs are realized by \(d,c,d,b\) or \(c,d,a,b\), respectively. This proves the symmetry. Peeling the first layer makes the rainbow rule with complemented inputs identical in its output choices to the same-pair rule. Induct on the remaining triangle.

## Limits

Three consecutive corners break it. Pairs \(12,13,14\) force both inner colours to be 1 and give zero choices. Complements \(34,24,23\) admit \(3,4,2,3\). No unweighted symmetry automatically survives unequal colour weights.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Split oriented plaquettes at even vertices, then test the proposed relabeling on a single Haar-integrated star with all other representations trivial. Fundamental and trivial channels have different dimensions and Wilson coefficients. Failure at one star kills an exact local symmetry.
- Natural bijection for rank-four interlacing arrays and rainbow grids (2026-12-26) — ARGUED, open in the source. The factorization proves equality but leaves choices of local bijections.
