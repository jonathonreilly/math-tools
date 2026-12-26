---
name: Witness compression for modular clique coloring
does: Compute minimum black cost with both colors on every maximal clique in time exponential only in modular width.
use_when: A child may violate a constraint locally but a whole quotient clique must witness a global violation.
kind: counting
field: Graph algorithms
status: proved
checked: CHECKED by scan author by reconstructing the white recoloring and black witness minimizations.
source: https://arxiv.org/pdf/2612.40412v1 §6.2 pp. 31–35, Lemmas 28–31 and Theorem 32
found: 2026-12-26
---

## Statement

PROVED. For a nonempty finite simple graph with a modular decomposition, let $w$ be the largest arity of a prime node (zero if none). Disjoint unions and full joins are exempt. The minimum number of black vertices in a two-coloring with no monochromatic inclusion-maximal clique, or infinity if infeasible, takes $O^*(3^w)$ time and $O^*(2^w)$ space, suppressing polynomial factors.

## Why it works

PROVED. For each module store minimum costs for two existence bits, white and black monochromatic maximal cliques. A leaf has costs 0 at 10 and 1 at 01. Unavailable states cost infinity. Combine by componentwise OR for unions and AND for joins, minimizing summed costs. At a substitution with quotient $H$ of arity $r$, a maximal clique picks one maximal clique in each child of a maximal clique of $H$. Precompute by upward Boolean subset sums whether $S$ contains such a quotient clique, denoted $F(S)$. Thus the parent bits are $F(W),F(B)$ for child support sets.

CHECKED. Type 10 costs zero. For 00 replace any child of type 11 by all white. This preserves $W$ and shrinks $B$, leaving only $3^r$ choices. For a black bit of one, enumerate $W$ and one maximal clique $C$ witnessing black. Fix white bits exactly, force black inside $C$ and take the cheaper black bit independently elsewhere. Every feasible tuple has a witness and every finite minimum realizes the required type. CITED maximal clique bound $3^{r/3}$ gives $2^r3^{r/3}<3^r$. Read 00 at the root.

## Limits

Maximality is in the complete quotient, even when testing a subset. Keep 11 in the tables. Singletons count, so an isolated vertex at the root forbids a solution. The width algorithm and the paper's hardness reductions were not verified.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen. A continuous boundary law has no known two-bit substitution rule.
- Strongly chordal minimum clique bicoloring (question on p. 6), ARGUED, untested. Check whether a clique separator admits the same witness summary before attempting a polynomial recurrence.
