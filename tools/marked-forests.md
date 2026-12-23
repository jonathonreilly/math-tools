---
name: Outermost marked cuts of subtraction histories
does: Enumerate disjoint counterterm insertions without double-counting interleavings.
use_when: A binary history joins disjoint components and closes edges inside them.
kind: counting
field: Renormalization
status: proved
checked: 2511 S2–S6 rederived incidence and Laurent warnings, Lean checked the six orders only
source: [Methods L306–321](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L306-L321) and [check C121–129](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L121-L129), [check C226–233](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L226-L233), [check C371–383](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L371-L383)
found: 2026-12-19
---

## Statement

In a finite labeled merge tree retain each edge name and mark selected proper rooted subtrees. Maximal selections are in disjoint branches. Contraction gives a bijection with the quotient tree with distinguished leaves and their selected subtrees, keeping compatible orders on substitution. For three parallel edges between two vertices, each named pair is first in two of six orders and no two pairs are siblings.

## Why it works

Substitution is inverse on incidence trees. Sum all compatible shell orders once, using external variables for the marks. A coefficient identity for every marked cut specializes at marks one.

## Limits

Analytic factorization remains open. A prepared pole must be local in the same tensor lift. Omitting $e^{-2z\tau}$ on a residue $r/z$ shifts the finite part by $-2r\tau$ when the factor is included.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. Test all three bubbles, a bridge between loops and both corner orders at common momentum conventions. A marked mismatch only kills that factorization unless it survives the full required sum. No infrared consequence.
