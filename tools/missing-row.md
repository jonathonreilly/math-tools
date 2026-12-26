---
name: Finite cells for simultaneous missing-set tests
does: Decide all prescribed successes and failures of masked set membership in a family closed under finite edits.
use_when: Only finitely many masks are visible and the representing family itself may vary.
kind: logic
field: Set theory and Boolean algebra
status: proved
checked: Codex checked necessity and constructed the witness modulo finite sets
source: https://hexagonmath.org/2612.08377v1 Theorem 4.1 and Corollary 4.3, p. 6, Theorem 5.1, p. 7
found: 2026-12-26
---

## Statement

PROVED. In ZFC take infinite $X$, subsets $B_1,\ldots,B_m,U$, $m\ge1$, $J\subseteq[m]$ and a fixed positive-arity Boolean operation $g$. Seek a family of size $|X|$ containing $\varnothing$ and all masks $B_i$, closed under finite symmetric differences and pointwise $g$, omitting $U$ and containing $B_i\cup U$ exactly for $i\in J$. Retain the membership patterns $(s,a)\in\{0,1\}^{m+1}$ of $(B_1,\ldots,B_m,U)$ occurring infinitely often. On those patterns close $0$, all $s_i$ and $s_j\lor a$ for $j\in J$ under $g$. Existence is equivalent to absence from this closure of $a$ and every $s_i\lor a$ with $i\notin J$. If $U$ may vary, use both bits $a$ over every infinite mask cell.

## Why it works

CHECKED. A term agreeing on all retained patterns misses only a finite set, hence forces actual membership. Conversely take all finite changes to unions described by closure codes. Each forbidden code differs on an entire infinite cell. There are finitely many codes and exactly $|X|$ finite subsets, so the family can be indexed bijectively by vertices. Splitting each infinite cell in two realizes the free-target test. Restricting codes preserves term equalities, so no smaller pattern set can rescue an impossibility.

## Limits

The hypotheses on the family are explicit here. Applying this to a rule with one exceptional coordinate first needs Theorem 2.1. I did not verify its entire classification. The test varies the graph and cannot decide arbitrary membership in one fixed graph.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Passing to equivalence modulo finite changes destroys exactly the defects a finite-volume bound can detect.
