---
name: Certifying independently selectable repairs
does: Turns a supply of balanced edits into a product family of objects avoiding bounded-arity witnesses.
use_when: A repair valid after earlier changes may fail when some earlier changes are omitted.
kind: construction
field: Extremal combinatorics
status: proved
checked: CHECKED by Codex by assigning a forbidden tuple to its last installed insertion.
source: https://hexagonmath.org/2612.07644v1 §4, Theorem 4.1(2), pp. 10–11 and §6
found: 2026-12-28
---

## Statement

**PROVED.** Start with distinct records avoiding \(R\) forbidden ordered predicates of arity \(a\) (repetition allowed). Mark \(M\) exceptional records. Build menus of \(b_i\) alternative edits, each deleting and inserting records while preserving prescribed projection multisets, with at most \(h\) insertions per edit. Different menus have disjoint supports and compose legally. At stage \(j\) counting already installed alternatives assume:

* There are at least \(P_*\) parameter choices before at most \(E_j\) legality, support and distinctness exclusions.
* Witnesses with one current insertion and otherwise ordinary original records are excluded. For each remaining predicate and assignment of a designated current insertion to a slot and of every other slot to ordinary status, a specific marked original or a specific earlier or current insertion, at most \(D\) parameter values admit any completion by ordinary records.

If \(P_*>E_j+DRah(M+jh+h+1)^{a-1}\) at each stage, one can build all menus. Choosing independently one edit or none in each gives \(\prod_i(1+b_i)\) distinct valid objects if options including inactivity are distinguishable on each support.

## Why it works

**CHECKED.** Reserve one of \(a\) slots and one of \(h\) current records. Bound the other slots separately, with one wildcard for ordinary records. A union bound gives the stated budget. A witness in any final subfamily must contain an insertion. Choose the latest installed alternative contributing one. All its other slots were already allowed in its test, including unchanged versions of records deleted by alternatives that were later skipped.

## Limits

**CHECKED.** \(D\) must bound the union over all wildcard completions per assignment. Counting roots only after fixing those values is insufficient. The paper uses character restrictions on reciprocal rows for the one-insertion case. The character estimates, prime tables and global classification were not replayed.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED, untested.** Try local center flips preserving a chosen observable and avoiding a list of bad plaquette events. Reject if the witness list grows with the volume or the flips lack a uniform measure comparison. Pure center counting would not distinguish the Abelian case.
- **Even-order progression-destroying involutions, ARGUED.** Take paired edits with their inverses and test whether support and exclusion budgets survive the involution requirement. The paper leaves cases open.
