---
name: Frozen statements and dependency closure
does: Verify that interchangeable proof implementations target the same declared family of propositions.
use_when: Shared definitions or assumptions may silently change between formalizations.
kind: computation-to-proof
field: Formal verification
status: tested-only
checked: Reports describe file layout and project counts. No local Lean replay
source: 2612.32282 [De Loera et al., §3](https://arxiv.org/pdf/2612.32282#page=13) 2612.32601 [Alexander and Petersen, pp. 1–2](https://arxiv.org/pdf/2612.32601#page=1) [the rotor project](https://github.com/Nth-Research-Collective/research/blob/dfa6e75a8e058a08624c706681a2a497bde68a53/projects/lee-yang-rotors/README.md#L9-L28) [2026-12-22 L405–410](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-22-astra63.md#L405-L410)
found: 2026-12-22
---

## Statement

Fix the foundational imports, definitions and a closed target type $G$ in a statement module. Keep a separate solution module and check that its proof term elaborates at exactly the frozen type, inspecting all transitive axioms. Kernel acceptance with the allowed axiom closure certifies inhabitation of that type in this environment. For reuse, follow dependencies of the statement and the proof, including definitions moved with their supporting lemmas.

## Why it works

The check imports both modules and asks the kernel for a term of the frozen type. The rotor layout separates three files. The transfer survey found a definition traveling with 59 lemmas that a per-lemma penalty would discount.

## Limits

Two solutions can share a wrong definition. The five-dimensional face-count projects used different arguments, so the reported task counts 530 and 156 do not measure causal savings. The ranking study's limited-budget uncertainty includes zero.

## Tried on

- Yang–Mills mass gap (2026-12-22): Open. Freeze the joint law, both conditioning maps, exterior average, positive part and order of limits. Prove the abstract guard identity separately from its Wilson instantiation. The persistent sign model tests whether a rate hypothesis is missing.
