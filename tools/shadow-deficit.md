---
name: Matching whole external shadows to charge an independence deficit
does: Lower-bound the loss of a hypergraph independent set from missed local optima in unmatched groups.
use_when: Local optima are unique but replacing several groups at once can create overlapping outside conflicts.
kind: local-to-global
field: Extremal hypergraphs
status: proved
checked: CHECKED by Codex by an alternating-path exchange and the seven-vertex counterexample
source: https://doi.org/10.5281/zenodo.25649555 p. 7 Theorem 1.4(1–2), pp. 36–37 §§6.1–6.2
found: 2026-12-26
---

## Statement

PROVED. In a finite hypergraph H choose pairwise disjoint nonempty vertex sets \(V_g\). Let \(L_g\) be the unique maximum independent set in each induced group, their union independent, and Y the remaining vertices outside all groups. Every edge meeting \(L_g\) must lie inside \(V_g\) or inside \(L_g\cup Y\) with nonempty intersection with Y. Join g to the full set \(p=e\cap Y\) for every such external edge e meeting \(L_g\), identifying equal sets. For any maximum-cardinality bipartite matching let F be the unmatched groups. Every independent A satisfies
\[
 \alpha(H)-|A|\ge\#\{g\in F:L_g\not\subseteq A\}.
\]

## Why it works

CHECKED. From F follow unmatched edges outward and matched edges back. Every reached shadow is matched, by absence of an augmenting path. Its partner is reached, and all neighbors of reached groups are reached. Reset every reached group to its unique optimum. For each reached shadow contained in A remove one of its vertices. This kills every possible new edge. Each such shadow has a different matched group whose optimum was missing, otherwise A already contained an edge. The unit gain in each pays for the removals, leaving the gains of F.

## Limits

One selected external vertex per edge loses the payment argument. Take singleton groups x and y and triples \(\{x,a,b\},\{y,a,c\},\{c,d,e\}\). The first and third are disjoint, so omitting x and c is optimal. Matching only through a can leave x unmatched, falsely charging one. I did not check the asymptotic sieve claims.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A cluster expansion would need a positive measure with hard conflicts and quantified local deficits.
- Erdős problem 327 and higher uniformity analogues (2026-12-26) — ARGUED, open. Count distinct full external shadows first. A matching covering every group gives zero, even if many shadows share a frequent vertex.
