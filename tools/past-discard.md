---
name: Rightmost discard for a clean past
does: Select a low endpoint with no dense bad interval immediately behind it.
use_when: A sparse exceptional set can still spoil many candidate endpoints.
kind: counting
field: Ergodic theory
status: proved
checked: 2511 A6 rederived the count and repaired the endpoint convention
source: [Methods L40–45](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L40-L45), [check C104–106](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L104-L106) and [check C405–412](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L405-L412)
found: 2026-12-19
---

## Statement

In a finite integer prefix mark $b$ bad sites. Delete every endpoint admitting a contiguous block ending there with at least fraction $\lambda>0$ bad sites. At most $b/\lambda$ endpoints are deleted. Thus more than $b/\lambda$ low candidates ensure one survivor. For an open real interval of length $h\ge2$ count at least $\lceil h\rceil-1\ge h/2$ interior integers.

## Why it works

Choose the rightmost offending endpoint, charge its whole witnessing block, skip that block and repeat. The charged blocks are disjoint.

## Limits

A half-open count can use a missing endpoint. Thresholds chosen after the low endpoint need a new uniform argument.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. On one extraction first choose the band deficit and tolerable past fraction, then the upper ceiling, then the lower threshold. Neither prefix premise nor the continuum construction follows.
