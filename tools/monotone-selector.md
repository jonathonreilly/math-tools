---
name: Recording a selector in a monotone truth table
does: Build a self-consistent selector for relations that can enlarge when the answers are recorded.
use_when: The act of naming a witness can make a formerly empty section nonempty.
kind: logic
field: Set-theoretic uniformization
status: conditional
checked: CHECKED by hand the transfinite recursion, including discontinuities at limits. Forcing realization not verified.
source: https://hexagonmath.org/2612.09462v1 §27.1 p. 76, dependent on Thm 26.1 pp. 75–76
found: 2026-12-29
---

## Statement

PROVED as a step conditional on the paper's table construction. Let \(Q\) have infinite cardinality \(\kappa\), let the pairs in \(Q\times Y\) be well ordered, and inject them into addresses by \(\ell\). Suppose \(A_T(q)\subseteq Y\) increases with the set \(T\) of marked addresses, for every inclusion including at limits. Then there is a partial function \(f\) with \(T=\{\ell(q,f(q)):q\in\operatorname{dom}f\}\), \(\operatorname{dom}f=\{q:A_T(q)\ne\varnothing\}\), and \(f(q)\in A_T(q)\) on this domain. For decreasing dependence use the complement of the recorded addresses instead.

## Why it works

CHECKED. Start empty, take the least currently admissible pair at an unanswered request and mark it. Take unions at limits. Every old answer stays valid by comparison with the entire larger set. Continue testing all unanswered requests, even at limits. Strict progress for \(\kappa^+\) steps would inject that cardinal into \(Q\). The final test gives the exact domain. In the application the graph is read by a fixed code predicate and later levels preserve the earlier table.

## Limits

Without monotonicity even one request can oscillate. Definability of the graph needs definable reading and the existence of a simultaneous realization. This recursion alone establishes neither forcing assertion.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. An interacting weight can move in either direction when a constraint is added.
