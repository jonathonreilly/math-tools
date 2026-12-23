---
name: Goal-pinned simulation of a proof checker
does: Separate an independently specified theorem from the evidence offered by a proof generator.
use_when: A fast evaluator accepts externally generated witnesses or proof traces.
kind: computation-to-proof
field: Formal verification
status: claimed
checked: none
source: Hexagon 2612.04538v1 [Josef Urban, §§3–5, especially Fig. 3](https://hexagonmath.org/pdf/2612.04538v1#page=5) [implementation](https://github.com/JUrban/verified-holtrace) [550 field intervals in Chen §6](https://github.com/bochencs/pc141-ym-c1-4d-su2-uniform-mixing-poincare-055/blob/03f3450005a481f00cd7e16c4c9eda6271d48453/mixing.tex#L264-L289) [2026-12-20 L344–351](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L344-L351)
found: 2026-12-20
---

## Statement

Fix a typed signature, pinned definitions, allowed axioms, target $G$ and initial machine layout encoding those inputs separately from an untrusted trace. If every accepted abstract record derives its exact sequent by a primitive rule from checked premises, concrete steps preserve the table-to-memory simulation and success requires final sequent $\varnothing\vdash G$, every successful run yields derivability in that signature. The cited HOL Light implementation additionally reports termination on every input satisfying its layout preconditions.

## Why it works

Induct through the simulated records. For application congruence check both inclusions between the reported assumptions and the union of premise assumptions. Pin the meanings of constants outside the trace.

## Limits

Rejection can discard valid proofs. Derivability depends on the axioms and definitions. Execution also relies on the machine model and runtime. No replay in the report.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. For Chen's 550 intervals encode endpoints, coverage, remainders and the implication to the real determinant in Lean. Reject missing intervals or unjustified changes of strictness. No kernel certificate supplied here.
