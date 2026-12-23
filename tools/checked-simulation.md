---
name: Trace transfer by checked local simulation
does: Transport a run certificate to a second semantics by checking reachable instructions and proving universal one-step lemmas.
use_when: A fast proof uses a simplified state space and an untrusted producer chooses the concrete program.
kind: computation-to-proof
field: Formal semantics
status: proved
checked: CHECKED by Codex by induction, including the quantifier needed for nondeterministic transitions. No processor theorem replayed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000004-fast-frodokem/lean/README.md#the-bridge The bridge, lines 74–80 | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000007-verified-ml-dsa/README.md#from-the-binary-to-the-algorithms From the binary to the algorithms | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000015-processor-model/README.md#what-is-proved What is proved
found: 2026-12-22
---

## Statement

**PROVED** in 000004 for the two processor models under its entry conditions. **CHECKED** sufficient abstract form. Let a finite program carry a set of permitted instruction starts and terminal positions. A static certificate checks decoding in both models, inclusion of every possible successor in this set or a terminal, and matching exits. Code stays unchanged. Let \(R\) relate admissible states at the same position. For each permitted instruction and **each step used by the certified run** in the working model, from every related concrete state there must be a concrete step to a related state emitting the prescribed translation of the working event. Exit observations agree via \(R\). A terminating working run of length \(n\) then yields a concrete run of length \(n\) with translated trace and related result. Extra entry or exit steps require separate lemmas.

## Why it works

Split verification by instruction class once, with symbolic operands. Check a new byte sequence only for membership, alignment, control flow and any required restrictions on observers. Induct on the certified run. At each step the certificate makes the generic lemma applicable at the next position. Trace translation extends by concatenation. For a nondeterministic working model one can instead prove all allowed continuations correct and pick the continuation matching the concrete step. This avoids assuming a freely chosen working successor matches.

## Limits

A matching pair of existential successors alone does not transport a selected path. Nor does an existence proof cover every concrete run without determinism or the reverse simulation. Implicit state, faults, code writes, missing branch targets or extra observations can invalidate transfer. The note has a stack alignment qualification. No timing assertion follows about a physical processor.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, verification only.** A small rational verifier could be tied to a larger interval semantics. First test a branch exactly on an interval endpoint. If the simplified checker can take a branch omitted by the sound enclosure, the transfer fails. This would certify an estimate already supplied.
