---
name: Frozen negative controls for a formal definition
does: Tests whether a formal statement rejects plausible wrong interpretations of its source before accepting a proof.
use_when: A formally verified theorem could have the wrong quantifiers, an empty class of models or an unobserved sector.
kind: logic
field: Formal mathematics
status: tested-only
checked: CHECKED draft rules and two entries of the published discrepancy ledger. No build or kernel replay.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/STANDARD.md §§2–3 and pinnacles/openly-stated-differences.csv.
found: 2026-12-24
---

## Statement

**CITED.** For each sourced definition, specify tests and deliberately defective alternatives before seeing the implementation. Require the alternatives to fail. Have a reader unaware of the source translate the formal statement back into words and compare it to the source. Separately check a clean build, the exact type and the axioms of the proof. Retain flagged dependencies and changes since the audit. This is a draft acceptance procedure.

## Why it works

**CHECKED.** The discrepancy ledger flags a closed-coefficient restriction for BV–BFV gluing and a surface-defect statement that leaves behavior on lower-dimensional strata unconstrained. Such differences can survive a valid proof of the encoded theorem.

## Limits

**ARGUED.** A finite test family can only rule out the errors it detects. A blind reading does not certify mathematical equivalence. The draft does not establish that all older results passed every test.

## Tried on

- Yang–Mills mass gap (2026-12-24) · **ARGUED.** Make a zero theory, a family with cutoff-dependent $`r`$, and a theory tensored with an unseen gapless factor fail the intended specification. If any passes, repair the observables or quantifiers first. Only the logical controls were checked.
