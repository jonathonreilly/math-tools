---
name: Eliminating two-occurrence inequality clauses
does: Construct a binary coloring satisfying a sparse conjunction of disjunctions of pair inequalities.
use_when: Each component offers two possible parity repairs and each shared variable touches at most two components.
kind: construction
field: Graph coloring
status: proved
checked: CHECKED by hand both elimination cases and the identical-pair restriction. No Lean replay.
source: https://hexagonmath.org/2612.09454v1 §4 Lemma 6 pp. 3–4, application in Lemmas 4–5
found: 2026-12-29
---

## Statement

PROVED. On a finite set take a list of clauses \((u\ne v)\lor(w\ne z)\) on binary colors. Each unordered pair has distinct vertices, but the pairs can intersect. Every vertex occurs in at most two clauses, counting clauses rather than slots. If a clause repeats a pair, neither endpoint occurs elsewhere. Then a satisfying coloring exists and can be found by polynomial-time elimination.

## Why it works

CHECKED. A private variable can be set last. For \(x\) shared by two clauses, in each keep the pair avoiding \(x\), or replace \(xy,xz\) by \(yz\). Inequality of this new pair satisfies the old clause regardless of \(x\). Merge the two retained pairs into one disjunction. If they coincide, their vertices were in both old clauses and are now private. Thus induction applies. Restore \(x\) to satisfy the other old clause by making one incident pair unequal. PROVED in the application, deciding one of two endpoint color differences lets a component flip an edge label at the root while preserving the designated parity at its noncut neighbor.

## Limits

Dropping the private condition permits an odd cycle of repeated-pair clauses. A satisfying coloring gives no minimum on the number of edges carrying both colors.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. A mod-two repair can organize defects but does not estimate their Wilson cost.
