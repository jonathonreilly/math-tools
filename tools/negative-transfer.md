---
name: One-sided quantifier games on minimal path obstructions
does: Separate hereditary first-order definability from hereditary negative formulas by transferring only absent relations.
use_when: A property has arbitrarily long minimal induced obstructions and its proposed definition contains only negative literals.
kind: logic
field: Finite model theory
status: proved
checked: CHECKED by Codex by hand via the component handshake lemma and a midpoint strategy for both quantifiers.
source: https://doi.org/10.5281/zenodo.25656988 §§4–6, pp. 4–8, Thms 4.3 and 6.3
found: 2026-12-26
---

## Statement

PROVED. On finite nonempty structures with two binary relations E,N, let C consist of structures with no N-pair inside any component of the undirected reflexive-transitive closure of E. It is a constraint satisfaction class (map components into distinct natural numbers, interpreting E by equality and N by inequality). C is the class in which all nonempty induced substructures satisfy one first-order sentence, but no prenex sentence with a CNF matrix of only negated relations and disequalities works this way. Connected clauses are unnecessary for the separation.

## Why it works

Forbid N-loops and the following pattern in the whole current structure. Distinct N-related vertices have degree one in the simple symmetrization of E and every other vertex has degree two. CHECKED. The two odd vertices must be in the same component by the handshake lemma. Conversely a shortest offending E-path is chordless, so its induced structure realizes this test.

PROVED transfer. For prefix length k take two reflexive E-cliques of size \(M>k\) with N all cross pairs, versus the path \(0\to1\to\cdots\to n,\ n\ge4\cdot2^k\) with sole N-pair \((0,n)\). Match assigned points injectively side by side, preserving repeats. Leave an open gap of width ≥ \(4\cdot2^r\) between the two occupied sides with r moves left. Start with cuts 0,n. For an existential witness in a clique take the midpoint on the path and assign it to that side, shrinking the gap. For a universal choice on the path take a fresh point of its matching clique, assigning a point inside the gap to its nearer side. Reuse matched points. CHECKED. This keeps at least half the gap. Path atoms imply clique atoms on assigned tuples. Negative truth therefore travels from cliques to path. Every proper nonempty induced subpath structure belongs to C since a deletion breaks the conflict. Thus the whole bad path passes the hereditary test.

## Limits

Finite structures matter for the degree test. Positive relational literals destroy the implication used by the game. The reported Lean certificate was not replayed.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A language restricted to negative literals is not a model of the mixed signs in the pressure estimate.
